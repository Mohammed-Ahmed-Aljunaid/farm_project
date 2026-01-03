<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Order extends Model
{
    protected $fillable = [
        'buyer_id',
        'product_id',
        'quantity',
        'total_price',
        'status',
        'delivery_method',
        'contact_seller',
    ];

    protected $casts = [
        'contact_seller' => 'boolean',
    ];

    public function buyer()
    {
        return $this->belongsTo(User::class, 'buyer_id');
    }

    public function product()
    {
        return $this->belongsTo(Product::class);
    }

    public function logisticsRequests()
    {
        return $this->hasMany(LogisticsRequest::class, 'order_id');
    }
}
