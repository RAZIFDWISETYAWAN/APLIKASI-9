<?php

namespace App\Models;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

class User extends Authenticatable
{
    use HasApiTokens, HasFactory, Notifiable;

    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'full_name',
        'phone',
        'password',
        'birth_date',
        'gender',
        'interested_in',
        'location',
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var array<int, string>
     */
    protected $hidden = [
        'password',
    ];

    /**
     * The attributes that should be cast.
     *
     * @var array<string, string>
     */
    protected $casts = [
        'birth_date' => 'date',
        'password' => 'hashed',
    ];

    public function photos()
    {
        return $this->hasMany(UserPhoto::class);
    }

    public function profilePhoto()
    {
        return $this->hasOne(UserPhoto::class)->where('is_profile', true);
    }

    public function userStat()
    {
        return $this->hasOne(UserStat::class);
    }

    public function subscription()
    {
        return $this->hasOne(Subscription::class);
    }
}
