<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Comment;
use Illuminate\Support\Facades\Validator;

class CommentController extends Controller
{
    public function index($postId)
    {
        $comments = Comment::with('user')->where('post_id', $postId)->latest()->paginate(50);
        return response()->json(['success' => true, 'data' => $comments]);
    }

    public function store(Request $request, $postId)
    {
        $validator = Validator::make($request->all(), [
            'comment' => 'required|string',
        ]);
        if ($validator->fails()) {
            return response()->json(['success' => false, 'errors' => $validator->errors()], 422);
        }
        $comment = Comment::create([
            'post_id' => $postId,
            'user_id' => $request->user()->id,
            'comment' => $request->input('comment'),
        ]);
        return response()->json(['success' => true, 'data' => $comment], 201);
    }
}
