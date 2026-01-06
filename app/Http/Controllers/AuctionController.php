<?php

namespace App\Http\Controllers;

use App\Models\Product;
use Illuminate\Http\Request;

class AuctionController extends Controller
{
    /**
     * Display a listing of auctions
     */
    public function index(Request $request)
    {
        $query = Product::where('sales_method', 'auction')
            ->with([
                'seller', 
                'media',
                'bids' => function($query) {
                    $query->with('buyer')->orderBy('amount', 'desc');
                }
            ]);

        // Filter by status
        if ($request->has('status')) {
            if ($request->status === 'active') {
                $query->where('status', 'approved')
                    ->where('auction_start', '<=', now())
                    ->where('auction_end', '>', now());
            } elseif ($request->status === 'upcoming') {
                $query->where('status', 'approved')
                    ->where('auction_start', '>', now());
            } elseif ($request->status === 'ended') {
                $query->where('auction_end', '<=', now());
            } else {
                $query->where('status', $request->status);
            }
        }

        $auctions = $query->orderBy('auction_end', 'asc')
            ->paginate(15);

        // إضافة معلومات المزايدات لكل مزاد
        $auctions->getCollection()->transform(function ($auction) {
            // استخدم البيانات المحملة مسبقاً بدلاً من استعلام جديد
            $highestBid = $auction->bids->first(); // first bid is already sorted by amount desc
            
            $auction->highest_bid = $highestBid ? $highestBid->amount : $auction->min_bid;
            $auction->total_bids = $auction->bids->count();
            
            // تحديد الفائز للمزادات المنتهية
            if ($auction->auction_end <= now() && $highestBid) {
                $auction->current_winner = $highestBid->buyer;
                $auction->auction_status = 'completed';
            } else {
                $auction->current_winner = $highestBid ? $highestBid->buyer : null;
                $auction->auction_status = $auction->auction_end > now() ? 'active' : 'ended';
            }
            
            // حساب الوقت المتبقي
            if ($auction->auction_end > now()) {
                $auction->time_remaining = now()->diffInSeconds($auction->auction_end);
            } else {
                $auction->time_remaining = 0;
            }
            
            return $auction;
        });

        return response()->json($auctions);
    }

    /**
     * Display the specified auction
     */
    public function show($id)
    {
        $auction = Product::where('sales_method', 'auction')
            ->with([
                'seller', 
                'media',
                'bids' => function($query) {
                    $query->with('buyer')->orderBy('amount', 'desc');
                }
            ])
            ->findOrFail($id);

        // جلب المزايدات مع معلومات المزايدين (already loaded above)
        $bids = $auction->bids;

        $highestBid = $bids->first();
        
        // إضافة معلومات إضافية
        $auction->highest_bid = $highestBid ? $highestBid->amount : $auction->min_bid;
        $auction->total_bids = $bids->count();
        $auction->current_winner = $highestBid ? $highestBid->buyer : null;
        $auction->bid_history = $bids;
        
        // حالة المزاد
        $now = now();
        if ($now < $auction->auction_start) {
            $auction->auction_status = 'upcoming';
            $auction->time_until_start = $now->diffInSeconds($auction->auction_start);
        } elseif ($now > $auction->auction_end) {
            $auction->auction_status = 'ended';
            $auction->time_remaining = 0;
        } else {
            $auction->auction_status = 'active';
            $auction->time_remaining = $now->diffInSeconds($auction->auction_end);
        }

        return response()->json($auction);
    }

