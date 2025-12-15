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
        $validated = $request->validate([
            'product_id' => 'required|exists:products,id',
            'amount' => 'required|numeric|min:0',
        ]);

        $product = \App\Models\Product::findOrFail($validated['product_id']);

        if ($product->sales_method !== 'auction') {
            return response()->json(['message' => 'This product is not for auction'], 400);
        }

        // Prevent self-bidding
        if ($product->seller_id == $request->user()->id) {
            return response()->json(['message' => 'You cannot bid on your own product'], 403);
        }

        // Check if bid is higher than current max bid (simple check)
        $highestBid = $product->bids()->max('amount') ?? $product->min_bid;
        if ($validated['amount'] <= $highestBid) {
             return response()->json(['message' => 'Bid must be higher than current highest bid: ' . $highestBid], 422);
        }

        $bid = Bid::create([
            'user_id' => $request->user()->id,
            'product_id' => $validated['product_id'],
            'amount' => $validated['amount']
        ]);

        return response()->json(['message' => 'Bid placed successfully', 'bid' => $bid], 201);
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
        $bids = Bid::where('user_id', $request->user()->id)
            ->with(['product.seller', 'product.media'])
            ->orderBy('created_at', 'desc')
            ->paginate(10);

        return response()->json($bids);
    }

    /**
     * Get auctions won by current user
     */
    public function wonAuctions(Request $request)
    {
        $bids = Bid::where('user_id', $request->user()->id)
            ->where('is_winner', true)
            ->with(['product.seller', 'product.media'])
            ->orderBy('created_at', 'desc')
            ->paginate(10);

        return response()->json($bids);
    }

    /**
     * Get auctions lost by current user
     */
    public function lostAuctions(Request $request)
    {
        $bids = Bid::where('user_id', $request->user()->id)
            ->where('is_winner', false)
            ->whereHas('product', function($query) {
                $query->where('status', 'expired');
            })
            ->with(['product.seller', 'product.media'])
            ->orderBy('created_at', 'desc')
            ->paginate(10);

        return response()->json($bids);
    }
}
