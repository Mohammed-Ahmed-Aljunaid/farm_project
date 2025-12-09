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
        'admin_response'
    ];

    protected $casts = [
        'details' => 'array'
    ];

    public function buyer()
    {
        return $this->belongsTo(User::class, 'buyer_id');
    }
}
