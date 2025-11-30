<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class LogisticsService extends Model
{
    use HasFactory;

    /**
     * الحقول القابلة للتعيين الشامل
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'service_type',
        'description',
        'cost',
        'location',
        'scheduled_date',
        'status',
        'client_id',
    ];

    /**
     * تحويل الحقول إلى أنواع بيانات محددة
     *
     * @var array<string, string>
     */
    protected $casts = [
        'cost' => 'decimal:2',
        'scheduled_date' => 'datetime',
        'status' => 'string',
    ];

    /**
     * علاقة الخدمة اللوجستية بالعميل
     */
    public function client()
    {
        return $this->belongsTo(User::class, 'client_id');
    }

    /**
     * الحصول على تسمية نوع الخدمة
     */
    public function getServiceTypeLabelAttribute()
    {
        $types = [
            'packaging' => 'التعبئة',
            'cleaning' => 'التنظيف',
            'shipping' => 'الشحن',
        ];

        return $types[$this->service_type] ?? $this->service_type;
    }

    /**
     * الحصول على تسمية الحالة
     */
    public function getStatusLabelAttribute()
    {
        $statuses = [
            'pending' => 'معلق',
            'in_progress' => 'قيد التنفيذ',
            'completed' => 'مكتمل',
            'cancelled' => 'ملغي',
        ];

        return $statuses[$this->status] ?? $this->status;
    }
}
