<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Models\Bid;
use Illuminate\Http\Request;


class BidController extends Controller
{
    public function index(Request $request)
    {
        $query = Bid::with(['user', 'product']);

        // Filter by product_id
        if ($request->has('product_id')) {
            $query->where('product_id', $request->product_id);
        }

        // Filter by user_id
        if ($request->has('user_id')) {
            $query->where('user_id', $request->user_id);
        }

        // Sort
        $sortBy = $request->get('sort', 'created_at');
        $sortOrder = $request->get('order', 'desc');
        $query->orderBy($sortBy, $sortOrder);

        $bids = $query->paginate(20);

        return response()->json($bids);
    }

    /**
     * Store a newly created bid in storage.
     */
    public function store(Request $request)
    {
        // التحقق من أن المستخدم لديه صلاحية المشتري
        if ($request->user()->role !== 'buyer') {
            return response()->json(['message' => 'عذراً، المزايدة متاحة للمشترين فقط'], 403);
        }

        $validated = $request->validate([
            'product_id' => 'required|exists:products,id',
            'amount' => 'required|numeric|min:0',
        ]);

        $product = \App\Models\Product::findOrFail($validated['product_id']);

        // التحقق من أن المنتج مزاد
        if ($product->sales_method !== 'auction') {
            return response()->json(['message' => 'هذا المنتج ليس مزاداً'], 400);
        }

        // التحقق من أن المنتج معتمد
        if ($product->status !== 'approved') {
            return response()->json(['message' => 'هذا المزاد غير نشط'], 400);
        }

        // التحقق من أن المزاد نشط (ضمن الوقت المحدد)
        $now = \Carbon\Carbon::now();
        $auctionStart = \Carbon\Carbon::parse($product->auction_start);
        $auctionEnd = \Carbon\Carbon::parse($product->auction_end);
        
        if ($now->lt($auctionStart)) {
            return response()->json([
                'message' => 'المزاد لم يبدأ بعد',
                'current_time' => $now->format('Y-m-d H:i:s'),
                'auction_start' => $auctionStart->format('Y-m-d H:i:s'),
                'difference_seconds' => $now->diffInSeconds($auctionStart, false)
            ], 400);
        }
        
        if ($now->gt($auctionEnd)) {
            return response()->json([
                'message' => 'المزاد انتهى',
                'current_time' => $now->format('Y-m-d H:i:s'),
                'auction_end' => $auctionEnd->format('Y-m-d H:i:s')
            ], 400);
        }

        // منع المزايدة على المنتج الخاص بك
        if ($product->seller_id == $request->user()->id) {
            return response()->json(['message' => 'لا يمكنك المزايدة على منتجك الخاص'], 403);
        }

        // التحقق من الحد الأدنى للمزايدة
        if ($validated['amount'] < $product->min_bid) {
            return response()->json([
                'message' => 'المبلغ أقل من الحد الأدنى للمزايدة',
                'min_bid' => $product->min_bid,
                'your_bid' => $validated['amount']
            ], 400);
        }

        // التحقق من آخر مزايدة
        $lastBid = Bid::where('product_id', $product->id)
            ->orderBy('amount', 'desc')
            ->first();

        if ($lastBid && $validated['amount'] <= $lastBid->amount) {
            return response()->json([
                'message' => 'يجب أن يكون المبلغ أكبر من آخر مزايدة',
                'last_bid' => $lastBid->amount,
                'your_bid' => $validated['amount'],
                'minimum_required' => $lastBid->amount + 1
            ], 400);
        }

        // إنشاء المزايدة
        $bid = Bid::create([
            'buyer_id' => $request->user()->id,
            'product_id' => $validated['product_id'],
            'amount' => $validated['amount']
        ]);

        // إرسال إشعار للبائع
        \App\Models\Notification::create([
            'user_id' => $product->seller_id,
            'type' => 'new_bid',
            'title' => 'مزايدة جديدة',
            'body' => "مزايدة جديدة على {$product->name} بمبلغ {$validated['amount']} ريال",
            'data' => json_encode([
                'product_id' => $product->id,
                'bid_id' => $bid->id,
                'amount' => $validated['amount']
            ])
        ]);

        // إرسال إشعار للمزايد
        \App\Models\Notification::create([
            'user_id' => $request->user()->id,
            'type' => 'bid_placed',
            'title' => 'تم تقديم مزايدتك',
            'body' => "تم تقديم مزايدتك على {$product->name} بمبلغ {$validated['amount']} ريال بنجاح",
            'data' => json_encode([
                'product_id' => $product->id,
                'bid_id' => $bid->id
            ])
        ]);

        // إشعار للمزايدين السابقين (اختياري)
        $previousBidders = Bid::where('product_id', $product->id)
            ->where('buyer_id', '!=', $request->user()->id)
            ->distinct('buyer_id')
            ->pluck('buyer_id');

        foreach ($previousBidders as $bidderId) {
            \App\Models\Notification::create([
                'user_id' => $bidderId,
                'type' => 'outbid',
                'title' => 'تم تجاوز مزايدتك',
                'body' => "تم تجاوز مزايدتك على {$product->name}. المزايدة الجديدة: {$validated['amount']} ريال",
                'data' => json_encode([
                    'product_id' => $product->id,
                    'new_bid_amount' => $validated['amount']
                ])
            ]);
        }

        return response()->json([
            'message' => 'تم إضافة المزايدة بنجاح',
            'bid' => $bid->load(['buyer', 'product'])
        ], 201);
    }

