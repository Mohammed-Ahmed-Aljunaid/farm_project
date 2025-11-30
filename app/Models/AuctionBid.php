<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class AuctionBid extends Model
{
    use HasFactory;

    protected $fillable = [
        'auction_id',
        'bidder_id',
        'amount',
        'is_winning'
    ];

    protected $casts = [
        'amount' => 'decimal:2',
        'is_winning' => 'boolean',
    ];

    /**
     * علاقة المزايدة بالمزاد
     */
    public function auction()
    {
        return $this->belongsTo(Auction::class);
    }

    /**
     * علاقة المزايدة بالمزايد
     */
    public function bidder()
    {
        return $this->belongsTo(User::class, 'bidder_id');
    }
}
