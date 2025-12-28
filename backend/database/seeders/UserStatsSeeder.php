<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use App\Models\User;
use App\Models\UserStat;

class UserStatsSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $users = User::all();

        foreach ($users as $user) {
            UserStat::updateOrCreate(
                ['user_id' => $user->id],
                [
                    'super_likes' => 5,
                    'boosts' => 3,
                    'likes_received' => 15,
                    'views' => 42,
                ]
            );
        }
    }
}
