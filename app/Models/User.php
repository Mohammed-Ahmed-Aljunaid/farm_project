<?php
// app/Models/User.php
namespace App\Models;

use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;
use Spatie\Permission\Traits\HasRoles; // For managing roles (Admin, Farmer, etc.)
use Spatie\MediaLibrary\HasMedia; // Interface for media handling
use Spatie\MediaLibrary\InteractsWithMedia; // Trait for media handling methods

class User extends Authenticatable implements MustVerifyEmail, HasMedia
{
    use HasFactory, Notifiable, HasApiTokens;
    use HasRoles; // Enable $user->assignRole('admin')
    use InteractsWithMedia; // Enable $user->addMedia(...) for avatar/profile pics

    protected $fillable = [
        'name',
        'email',
        'password',
        'role',
        'is_active',
        'phone',
        'city',
        'address',
        'national_id',
        'user_type',
        'buyer_type', // إضافة: نوع المشتري (domestic/international)
        'institution_name',
        'latitude',
        'longitude',
        'experience_years',
        'farming_type',
        'notes',
        'governorate',
        'region',
    ];

    protected $hidden = [
        'password',
        'remember_token',
        'latitude',
        'longitude',
        'experience_years',
        'farming_type',
    ];

    protected $casts = [
        'email_verified_at' => 'datetime',
        'password' => 'hashed',
        'is_active' => 'boolean',
    ];

    /**
     * Bootstrap the model and its traits.
     * 
     * هذا الـ method يتم تنفيذه تلقائياً عند تحميل الـ Model
     * نستخدمه لتعيين دور Spatie تلقائياً عند إنشاء مستخدم جديد
     */
    protected static function boot()
    {
        parent::boot();

        // عند إنشاء مستخدم جديد، نعين له دور Spatie تلقائياً
        static::created(function ($user) {
            // التحقق من وجود حقل role
            if ($user->role) {
                // تعيين دور Spatie بناءً على حقل role في قاعدة البيانات
                $user->assignRole($user->role);
            }
        });

        // عند تحديث مستخدم، نتحقق من تغيير الدور ونحدثه في Spatie
        static::updating(function ($user) {
            // التحقق من تغيير حقل role
            if ($user->isDirty('role') && $user->role) {
                // حذف جميع الأدوار القديمة
                $user->syncRoles([]);
                // تعيين الدور الجديد
                $user->assignRole($user->role);
            }
        });
    }

    // Relationships
    
    public function products()
    {
        return $this->hasMany(Product::class, 'seller_id');
    }
    
    public function orders() // Orders I bought
    {
        return $this->hasMany(Order::class, 'buyer_id');
    }
    
    public function bids()
    {
        return $this->hasMany(Bid::class, 'buyer_id'); // تغيير إلى buyer_id
    }
    
    public function notifications()
    {
        return $this->hasMany(Notification::class);
    }
    
    public function consultationRequests() // As a farmer
    {
        return $this->hasMany(ConsultationRequest::class, 'farmer_id');
    }
    
    public function assignedConsultations() // As a consultant
    {
        return $this->hasMany(ConsultationRequest::class, 'consultant_id');
    }
    
    public function logisticsRequests()
    {
        return $this->hasMany(LogisticsRequest::class, 'buyer_id');
    }

    // Accessors
    public function getRoleLabelAttribute()
    {
        return match($this->role) {
            'admin' => 'مدير النظام',
            'farmer' => 'مزارع / بائع',
            'consultant' => 'استشاري',
            'buyer' => 'مشتري', 
            default => 'مستخدم'
        };
    }

    public function getIsActiveLabelAttribute()
    {
        return $this->is_active ? 'نشط' : 'غير نشط';
    }
}
