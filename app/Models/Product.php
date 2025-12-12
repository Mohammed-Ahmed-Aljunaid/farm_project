<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Spatie\MediaLibrary\HasMedia;
use Spatie\MediaLibrary\InteractsWithMedia;

class Product extends Model implements HasMedia
{
    use InteractsWithMedia; // Automatically handles product images (upload, resize, delete)
    protected $fillable = [
        'seller_id',
        'name',
        'description', // إضافة: وصف المنتج
        'type',
        'image_url',
        'land_area',
        'quantity',
        'unit',
        'location',
        'sales_method',
        'status',
        'price',
        'min_bid',
        'auction_start',
        'auction_end',
        'admin_approval_date',
        'rejection_reason',
    ];

    protected $casts = [
        'auction_start' => 'datetime',
        'auction_end' => 'datetime',
        'admin_approval_date' => 'datetime',
    ];

    public function seller()
    {
        return $this->belongsTo(User::class, 'seller_id');
    }

    public function bids()
    {
        return $this->hasMany(Bid::class);
    }
    
    public function orders()
    {
        return $this->hasMany(Order::class);
    }
}
