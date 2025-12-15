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
            ->with(['seller', 'media', 'bids']);

        // Filter by status
        if ($request->has('status')) {
            if ($request->status === 'active') {
                $query->where('status', 'approved')
                    ->where('auction_start', '<=', now())
                    ->where('auction_end', '>', now());
            } else {
                $query->where('status', $request->status);
            }
        }

        $auctions = $query->orderBy('auction_end', 'asc')
            ->paginate(15);

        return response()->json($auctions);
    }

    /**
     * Display the specified auction
     */
    public function show($id)
    {
        $auction = Product::where('sales_method', 'auction')
            ->with(['seller', 'media', 'bids.user'])
            ->findOrFail($id);

        return response()->json($auction);
    }

    /**
     * Create a new auction
     */
    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'type' => 'required|string',
            'quantity' => 'required|numeric',
            'unit' => 'required|string',
            'location' => 'required|string',
            'min_bid' => 'required|numeric',
            'auction_start' => 'required|date',
            'auction_end' => 'required|date|after:auction_start',
            'image_file' => 'nullable|image|max:10240',
        ]);

        $validated['sales_method'] = 'auction';
        $validated['seller_id'] = $request->user()->id;
        $validated['status'] = 'pending';

        $auction = Product::create($validated);

        if ($request->hasFile('image_file')) {
            $auction->addMediaFromRequest('image_file')
                ->toMediaCollection('products');
        }

        return response()->json([
            'message' => 'Auction created successfully',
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
            'name' => 'sometimes|string|max:255',
            'type' => 'sometimes|string',
            'quantity' => 'sometimes|numeric',
            'unit' => 'sometimes|string',
            'location' => 'sometimes|string',
            'min_bid' => 'sometimes|numeric',
            'auction_start' => 'sometimes|date',
            'auction_end' => 'sometimes|date',
        ]);

        $auction->update($validated);

        if ($request->hasFile('image_file')) {
            $auction->clearMediaCollection('products');
            $auction->addMediaFromRequest('image_file')->toMediaCollection('products');
        }

        return response()->json([
            'message' => 'Auction updated successfully',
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
}
