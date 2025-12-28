<?php
// Test API endpoint /api/likes/received
// Run: php test_api_endpoint.php

require __DIR__ . '/vendor/autoload.php';

$app = require_once __DIR__ . '/bootstrap/app.php';
$kernel = $app->make('Illuminate\Contracts\Console\Kernel');
$kernel->bootstrap();

echo "=== TESTING /api/likes/received ENDPOINT ===\n\n";

// Get User B (ID=3) to test
$user = \App\Models\User::find(3);

if (!$user) {
    echo "User ID 3 not found!\n";
    exit;
}

echo "Testing as User: {$user->full_name} (ID: {$user->id})\n\n";

// Create token for testing
$token = $user->createToken('test-token')->plainTextToken;
echo "Generated test token: {$token}\n\n";

// Simulate API call
$url = 'http://localhost:8000/api/likes/received';

echo "Making request to: {$url}\n";
echo "With Authorization: Bearer {$token}\n\n";

$ch = curl_init($url);
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
curl_setopt($ch, CURLOPT_HTTPHEADER, [
    'Authorization: Bearer ' . $token,
    'Accept: application/json',
]);

$response = curl_exec($ch);
$httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
curl_close($ch);

echo "Response Status: {$httpCode}\n";
echo "Response Body:\n";
echo $response . "\n\n";

// Parse and display formatted
$data = json_decode($response, true);
if ($data && isset($data['success']) && $data['success']) {
    echo "✓ Success!\n";
    echo "Found " . count($data['data']) . " users who liked this user:\n\n";
    
    foreach ($data['data'] as $item) {
        echo "  Like ID: {$item['like_id']}\n";
        echo "  User ID: {$item['id']}\n";
        echo "  Name: {$item['name']}\n";
        echo "  Age: " . ($item['age'] ?? 'N/A') . "\n";
        echo "  Photo: " . ($item['photo'] ?? 'N/A') . "\n";
        echo "  Location: " . ($item['location'] ?? 'N/A') . "\n";
        echo "  Type: {$item['type']}\n";
        echo "  ---\n";
    }
} else {
    echo "✗ Failed or empty response\n";
}

echo "\n=== END ===\n";
