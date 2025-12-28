<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Post;
use Illuminate\Support\Facades\Validator;

class PostController extends Controller
{
    public function index()
    {
        $posts = Post::with(['user.profilePhoto'])->latest()->paginate(20);
        // Transform to include user name + avatar directly
        $data = $posts->getCollection()->map(function ($post) {
            return [
                'id' => $post->id,
                'user_id' => $post->user_id,
                'user_name' => optional($post->user)->full_name,
                'user_avatar' => optional(optional($post->user)->profilePhoto)->photo_path,
                'image' => $post->image,
                'caption' => $post->caption,
                'likes' => $post->likes,
                'created_at' => $post->created_at,
            ];
        });
        $posts->setCollection(collect($data));
        return response()->json(['success' => true, 'data' => $posts]);
    }

    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'caption' => 'nullable|string',
            'image' => 'nullable|string',
        ]);
        if ($validator->fails()) {
            return response()->json(['success' => false, 'errors' => $validator->errors()], 422);
        }

        $post = Post::create([
            'user_id' => $request->user()->id,
            'caption' => $request->input('caption'),
            'image' => $request->input('image'),
            'likes' => 0,
        ]);

        return response()->json(['success' => true, 'data' => $post], 201);
    }

    public function update(Request $request, $id)
    {
        $post = Post::where('user_id', $request->user()->id)->findOrFail($id);
        $post->update($request->only(['caption', 'image']));
        return response()->json(['success' => true, 'data' => $post]);
    }

    public function destroy(Request $request, $id)
    {
        $post = Post::where('user_id', $request->user()->id)->findOrFail($id);
        $post->delete();
        return response()->json(['success' => true, 'message' => 'Post deleted']);
    }

    public function like(Request $request, $id)
    {
        $post = Post::findOrFail($id);
        $post->increment('likes');
        return response()->json(['success' => true, 'data' => ['likes' => $post->likes]]);
    }
}