    /**
     * Display the specified bid.
     */
    public function show($id)
    {
        $bid = Bid::with(['user', 'product'])->findOrFail($id);
        return response()->json($bid);
    }

    /**
     * Update the specified bid.
     */
    public function update(Request $request, $id)
    {
        $bid = Bid::findOrFail($id);

        // Only the bid owner can update their bid
        if ($bid->user_id !== $request->user()->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $validated = $request->validate([
            'amount' => 'required|numeric|min:0',
        ]);

        $product = $bid->product;

        // Check if auction is still active
        if ($product->sales_method !== 'auction' || $product->status !== 'approved') {
            return response()->json(['message' => 'Auction is not active'], 400);
        }

        // Check if new bid is higher than current max bid
        $highestBid = $product->bids()->where('id', '!=', $id)->max('amount') ?? $product->min_bid;
        if ($validated['amount'] <= $highestBid) {
            return response()->json(['message' => 'Bid must be higher than current highest bid: ' . $highestBid], 422);
        }

        $bid->update($validated);

        return response()->json(['message' => 'Bid updated successfully', 'bid' => $bid]);
    }

    /**
     * Remove the specified bid.
     */
    public function destroy(Request $request, $id)
    {
        $bid = Bid::findOrFail($id);

        // Only the bid owner or admin can delete
        if ($bid->user_id !== $request->user()->id && $request->user()->role !== 'admin') {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        $bid->delete();

        return response()->json(['message' => 'Bid deleted successfully']);
    }

    /**
     * Get current user's bids
     */
    public function myBids(Request $request)
    {
        $bids = Bid::where('buyer_id', $request->user()->id)
            ->with(['product.seller'])
            ->orderBy('created_at', 'desc')
            ->paginate(10);

        return response()->json($bids);
    }

    /**
     * Get auctions won by current user
     */
    public function wonAuctions(Request $request)
    {
        $bids = Bid::where('buyer_id', $request->user()->id)
            ->where('is_winner', true)
            ->with(['product.seller'])
            ->orderBy('created_at', 'desc')
            ->paginate(10);

        return response()->json($bids);
    }

    /**
     * Get auctions lost by current user
     */
    public function lostAuctions(Request $request)
    {
        $bids = Bid::where('buyer_id', $request->user()->id)
            ->where('is_winner', false)
            ->whereHas('product', function($query) {
                // المزاد يجب أن يكون منتهي: إما status = 'closed' أو auction_end <= now
                $query->where(function($q) {
                    $q->where('status', 'closed')
                      ->orWhere('auction_end', '<=', now());
                });
            })
            ->with(['product.seller'])
            ->orderBy('created_at', 'desc')
            ->paginate(10);

        return response()->json($bids);
    }
}
