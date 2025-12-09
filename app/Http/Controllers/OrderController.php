<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Models\Order;
use Illuminate\Http\Request;
use Spatie\QueryBuilder\QueryBuilder;
use Spatie\QueryBuilder\AllowedFilter;

class OrderController extends Controller
{
    public function index(Request $request)
    {
        $orders = QueryBuilder::for(Order::class)
            ->allowedFilters([
                'status',
                AllowedFilter::exact('buyer_id'),
                AllowedFilter::exact('product_id'),
            ])
            ->allowedSorts(['created_at', 'total_price'])
            ->with(['buyer', 'product'])
            ->paginate(10);

        return response()->json($orders);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'product_id' => 'required|exists:products,id',
            'quantity' => 'required|numeric|min:1',
        ]);

        $product = \App\Models\Product::findOrFail($validated['product_id']);

        // Basic stock check
        if ($product->quantity < $validated['quantity']) {
            return response()->json(['message' => 'Insufficient stock'], 400);
        }

        // Calculate total price
        $total_price = $product->price * $validated['quantity'];

        $order = Order::create([
            'buyer_id' => $request->user()->id,
            'product_id' => $validated['product_id'],
            'quantity' => $validated['quantity'],
            'total_price' => $total_price,
            'status' => 'pending'
        ]);

        return response()->json(['message' => 'Order placed successfully', 'order' => $order], 201);
    }

    public function show($id)
    {
        $order = Order::with(['buyer', 'product'])->findOrFail($id);
        return response()->json($order);
    }

    public function update(Request $request, $id)
    {
        $order = Order::findOrFail($id);

        $validated = $request->validate([
            'status' => 'required|in:pending,processing,completed,cancelled'
        ]);

        $order->update($validated);

        return response()->json(['message' => 'Order status updated', 'order' => $order]);
    }

    public function destroy($id)
    {
        $order = Order::findOrFail($id);
        $order->delete();
        return response()->json(['message' => 'Order deleted']);
    }

    /**
     * Get current user's purchases (as buyer)
     */
    public function myPurchases(Request $request)
    {
        $orders = Order::where('buyer_id', $request->user()->id)
            ->with(['product.seller', 'product.media'])
            ->orderBy('created_at', 'desc')
            ->paginate(10);

        return response()->json($orders);
    }

    /**
     * Get current user's sales (as seller)
     */
    public function mySales(Request $request)
    {
        $orders = Order::whereHas('product', function($query) use ($request) {
                $query->where('seller_id', $request->user()->id);
            })
            ->with(['buyer', 'product'])
            ->orderBy('created_at', 'desc')
            ->paginate(10);

        return response()->json($orders);
    }
}
