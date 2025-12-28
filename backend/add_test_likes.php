<?php
// Script untuk menambah test data likes
// Run: php add_test_likes.php

require __DIR__ . '/vendor/autoload.php';

$app = require_once __DIR__ . '/bootstrap/app.php';
$kernel = $app->make('Illuminate\Contracts\Console\Kernel');
$kernel->bootstrap();

echo "=== ADDING TEST LIKES DATA ===\n\n";

// Get all users
$users = \App\Models\User::all();

if ($users->count() < 2) {
    echo "Need at least 2 users in database!\n";
    exit;
}

echo "Available users:\n";
foreach ($users as $user) {
    echo "  - ID: {$user->id} | Name: {$user->full_name}\n";
}
echo "\n";

// Create some test likes
$testLikes = [
    // User 1 likes User 2
    ['from' => 1, 'to' => 2, 'type' => 'like'],
    // User 2 likes User 1 (mutual)
    ['from' => 2, 'to' => 1, 'type' => 'super_like'],
    // User 3 likes User 2
    ['from' => 3, 'to' => 2, 'type' => 'like'],
    // User 4 likes User 2
    ['from' => 4, 'to' => 2, 'type' => 'super_like'],
];

$added = 0;
$skipped = 0;

foreach ($testLikes as $like) {
    // Check if users exist
    $fromUser = \App\Models\User::find($like['from']);
    $toUser = \App\Models\User::find($like['to']);
    
    if (!$fromUser || !$toUser) {
        echo "⊘ Skipped: User {$like['from']} or {$like['to']} not found\n";
        $skipped++;
        continue;
    }
    
    // Check if like already exists
    $existing = \App\Models\Like::where('from_user_id', $like['from'])
        ->where('to_user_id', $like['to'])
        ->first();
    
    if ($existing) {
        echo "⊘ Skipped: {$fromUser->full_name} → {$toUser->full_name} (already exists)\n";
        $skipped++;
        continue;
    }
    
    // Create like
    \App\Models\Like::create([
        'from_user_id' => $like['from'],
        'to_user_id' => $like['to'],
        'type' => $like['type'],
    ]);
    
    echo "✓ Added: {$fromUser->full_name} {$like['type']}→ {$toUser->full_name}\n";
    $added++;
}

echo "\n=== SUMMARY ===\n";
echo "Added: {$added}\n";
echo "Skipped: {$skipped}\n";

echo "\n=== CURRENT LIKES IN DATABASE ===\n";
$allLikes = \App\Models\Like::with(['fromUser', 'toUser'])->get();
foreach ($allLikes as $like) {
    $fromName = $like->fromUser ? $like->fromUser->full_name : 'N/A';
    $toName = $like->toUser ? $like->toUser->full_name : 'N/A';
    echo "  {$fromName} ({$like->type}) → {$toName}\n";
}

echo "\n=== WHO GOT LIKES ===\n";
$toUserIds = $allLikes->pluck('to_user_id')->unique();
foreach ($toUserIds as $userId) {
    $user = \App\Models\User::find($userId);
    $count = \App\Models\Like::where('to_user_id', $userId)->count();
    echo "  {$user->full_name} received {$count} like(s)\n";
}

echo "\n=== END ===\n";
