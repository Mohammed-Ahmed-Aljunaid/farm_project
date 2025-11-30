<?php
// app/Models/Farmer.php
namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Farmer extends Model
{
    use HasFactory;

    protected $fillable = ['user_id', 'created_by'];

    // العلاقات
    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function farms()
    {
        return $this->hasMany(Farm::class);
    }

    public function harvests()
    {
        return $this->hasManyThrough(Harvest::class, Farm::class);
    }

    public function evalRequests()
    {
        return $this->hasMany(EvalRequest::class);
    }

    public function createdByUser()
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    // Accessors للوصول لبيانات المستخدم
    public function getNameAttribute()
    {
        return $this->user->name ?? '';
    }

    public function getEmailAttribute()
    {
        return $this->user->email ?? '';
    }

    public function getPhoneAttribute()
    {
        return $this->user->phone ?? '';
    }

    public function getCityAttribute()
    {
        return $this->user->city ?? '';
    }

    public function getAddressAttribute()
    {
        return $this->user->address ?? '';
    }

    public function getNationalIdAttribute()
    {
        return $this->user->national_id ?? '';
    }

    public function getIsActiveAttribute()
    {
        return $this->user->is_active ?? false;
    }

    public function getRoleAttribute()
    {
        return $this->user->role ?? '';
    }

    // إضافة Accessor لعدد المزارع
    public function getFarmsCountAttribute()
    {
        return $this->farms()->count();
    }
}
