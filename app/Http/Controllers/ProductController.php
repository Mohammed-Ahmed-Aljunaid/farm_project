<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Models\Product;
use Illuminate\Http\Request;
use Carbon\Carbon;


class ProductController extends Controller
{
    /**
     * Display a listing of the resource.
     * Supports filtering by name, type, price, etc.
     */
    public function index(Request $request)
    {
        $query = Product::with(['seller']);

        // التصفية التلقائية حسب دور المستخدم
        $user = $request->user();
        
        // إذا كان المستخدم مشتري أو مزارع، يرى المنتجات المقبولة والمتوفرة فقط
        if ($user && in_array($user->role, ['buyer', 'farmer'])) {
            $query->where('status', 'approved')
                  ->where('quantity', '>', 0); // إخفاء المنتجات التي نفدت
        }
        
        // الأدمن يمكنه رؤية كل المنتجات والتصفية حسب الحالة
        if ($user && $user->role === 'admin' && $request->has('status') && $request->status != '') {
            $query->where('status', $request->status);
        }

        // Filter by type
        if ($request->has('type') && $request->type != '') {
            $query->where('type', $request->type);
        }

        // Filter by sales_method
        if ($request->has('sales_method') && $request->sales_method != '') {
            $query->where('sales_method', $request->sales_method);
        }

        // Search by name
        if ($request->has('search') && $request->search != '') {
            $query->where('name', 'like', '%' . $request->search . '%');
        }

        // Sort
        $sortBy = $request->get('sort', 'created_at');
        $sortOrder = $request->get('order', 'desc');
        $query->orderBy($sortBy, $sortOrder);

        $products = $query->paginate(15);

        return response()->json($products);
    }


    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'description' => 'nullable|string|max:1000', // إضافة: وصف المنتج
            'type' => 'required|string',
            'land_area' => 'nullable|numeric',
            'quantity' => 'required|numeric',
            'unit' => 'required|string',
            'location' => 'required|string',
            'sales_method' => 'required|in:store,auction',
            'price' => 'nullable|numeric|required_if:sales_method,store',
            'min_bid' => 'nullable|numeric|required_if:sales_method,auction',
            'auction_start' => 'nullable|date',
            'auction_end' => 'nullable|date',
            'image_file' => 'nullable|image|max:10240', // 10MB max
        ]);

        // Seller is the authenticated user
        $validated['seller_id'] = $request->user()->id ?? 1; // Fallback to 1 for testing if no auth yet
        $validated['status'] = 'pending'; // Default status

        $product = Product::create($validated);

        // Handle Image Upload with Spatie Media Library
        if ($request->hasFile('image_file')) {
            $product->addMediaFromRequest('image_file')
                ->toMediaCollection('products');
        }

        // إرسال إشعار للـ Admin
        $admins = \App\Models\User::where('role', 'admin')->get();
        foreach ($admins as $admin) {
            \App\Models\Notification::create([
                'user_id' => $admin->id,
                'type' => 'new_product',
                'title' => 'منتج جديد بانتظار الموافقة',
                'body' => "تم إضافة منتج جديد '{$product->name}' من قبل {$request->user()->name} ويحتاج للموافقة",
                'data' => json_encode([
                    'product_id' => $product->id,
                    'product_name' => $product->name,
                    'seller_id' => $product->seller_id,
                    'seller_name' => $request->user()->name
                ])
            ]);
        }

        return response()->json([
            'message' => 'Product created successfully',
            'product' => $product
        ], 201);
    }

    /**
     * Display the specified resource.
     */
    public function show($id)
    {
        $product = Product::with(['seller', 'bids.user'])->findOrFail($id);
        return response()->json($product);
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, $id)
    {
        $product = Product::findOrFail($id);
        
        // التحقق من الصلاحيات
        $this->authorize('update', $product);
        
        // Validation - all fields are optional for update
        $validated = $request->validate([
            'name' => 'sometimes|string|max:255',
            'description' => 'nullable|string|max:1000', // إضافة: وصف المنتج
            'type' => 'sometimes|string',
            'land_area' => 'nullable|numeric',
            'quantity' => 'sometimes|numeric',
            'unit' => 'sometimes|string',
            'location' => 'sometimes|string',
            'sales_method' => 'sometimes|in:store,auction',
            'price' => 'nullable|numeric',
            'min_bid' => 'nullable|numeric',
            'auction_start' => 'nullable|date',
            'auction_end' => 'nullable|date',
        ]);

        $product->update($validated);

        if ($request->hasFile('image_file')) {
            $product->clearMediaCollection('products');
            $product->addMediaFromRequest('image_file')->toMediaCollection('products');
        }

        return response()->json([
            'message' => 'Product updated successfully',
            'product' => $product
        ], 200);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy($id)
    {
        $product = Product::findOrFail($id);
        
        // التحقق من الصلاحيات
        $this->authorize('delete', $product);
        $product->delete(); // Spatie Media Library automatically deletes associated files

        return response()->json(['message' => 'Product deleted successfully']);
    }

    /**
     * Get statistics for products and auctions.
     */
    public function statistics(Request $request)
    {
        $userId = $request->user()->id;
        $role = $request->user()->role; // Ensure 'role' column exists or use Spatie permission

        $query = Product::query();
        if ($role === 'farmer') {
             $query->where('seller_id', $userId);
        }

        $stats = [
            'total' => (clone $query)->count(),
            'active_auctions' => (clone $query)->where('sales_method', 'auction')->where('status', 'approved')->where('auction_start', '<=', now())->where('auction_end', '>', now())->count(),
            'pending' => (clone $query)->where('status', 'pending')->count(),
            'sold' => (clone $query)->where('status', 'sold')->count(),
        ];

        return response()->json($stats);
    }

    /**
     * Scheduled task endpoint to update auction statuses.
     */
    public function checkAuctions()
    {
        // Start pending auctions
        $started = Product::where('sales_method', 'auction')
            ->where('status', 'approved')
            ->where('auction_start', '<=', now())
            ->where('auction_end', '>', now())
            //->update(['status' => 'active']); // If we used a separate status for active
            ->count();

        // End expired auctions
        $ended = Product::where('sales_method', 'auction')
            ->where('status', 'approved')
            ->where('auction_end', '<=', now())
            ->update(['status' => 'expired']);

        return response()->json([
            'message' => 'Auctions updated',
            'ended_count' => $ended
        ]);
    }

    /**
     * Get current user's products only
     */
    public function myProducts(Request $request)
    {
        $products = Product::where('seller_id', $request->user()->id)
            ->with(['bids'])
            ->orderBy('created_at', 'desc')
            ->paginate(10);

        return response()->json($products);
    }

    /**
     * Get approved products only
     */
    public function approvedProducts()
    {
        $products = Product::where('status', 'approved')
            ->with(['seller'])
            ->orderBy('created_at', 'desc')
            ->paginate(10);

        return response()->json($products);
    }

    /**
     * Get active auctions only
     */
    public function activeAuctions()
    {
        $products = Product::where('sales_method', 'auction')
            ->where('status', 'approved')
            ->where('auction_start', '<=', now())
            ->where('auction_end', '>', now())
            ->with(['seller', 'bids'])
            ->orderBy('auction_end', 'asc')
            ->paginate(10);

        return response()->json($products);
    }

    /**
     * Approve a product (Admin only)
     */
    public function approve($id)
    {
        $product = Product::findOrFail($id);
        $product->update(['status' => 'approved', 'admin_approval_date' => now()]);

        // إنشاء إشعار للبائع
        \App\Models\Notification::create([
            'user_id' => $product->seller_id,
            'title' => 'تمت الموافقة على منتجك',
            'body' => "تمت الموافقة على منتجك '{$product->name}' وأصبح متاحاً للعرض في المتجر",
            'type' => 'product_approved',
            'data' => json_encode([
                'product_id' => $product->id,
                'product_name' => $product->name
            ])
        ]);

        return response()->json([
            'message' => 'Product approved successfully',
            'product' => $product
        ], 200);
    }

    /**
     * Reject a product (Admin only)
     */
    public function reject(Request $request, $id)
    {
        $validated = $request->validate([
            'reason' => 'nullable|string|max:500'
        ]);

        $product = Product::findOrFail($id);
        $product->update([
            'status' => 'rejected',
            'rejection_reason' => $validated['reason'] ?? null
        ]);

        // إنشاء إشعار للبائع
        \App\Models\Notification::create([
            'user_id' => $product->seller_id,
            'title' => 'تم رفض منتجك',
            'body' => "تم رفض منتجك '{$product->name}'. السبب: " . ($validated['reason'] ?? 'لم يتم تحديد سبب'),
            'type' => 'product_rejected',
            'data' => json_encode([
                'product_id' => $product->id,
                'product_name' => $product->name,
                'reason' => $validated['reason'] ?? null
            ])
        ]);

        return response()->json([
            'message' => 'Product rejected successfully',
            'product' => $product
        ], 200);
    }
}
