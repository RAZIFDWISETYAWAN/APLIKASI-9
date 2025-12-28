<?php
// Test /api/explore endpoint
require __DIR__ . '/vendor/autoload.php';

$app = require_once __DIR__ . '/bootstrap/app.php';
$kernel = $app->make('Illuminate\Contracts\Console\Kernel');
$kernel->bootstrap();

echo "=== TESTING /api/explore ENDPOINT ===\n\n";

// Get first user (Alice)
$user = \App\Models\User::first();

if (!$user) {
    echo "No users in database! Run create_test_users.php first.\n";
    exit;
}

echo "Testing as User: {$user->full_name} (ID: {$user->id})\n\n";

// Create token
$token = $user->createToken('test-token')->plainTextToken;

// Test endpoint
$url = 'http://localhost:8000/api/explore';
$ch = curl_init($url);
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
curl_setopt($ch, CURLOPT_HTTPHEADER, [
    'Authorization: Bearer ' . $token,
    'Accept: application/json',
]);

$response = curl_exec($ch);
$httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
curl_close($ch);

echo "GET {$url}\n";
echo "Status: {$httpCode}\n\n";

$data = json_decode($response, true);

if ($data && $data['success']) {
    echo "✓ Success! Found " . count($data['data']) . " users:\n\n";
    
    foreach ($data['data'] as $item) {
        echo "  ID: {$item['id']}\n";
        echo "  Name: {$item['name']}\n";
        echo "  Age: " . ($item['age'] ?? 'N/A') . "\n";
        echo "  Location: " . ($item['location'] ?? 'N/A') . "\n";
        echo "  Photo: " . ($item['photo'] ? 'Yes' : 'No') . "\n";
        echo "  ---\n";
    }
    
    // Validate: should NOT include current user
    $foundSelf = false;
    foreach ($data['data'] as $item) {
        if ($item['id'] == $user->id) {
            $foundSelf = true;
            break;
        }
    }
    
    if ($foundSelf) {
        echo "\n✗ ERROR: Current user ({$user->full_name}) found in results!\n";
    } else {
        echo "\n✓ Validation passed: Current user NOT in results\n";
    }
} else {
    echo "✗ Failed\n";
    echo $response . "\n";
}

echo "\n=== END ===\n";
