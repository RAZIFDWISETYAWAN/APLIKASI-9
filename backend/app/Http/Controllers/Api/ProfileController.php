<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\User;

class ProfileController extends Controller
{
    public function show($id)
    {
        $user = User::with(['profilePhoto', 'photos', 'userStat', 'subscription'])->find($id);
        if (!$user) {
            return response()->json([
                'success' => false,
                'message' => 'User not found',
            ], 404);
        }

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
            ],
        ], 200);
    }
}
