<?php
// app/Models/User.php
namespace App\Models;

use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

class User extends Authenticatable implements MustVerifyEmail
{
    use HasFactory, Notifiable, HasApiTokens;

    protected $fillable = [
        'name',
        'email',
        'password',
        'phone',
        'city',
        'address',
        'national_id',
        'role',
       'is_active',
    ];

    protected $hidden = [
        'password',
        'remember_token',
    ];

    protected $casts = [
        'email_verified_at' => 'datetime',
        'password' => 'hashed',
        'is_active' => 'boolean',
    ];

    // العلاقات
    public function farmer()
    {
        return $this->hasOne(Farmer::class);
    }

    public function consultantReports()
    {
        return $this->hasMany(ConsultantReport::class, 'consultant_id');
    }

    public function createdFarms()
    {
        return $this->hasMany(Farm::class, 'created_by');
    }

    public function createdHarvests()
    {
        return $this->hasMany(Harvest::class, 'created_by');
    }

    public function createdEvalRequests()
    {
        return $this->hasMany(EvalRequest::class, 'created_by');
    }

    // Accessors
    public function getRoleLabelAttribute()
    {
        $roles = [
            'admin' => 'مدير النظام',
            'consultant' => 'استشاري',
            'farmer' => 'مزارع',
            'user' => 'مستخدم',
        ];
        return $roles[$this->role] ?? $this->role;
    }

    public function getIsActiveLabelAttribute()
    {
        return $this->is_active ? 'نشط' : 'غير نشط';
    }
}
