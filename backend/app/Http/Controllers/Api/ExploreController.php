<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\User;
use Illuminate\Support\Facades\DB;

class ExploreController extends Controller
{
    /**
     * Get explore users (all users except current user)
     * Endpoint: GET /api/explore
     */
    public function index(Request $request)
    {
        $authId = $request->user()->id;
        
        // Get users with their profile photos
        $users = User::with('profilePhoto')
            ->where('id', '!=', $authId)
            ->get();
        
        $base = url('/');
        
        $data = $users->map(function ($user) use ($base) {
            $photo = null;
            if ($user->profilePhoto) {
                $photo = $base . '/' . $user->profilePhoto->photo_path;
            }
            
            // Calculate age from birth_date
            $age = null;
            if ($user->birth_date) {
                $birthDate = new \DateTime($user->birth_date);
                $today = new \DateTime();
                $age = $today->diff($birthDate)->y;
            }
            
            return [
                'id' => $user->id,
                'name' => $user->full_name,
                'age' => $age,
                'location' => $user->city ?? $user->location,
                'photo' => $photo,
                'avatar' => $photo, // alias
                'gender' => $user->gender,
                'interested_in' => $user->interested_in,
            ];
        });
        
        return response()->json(['success' => true, 'data' => $data], 200);
    }
}
