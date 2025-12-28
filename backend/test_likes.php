<?php
// Test script to check likes data
// Run: php test_likes.php

require __DIR__ . '/vendor/autoload.php';

$app = require_once __DIR__ . '/bootstrap/app.php';
$app->make('Illuminate\Contracts\Console\Kernel')->bootstrap();

echo "=== CHECKING LIKES DATA ===\n\n";

$likes = \App\Models\Like::with(['fromUser', 'toUser'])->get();

echo "Total likes in database: " . $likes->count() . "\n\n";

if ($likes->count() > 0) {
    foreach ($likes as $like) {
        $fromName = $like->fromUser ? $like->fromUser->full_name : 'N/A';
        $toName = $like->toUser ? $like->toUser->full_name : 'N/A';
        
        echo "Like ID: {$like->id}\n";
        echo "  From: {$fromName} (User ID: {$like->from_user_id})\n";
        echo "  To: {$toName} (User ID: {$like->to_user_id})\n";
        echo "  Type: {$like->type}\n";
        echo "  Created: {$like->created_at}\n";
        echo "---\n";
    }
    
    echo "\n=== ENDPOINT SIMULATION ===\n\n";
    
    // Get unique to_user_ids
    $toUserIds = $likes->pluck('to_user_id')->unique();
    
    foreach ($toUserIds as $userId) {
        $user = \App\Models\User::find($userId);
        $userName = $user ? $user->full_name : 'Unknown';
        
        echo "User: {$userName} (ID: {$userId}) received likes from:\n";
        
        $receivedLikes = \App\Models\Like::with('fromUser')->where('to_user_id', $userId)->get();
        foreach ($receivedLikes as $like) {
            $fromName = $like->fromUser ? $like->fromUser->full_name : 'N/A';
            echo "  - {$fromName} (User ID: {$like->from_user_id}) | Type: {$like->type}\n";
        }
        echo "\n";
    }
} else {
    echo "No likes found in database!\n";
    echo "\nTo add test data, use:\n";
    echo "INSERT INTO likes (from_user_id, to_user_id, type, created_at, updated_at) VALUES (1, 2, 'like', NOW(), NOW());\n";
}

echo "\n=== END ===\n";