    /**
     * Create a new auction
     */
    public function store(Request $request)
    {
        $validated = $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'required|string',
            'product_type' => 'required|string',
            'quantity' => 'required|numeric|min:0.01',
            'unit' => 'required|string',
            'location' => 'nullable|string',
            'starting_price' => 'required|numeric|min:0.01',
            'minimum_increment' => 'nullable|numeric|min:1',
            'start_date' => 'required|date|after_or_equal:now',
            'end_date' => 'required|date|after:start_date',
            'images' => 'nullable|array',
        ]);

        // Map frontend fields to database fields
        $productData = [
            'name' => $validated['title'],
            'description' => $validated['description'],
            'type' => $validated['product_type'],
            'quantity' => $validated['quantity'],
            'unit' => $validated['unit'],
            'location' => $validated['location'] ?? null,
            'min_bid' => $validated['starting_price'],
            'minimum_increment' => $validated['minimum_increment'] ?? 10.00,
            'auction_start' => $validated['start_date'],
            'auction_end' => $validated['end_date'],
            'sales_method' => 'auction',
            'seller_id' => $request->user()->id, // Admin is the creator
            'status' => 'approved', // Auto-approve since admin creates it
        ];

        $auction = Product::create($productData);

        // Handle images if provided (base64 encoded)
        if (!empty($validated['images'])) {
            foreach ($validated['images'] as $index => $imageData) {
                if (preg_match('/^data:image\/(\w+);base64,/', $imageData, $type)) {
                    $imageData = substr($imageData, strpos($imageData, ',') + 1);
                    $imageData = base64_decode($imageData);
                    $extension = strtolower($type[1]);
                    
                    $fileName = 'auction_' . $auction->id . '_' . $index . '.' . $extension;
                    $auction->addMediaFromString($imageData)
                        ->usingFileName($fileName)
                        ->toMediaCollection('products');
                }
            }
        }

        return response()->json([
            'message' => 'تم إنشاء المزاد بنجاح',
            'auction' => $auction->load('media')
        ], 201);
    }

    /**
     * Update an auction
     */
    public function update(Request $request, $id)
    {
        $auction = Product::where('sales_method', 'auction')
            ->findOrFail($id);

        $validated = $request->validate([
            'title' => 'sometimes|string|max:255',
            'description' => 'sometimes|string',
            'product_type' => 'sometimes|string',
            'quantity' => 'sometimes|numeric|min:0.01',
            'unit' => 'sometimes|string',
            'location' => 'sometimes|string',
            'starting_price' => 'sometimes|numeric|min:0.01',
            'minimum_increment' => 'sometimes|numeric|min:1',
            'start_date' => 'sometimes|date',
            'end_date' => 'sometimes|date',
            'images' => 'nullable|array',
        ]);

        // Map frontend fields to database fields
        $updateData = [];
        if (isset($validated['title'])) $updateData['name'] = $validated['title'];
        if (isset($validated['description'])) $updateData['description'] = $validated['description'];
        if (isset($validated['product_type'])) $updateData['type'] = $validated['product_type'];
        if (isset($validated['quantity'])) $updateData['quantity'] = $validated['quantity'];
        if (isset($validated['unit'])) $updateData['unit'] = $validated['unit'];
        if (isset($validated['location'])) $updateData['location'] = $validated['location'];
        if (isset($validated['starting_price'])) $updateData['min_bid'] = $validated['starting_price'];
        if (isset($validated['minimum_increment'])) $updateData['minimum_increment'] = $validated['minimum_increment'];
        if (isset($validated['start_date'])) $updateData['auction_start'] = $validated['start_date'];
        if (isset($validated['end_date'])) $updateData['auction_end'] = $validated['end_date'];

        // ✅ إعادة تفعيل المزاد إذا تم تحديث التواريخ
        if (isset($validated['start_date']) || isset($validated['end_date'])) {
            // إذا كان المزاد مغلقاً، أعد حالته إلى approved
            if ($auction->status === 'closed') {
                $updateData['status'] = 'approved';
            }
        }

        $auction->update($updateData);

        // Handle images if provided
        if (!empty($validated['images'])) {
            $auction->clearMediaCollection('products');
            foreach ($validated['images'] as $index => $imageData) {
                if (preg_match('/^data:image\/(\w+);base64,/', $imageData, $type)) {
                    $imageData = substr($imageData, strpos($imageData, ',') + 1);
                    $imageData = base64_decode($imageData);
                    $extension = strtolower($type[1]);
                    
                    $fileName = 'auction_' . $auction->id . '_' . $index . '.' . $extension;
                    $auction->addMediaFromString($imageData)
                        ->usingFileName($fileName)
                        ->toMediaCollection('products');
                }
            }
        }

        return response()->json([
            'message' => 'تم تحديث المزاد بنجاح',
            'auction' => $auction->load('media')
        ], 200);
    }

    /**
     * Delete an auction
     */
    public function destroy($id)
    {
        $auction = Product::where('sales_method', 'auction')
            ->findOrFail($id);
        
        $auction->delete();

        return response()->json([
            'message' => 'Auction deleted successfully'
        ], 200);
    }

    /**
     * Get auction statistics
     */
    public function statistics()
    {
        $total = Product::where('sales_method', 'auction')->count();
        $active = Product::where('sales_method', 'auction')
            ->where('status', 'approved')
            ->where('auction_start', '<=', now())
            ->where('auction_end', '>', now())
            ->count();
        $ended = Product::where('sales_method', 'auction')
            ->where('auction_end', '<=', now())
            ->count();
        $pending = Product::where('sales_method', 'auction')
            ->where('status', 'pending')
            ->count();

        return response()->json([
            'total' => $total,
            'active' => $active,
            'ended' => $ended,
            'pending' => $pending
        ]);
    }

    /**
     * Get farmer's auctions
     */
    public function myAuctions(Request $request)
    {
        $auctions = Product::where('sales_method', 'auction')
            ->where('seller_id', $request->user()->id)
            ->with(['media', 'bids'])
            ->orderBy('created_at', 'desc')
            ->paginate(15);

        return response()->json($auctions);
    }

    /**
     * Cancel an auction
     */
    public function cancel(Request $request, $id)
    {
        $auction = Product::where('sales_method', 'auction')
            ->findOrFail($id);

        $auction->update(['status' => 'cancelled']);

        return response()->json([
            'message' => 'تم إلغاء المزاد بنجاح',
            'auction' => $auction
        ], 200);
    }

    /**
     * Complete an auction
     */
    public function complete(Request $request, $id)
    {
        $auction = Product::where('sales_method', 'auction')
            ->findOrFail($id);

        $auction->update(['status' => 'completed']);

        return response()->json([
            'message' => 'تم إكمال المزاد بنجاح',
            'auction' => $auction
        ], 200);
    }
}
