<?php

use Illuminate\Foundation\Inspiring;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\Schedule;
use App\Models\Product;
use App\Models\Bid;
use App\Models\Notification;

Artisan::command('inspire', function () {
    $this->comment(Inspiring::quote());
})->purpose('Display an inspiring quote');

/**
 * Scheduler: إغلاق المزادات المنتهية تلقائياً
 * يعمل كل دقيقة للتحقق من المزادات المنتهية
 */
Schedule::call(function () {
    $now = now();
    
    // جلب المزادات المنتهية والنشطة
    $expiredAuctions = Product::where('sales_method', 'auction')
        ->where('auction_end', '<=', $now)
        ->where('status', 'approved')
        ->get();
    
    foreach ($expiredAuctions as $auction) {
        // تحديد الفائز (أعلى مزايدة)
        $winningBid = Bid::where('product_id', $auction->id)
            ->orderBy('amount', 'desc')
            ->first();
        
        if ($winningBid) {
            // تحديث المزايدة الفائزة
            $winningBid->update(['is_winner' => true]);
            
            // إرسال إشعار للفائز
            Notification::create([
                'user_id' => $winningBid->buyer_id,
                'type' => 'auction_won',
                'title' => 'مبروك! فزت في المزاد',
                'message' => "تهانينا! فزت في مزاد {$auction->name} بمبلغ {$winningBid->amount} ريال",
                'data' => json_encode([
                    'product_id' => $auction->id,
                    'bid_amount' => $winningBid->amount
                ])
            ]);
            
            // إرسال إشعار للبائع
            Notification::create([
                'user_id' => $auction->seller_id,
                'type' => 'auction_ended',
                'title' => 'انتهى المزاد',
                'message' => "انتهى مزاد {$auction->name} بنجاح. المبلغ النهائي: {$winningBid->amount} ريال",
                'data' => json_encode([
                    'product_id' => $auction->id,
                    'winner_id' => $winningBid->buyer_id,
                    'final_amount' => $winningBid->amount
                ])
            ]);
            
            \Log::info('Auction closed with winner', [
                'auction_id' => $auction->id,
                'winner_id' => $winningBid->buyer_id,
                'amount' => $winningBid->amount
            ]);
        } else {
            // لا توجد مزايدات - إشعار للبائع
            Notification::create([
                'user_id' => $auction->seller_id,
                'type' => 'auction_ended_no_bids',
                'title' => 'انتهى المزاد',
                'message' => "انتهى مزاد {$auction->name} بدون مزايدات",
                'data' => json_encode(['product_id' => $auction->id])
            ]);
            
            \Log::info('Auction closed without bids', [
                'auction_id' => $auction->id
            ]);
        }
        
        // تحديث حالة المزاد إلى مغلق
        $auction->update(['status' => 'closed']);
    }
    
    if ($expiredAuctions->count() > 0) {
        \Log::info('Auctions auto-closed', [
            'count' => $expiredAuctions->count(),
            'timestamp' => $now
        ]);
    }
})->everyMinute()->name('close-expired-auctions')->withoutOverlapping();
