<?php
// Quick script to create test users
require __DIR__ . '/vendor/autoload.php';

$app = require_once __DIR__ . '/bootstrap/app.php';
$kernel = $app->make('Illuminate\Contracts\Console\Kernel');
$kernel->bootstrap();

echo "=== CREATING TEST USERS ===\n\n";

$testUsers = [
    ['name' => 'Alice', 'phone' => '081234567890', 'gender' => 'female'],
    ['name' => 'Bob', 'phone' => '081234567891', 'gender' => 'male'],
    ['name' => 'Charlie', 'phone' => '081234567892', 'gender' => 'male'],
    ['name' => 'Diana', 'phone' => '081234567893', 'gender' => 'female'],
];

foreach ($testUsers as $userData) {
    $user = \App\Models\User::firstOrCreate(
        ['phone' => $userData['phone']],
        [
            'full_name' => $userData['name'],
            'password' => bcrypt('password123'),
            'birth_date' => '1995-01-01',
            'gender' => $userData['gender'],
            'interested_in' => $userData['gender'] === 'male' ? 'female' : 'male',
        ]
    );
    
    echo "✓ {$user->full_name} (ID: {$user->id})\n";
}

echo "\n=== DONE ===\n";
echo "Total users: " . \App\Models\User::count() . "\n";
