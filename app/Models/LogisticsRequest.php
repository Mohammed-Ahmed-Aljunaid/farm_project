<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class LogisticsRequest extends Model
{
    protected $fillable = [
        'buyer_id',
        'order_id',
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
        'estimated_cost',
        'buyer_response',
        'response_date',
        'buyer_response_date'
    ];

    protected $casts = [
        'details' => 'array',
        'response_date' => 'datetime',
        'buyer_response_date' => 'datetime'
    ];

    public function buyer()
    {
        return $this->belongsTo(User::class, 'buyer_id');
    }

    public function order()
    {
        return $this->belongsTo(Order::class, 'order_id');
    }
}
