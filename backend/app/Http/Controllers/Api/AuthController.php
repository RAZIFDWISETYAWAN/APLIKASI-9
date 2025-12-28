<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Validator;
use App\Models\User;

class AuthController extends Controller
{
    /**
     * Register a new user
     */
    public function register(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'full_name'   => 'required|string|max:150',
            'phone'       => 'required|string|max:20|unique:users,phone',
            'password'    => 'required|string|min:8',
            'birth_date'  => 'required|date',
            'gender'      => 'required|in:male,female,non-binary',
            'interested_in' => 'required|string|max:50',
            'location'    => 'nullable|string|max:100',
            'photos'      => 'required|array|min:2',
            'photos.*'    => 'file|image|mimes:jpeg,png,jpg,webp|max:5120',
        ]);

        if ($validator->fails()) {
            // Specific message when less than 2 photos
            if ($validator->errors()->has('photos')) {
                return response()->json([
                    'success' => false,
                    'message' => 'At least 2 photos required',
                ], 422);
            }
            return response()->json([
                'success' => false,
                'errors' => $validator->errors(),
            ], 422);
        }

        DB::beginTransaction();
        $storedDiskPaths = [];
        try {
            // Create user
            $user = User::create([
                'full_name'  => $request->input('full_name'),
                'phone'      => $request->input('phone'),
                'password'   => Hash::make($request->input('password')),
                'birth_date' => $request->input('birth_date'),
                'gender'     => $request->input('gender'),
                'location'   => $request->input('location'),
            ]);

            // Store photos
            $storedPhotos = [];
            $files = $request->file('photos');
            foreach ($files as $index => $file) {
                $path = $file->store('public/user_photos/'.$user->id);
                $storedDiskPaths[] = $path; // keep for rollback
                $relativePath = str_replace('public/', 'storage/', $path); // serve via storage:link
                $photo = \App\Models\UserPhoto::create([
                    'user_id'    => $user->id,
                    'photo_path' => $relativePath,
                    'is_profile' => $index === 0,
                ]);
                $storedPhotos[] = $photo;
            }

            // Sanity check: ensure at least 2 photos persisted
            if (count($storedPhotos) < 2) {
                throw new \RuntimeException('At least two photos are required.');
            }

            DB::commit();

            // Create token for auto login
            $token = $user->createToken('auth_token')->plainTextToken;

            // Return shape as requested
            return response()->json([
                'success' => true,
                'user' => $user->load('photos', 'profilePhoto'),
                'token' => $token,
            ], 201);
        } catch (\Throwable $e) {
            DB::rollBack();
            // Clean up any stored files
            foreach ($storedDiskPaths as $p) {
                if ($p) {
                    Storage::delete($p);
                }
            }
            $msg = $e->getMessage();
            if (stripos($msg, 'at least two photos') !== false) {
                return response()->json([
                    'success' => false,
                    'message' => 'At least 2 photos required',
                ], 422);
            }
            return response()->json([
                'success' => false,
                'message' => 'Registration failed',
                'error' => $msg,
            ], 500);
        }
    }

    /**
     * Login user
     */
    public function login(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'phone' => 'required|string',
            'password' => 'required|string',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'errors' => $validator->errors()
            ], 422);
        }

        $user = User::where('phone', $request->phone)->first();

        if (!$user || !Hash::check($request->password, $user->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Invalid login credentials'
            ], 401);
        }

        $token = $user->createToken('auth_token')->plainTextToken;

        return response()->json([
            'success' => true,
            'message' => 'Login successful',
            'token' => $token,
            'user' => $user
        ], 200);
    }

    /**
     * Logout user
     */
    public function logout(Request $request)
    {
        $request->user()->currentAccessToken()->delete();

        return response()->json([
            'success' => true,
            'message' => 'Logged out successfully'
        ], 200);
    }

    /**
     * Get authenticated user
     */
    public function me(Request $request)
    {
        $user = $request->user()->load(['profilePhoto', 'photos', 'userStat', 'subscription']);

        // Calculate age from birth_date
        $age = null;
        if ($user->birth_date) {
            $age = \Carbon\Carbon::parse($user->birth_date)->age;
        }

        // Calculate profile completion percentage
        $completionFields = [
            'full_name' => !empty($user->full_name),
            'birth_date' => !empty($user->birth_date),
            'gender' => !empty($user->gender),
            'interested_in' => !empty($user->interested_in),
            'location' => !empty($user->location),
            'profile_photo' => $user->profilePhoto !== null,
            'photos' => $user->photos()->count() >= 2,
        ];

        $completion = (int)(collect($completionFields)->filter(fn($v) => $v)->count() / count($completionFields) * 100);

        // Build full URLs for photos
        $baseUrl = url('/');
        $profilePhotoUrl = null;
        if ($user->profilePhoto) {
            $profilePhotoUrl = $baseUrl . '/' . $user->profilePhoto->photo_path;
        }

        $photosData = $user->photos->map(function($photo) use ($baseUrl) {
            return [
                'id' => $photo->id,
                'user_id' => $photo->user_id,
                'photo_path' => $baseUrl . '/' . $photo->photo_path,
                'is_profile' => $photo->is_profile,
            ];
        });

        return response()->json([
            'success' => true,
            'data' => [
                'id' => $user->id,
                'full_name' => $user->full_name,
                'phone' => $user->phone,
                'age' => $age,
                'gender' => $user->gender,
                'interested_in' => $user->interested_in,
                'location' => $user->location,
                'birth_date' => $user->birth_date,
                'profile_photo' => $profilePhotoUrl,
                'photos' => $photosData,
                'super_likes' => $user->userStat?->super_likes ?? 0,
                'boosts' => $user->userStat?->boosts ?? 0,
                'likes_received' => $user->userStat?->likes_received ?? 0,
                'views' => $user->userStat?->views ?? 0,
                'subscription' => [
                    'plan' => $user->subscription?->plan ?? 'free',
                    'is_active' => $user->subscription?->is_active ?? false,
                    'expires_at' => $user->subscription?->expires_at,
                ],
                'completion' => $completion,
            ]
        ], 200);
    }
}
