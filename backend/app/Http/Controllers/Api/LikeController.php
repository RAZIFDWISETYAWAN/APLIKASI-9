<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Like;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\URL;

class LikeController extends Controller
{
    public function like(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'to_user_id' => 'required|exists:users,id',
            'type' => 'required|in:like,superlike,super_like',
        ]);
        if ($validator->fails()) {
            return response()->json(['success' => false, 'errors' => $validator->errors()], 422);
        }
        $incomingType = $request->input('type');
        $normalizedType = $incomingType === 'superlike' || $incomingType === 'super_like' ? 'super_like' : 'like';

        $like = Like::updateOrCreate(
            [
                'from_user_id' => $request->user()->id,
                'to_user_id' => $request->input('to_user_id'),
            ],
            [
                'type' => $normalizedType,
            ]
        );

        return response()->json(['success' => true, 'data' => $like], 201);
    }

    public function matches(Request $request)
    {
        // Mutual likes/superlikes
        $userId = $request->user()->id;
        $matches = Like::where('from_user_id', $userId)
            ->join('likes as reverse', function ($join) use ($userId) {
                $join->on('likes.to_user_id', '=', 'reverse.from_user_id')
                    ->where('reverse.to_user_id', '=', $userId);
            })
            ->with('toUser.profilePhoto')
            ->get(['likes.to_user_id as user_id']);

        return response()->json(['success' => true, 'data' => $matches]);
    }

    public function likedYou(Request $request, $myId)
    {
        $authId = $request->user()->id;
        if ((int)$authId !== (int)$myId) {
            return response()->json(['success' => false, 'message' => 'Forbidden'], 403);
        }

        $likes = Like::with(['fromUser.profilePhoto'])
            ->where('to_user_id', $myId)
            ->orderByDesc('created_at')
            ->get();

        $base = url('/');
        $data = $likes->map(function ($like) use ($base) {
            $photo = null;
            if ($like->fromUser && $like->fromUser->profilePhoto) {
                $photo = $base . '/' . $like->fromUser->profilePhoto->photo_path;
            }
            return [
                'id' => $like->from_user_id,
                'name' => $like->fromUser?->full_name,
                'photo' => $photo,
                'like_type' => $like->type,
                'type' => $like->type,
                'created_at' => optional($like->created_at)->toIso8601String(),
            ];
        });

        return response()->json(['success' => true, 'data' => $data], 200);
    }

    public function likedYouMe(Request $request)
    {
        $authId = $request->user()->id;
        // Reuse the same mapping as likedYou
        $likes = Like::with(['fromUser.profilePhoto'])
            ->where('to_user_id', $authId)
            ->orderByDesc('created_at')
            ->get();

        $base = url('/');
        $data = $likes->map(function ($like) use ($base) {
            $photo = null;
            if ($like->fromUser && $like->fromUser->profilePhoto) {
                $photo = $base . '/' . $like->fromUser->profilePhoto->photo_path;
            }
            return [
                'like_id' => $like->id,
                'id' => $like->from_user_id,
                'user_id' => $like->from_user_id,
                'name' => $like->fromUser?->full_name,
                'photo' => $photo,
                'avatar' => $photo,
                'like_type' => $like->type,
                'type' => $like->type,
                'created_at' => optional($like->created_at)->toIso8601String(),
            ];
        });

        return response()->json(['success' => true, 'data' => $data], 200);
    }

    public function destroy(Request $request, $id)
    {
        $userId = $request->user()->id;

        $like = Like::where('id', $id)
            ->where('to_user_id', $userId)
            ->firstOrFail();

        $like->delete();

        return response()->json(['success' => true, 'message' => 'Like removed'], 200);
    }

    /**
     * Get users who liked the authenticated user
     * Endpoint: GET /api/likes/received
     */
    public function received(Request $request)
    {
        $authId = $request->user()->id;
        
        $likes = Like::with(['fromUser.profilePhoto'])
            ->where('to_user_id', $authId)
            ->orderByDesc('created_at')
            ->get();

        $base = url('/');
        $data = $likes->map(function ($like) use ($base) {
            $photo = null;
            if ($like->fromUser && $like->fromUser->profilePhoto) {
                $photo = $base . '/' . $like->fromUser->profilePhoto->photo_path;
            }
            
            return [
                'like_id' => $like->id,
                'id' => $like->from_user_id,
                'name' => $like->fromUser?->full_name ?? 'Unknown',
                'age' => $like->fromUser?->age,
                'photo' => $photo,
                'location' => $like->fromUser?->city,
                'type' => $like->type,
                'created_at' => optional($like->created_at)->toIso8601String(),
            ];
        });

        return response()->json(['success' => true, 'data' => $data], 200);
    }
}
