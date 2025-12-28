<?php
// Test API for specific user
require __DIR__ . '/vendor/autoload.php';

$app = require_once __DIR__ . '/bootstrap/app.php';
$kernel = $app->make('Illuminate\Contracts\Console\Kernel');
$kernel->bootstrap();

$userId = $argv[1] ?? 2; // Default Bob (ID=2)

$user = \App\Models\User::find($userId);
if (!$user) {
    echo "User ID {$userId} not found!\n";
    exit;
}

echo "=== TESTING AS: {$user->full_name} (ID: {$user->id}) ===\n\n";

$token = $user->createToken('test')->plainTextToken;

$url = 'http://localhost:8000/api/likes/received';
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
    echo "✓ Success! {$user->full_name} received " . count($data['data']) . " like(s):\n\n";
    
    foreach ($data['data'] as $item) {
        $type = $item['type'] === 'super_like' ? '⭐ Super Like' : '❤️ Like';
        echo "  {$type} from {$item['name']} (ID: {$item['id']})\n";
    }
} else {
    echo "✗ Failed\n";
    echo $response . "\n";
}

echo "\n=== END ===\n";
