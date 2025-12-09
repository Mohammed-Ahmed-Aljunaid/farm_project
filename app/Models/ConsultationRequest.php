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
    ];

    protected $casts = [
        'details' => 'array',
        'consultation_date' => 'date',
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
