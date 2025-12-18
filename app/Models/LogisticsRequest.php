<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class LogisticsRequest extends Model
{
    protected $fillable = [
        'buyer_id',
        'type',
        'status',
        'details',
        'admin_response',
        'requester_name',
        'requester_phone',
        'requester_type',
        'needs_transport',
        'needs_cooling',
        'needs_packaging',
        'pickup_location',
        'delivery_location',
        'estimated_weight',
        'requested_date',
        'estimated_cost'
    ];

    protected $casts = [
        'details' => 'array'
    ];

    public function buyer()
    {
        return $this->belongsTo(User::class, 'buyer_id');
    }
}
