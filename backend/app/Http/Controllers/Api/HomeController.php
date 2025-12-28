<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;

class HomeController extends Controller
{
    public function index()
    {
        // Users with at least 2 photos
        $users = User::with('profilePhoto')
            ->whereHas('photos', null, '>=', 2)
            ->get();

        $data = $users->map(function ($user) {
            return [
                'id' => $user->id,
                'full_name' => $user->full_name,
                'gender' => $user->gender,
                'profile_photo' => $user->profilePhoto,
            ];
        });

        return response()->json([
            'success' => true,
            'data' => $data,
        ], 200);
    }

    public function homeProfiles(Request $request)
    {
        $currentId = $request->user()->id;
        $users = User::with(['profilePhoto'])
            ->where('id', '<>', $currentId)
            ->orderByDesc('created_at')
            ->get();

        $base = url('/');
        $data = $users->map(function ($user) use ($base) {
            $photo = null;
            if ($user->profilePhoto) {
                $photo = $base . '/' . $user->profilePhoto->photo_path;
            }
            return [
                'id' => $user->id,
                'name' => $user->full_name,
                'full_name' => $user->full_name,
                'birth_date' => optional($user->birth_date)?->toDateString(),
                'photo' => $photo,
                'profile_photo' => $photo,
                'interests' => [],
                'created_at' => optional($user->created_at)?->toIso8601String(),
                'location' => $user->location,
            ];
        });

        return response()->json([
            'success' => true,
            'data' => $data,
        ], 200);
    }
}
