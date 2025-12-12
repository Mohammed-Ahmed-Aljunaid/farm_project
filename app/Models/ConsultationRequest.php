<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class ConsultationRequest extends Model
{
    protected $fillable = [
        'farmer_id',
        'consultant_id',
        'type',
        'status',
        'details',
        'report',
        'notes',
        'consultation_date',
        'governorate',
        'region',
        // حقول الاستشارة الخدمية
        'land_area',
        'soil_type',
        'water_type',
        'suitable_crops',
        'requirements',
        // حقول الاستشارة الزراعية
        'crop_type',
        'crop_quality',
        'ready_quantity',
        'harvest_date',
        'crop_image',
    ];

    protected $casts = [
        'details' => 'array',
        'consultation_date' => 'date',
        'harvest_date' => 'date', // إضافة
        'land_area' => 'decimal:2', // إضافة
        'ready_quantity' => 'decimal:2', // إضافة
    ];

    public function farmer()
    {
        return $this->belongsTo(User::class, 'farmer_id');
    }

    public function consultant()
    {
        return $this->belongsTo(User::class, 'consultant_id');
    }
}
