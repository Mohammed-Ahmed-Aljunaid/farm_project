<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;


class Auction extends Model
{
    use HasFactory;

    /**
     * الحقول القابلة للتعيين الشامل
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'title',
        'description',
        'product_type',
        'quantity',
        'unit',
        'starting_price',
        'current_bid',
        'minimum_increment',
        'start_date',
        'end_date',
        'status',
        'seller_id',
        'winner_id',
        'location',
        'images',
    ];

    /**
     * تحويل الحقول إلى أنواع بيانات محددة
     *
     * @var array<string, string>
     */
    protected $casts = [
        'starting_price' => 'decimal:2',
        'current_bid' => 'decimal:2',
        'minimum_increment' => 'decimal:2',
        'quantity' => 'integer',
        'start_date' => 'datetime',
        'end_date' => 'datetime',
        'images' => 'array',
    ];

    /**
     * علاقة المزاد بالبائع
     */
    public function seller()
    {
        return $this->belongsTo(User::class, 'seller_id');
    }

    /**
     * علاقة المزاد بالفائز
     */
    public function winner()
    {
        return $this->belongsTo(User::class, 'winner_id');
    }

    /**
     * علاقة المزاد بالمزايدات
     */
    public function bids()
    {
        return $this->hasMany(Auction::class);
    }

    /**
     * الحصول على تسمية نوع المنتج
     */
    public function getProductTypeLabelAttribute()
    {
        $types = [
            'fruits' => 'فواكه',
            'vegetables' => 'خضروات',
            'grains' => 'حبوب',
            'livestock' => 'مواشي',
            'dairy' => 'ألبان',
            'other' => 'أخرى',
        ];

        return $types[$this->product_type] ?? $this->product_type;
    }

    /**
     * الحصول على تسمية الحالة
     */
    public function getStatusLabelAttribute()
    {
        $statuses = [
            'pending' => 'معلق',
            'active' => 'نشط',
            'ended' => 'منتهي',
            'cancelled' => 'ملغي',
            'completed' => 'مكتمل',
        ];

        return $statuses[$this->status] ?? $this->status;
    }

    /**
     * التحقق من انتهاء المزاد
     */
    public function getIsExpiredAttribute()
    {
        return $this->end_date < now();
    }

    /**
     * التحقق من إمكانية المزايدة
     */
    public function getCanBidAttribute()
    {
        return $this->status === 'active' && !$this->is_expired;
    }
}
