<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Models\Order;
use Illuminate\Http\Request;
use Illuminate\Foundation\Auth\Access\AuthorizesRequests;


class OrderController extends Controller
{
    use AuthorizesRequests;
    public function index(Request $request)
    {
        $query = Order::with(['buyer', 'product.seller']);

        // Filter by status
        if ($request->has('status') && $request->status != '') {
            $query->where('status', $request->status);
        }

        // Filter by buyer_id
        if ($request->has('buyer_id')) {
            $query->where('buyer_id', $request->buyer_id);
        }

        // Filter by product_id
        if ($request->has('product_id')) {
            $query->where('product_id', $request->product_id);
        }

        // Sort
        $sortBy = $request->get('sort', 'created_at');
        $sortOrder = $request->get('order', 'desc');
        $query->orderBy($sortBy, $sortOrder);

        $orders = $query->paginate(15);

        return response()->json($orders);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'product_id' => 'required|exists:products,id',
            'quantity' => 'required|numeric|min:1',
        ]);

        $product = \App\Models\Product::findOrFail($validated['product_id']);

        // التحقق من أن المنتج معتمد
        if ($product->status !== 'approved') {
            return response()->json(['message' => 'هذا المنتج غير متاح للشراء'], 400);
        }

        // التحقق من أن المنتج للبيع المباشر وليس مزاد
        if ($product->sales_method === 'auction') {
            return response()->json(['message' => 'هذا المنتج مزاد، لا يمكن شراؤه مباشرة'], 400);
        }

        // التحقق من الكمية المتوفرة
        if ($product->quantity < $validated['quantity']) {
            return response()->json([
                'message' => 'الكمية المطلوبة غير متوفرة',
                'available' => $product->quantity,
                'requested' => $validated['quantity']
            ], 400);
        }

        // حساب السعر الإجمالي
        $total_price = $product->price * $validated['quantity'];

        // استخدام Transaction لضمان سلامة البيانات
        $order = \DB::transaction(function () use ($validated, $product, $total_price, $request) {
            // إنشاء الطلب
            $order = Order::create([
                'buyer_id' => $request->user()->id,
                'product_id' => $validated['product_id'],
                'quantity' => $validated['quantity'],
                'total_price' => $total_price,
                'status' => 'pending'
            ]);

            // تقليل الكمية من المنتج
            $product->decrement('quantity', $validated['quantity']);

            // إرسال إشعار للبائع
            \App\Models\Notification::create([
                'user_id' => $product->seller_id,
                'type' => 'new_order',
                'title' => 'طلب جديد',
                'body' => "لديك طلب جديد على منتج {$product->name} بكمية {$validated['quantity']} {$product->unit}",
                'data' => json_encode([
                    'order_id' => $order->id,
                    'product_id' => $product->id,
                    'quantity' => $validated['quantity']
                ])
            ]);

            // إرسال إشعار للمشتري
            \App\Models\Notification::create([
                'user_id' => $request->user()->id,
                'type' => 'order_created',
                'title' => 'تم إنشاء الطلب',
                'body' => "تم إنشاء طلبك على منتج {$product->name} بنجاح",
                'data' => json_encode([
                    'order_id' => $order->id,
                    'product_id' => $product->id
                ])
            ]);

            return $order;
        });

        return response()->json([
            'message' => 'تم إنشاء الطلب بنجاح',
            'order' => $order->load(['product', 'buyer'])
        ], 201);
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
            ->with(['product.seller'])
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

    /**
     * إلغاء طلب (للمشتري أو المسؤول)
     */
    public function cancel($id)
    {
        $order = Order::with('product')->findOrFail($id);
        
        // التحقق من الصلاحيات باستخدام Policy
        $this->authorize('cancel', $order);
        
        // لا يمكن إلغاء طلب مكتمل
        if ($order->status === 'completed') {
            return response()->json(['message' => 'لا يمكن إلغاء طلب مكتمل'], 400);
        }

        // لا يمكن إلغاء طلب ملغي مسبقاً
        if ($order->status === 'cancelled') {
            return response()->json(['message' => 'هذا الطلب ملغي مسبقاً'], 400);
        }
        
        // استخدام Transaction لضمان سلامة البيانات
        \DB::transaction(function () use ($order) {
            // إرجاع الكمية للمنتج
            $order->product->increment('quantity', $order->quantity);
            
            // تحديث حالة الطلب
            $order->update(['status' => 'cancelled']);

            // إرسال إشعار للبائع
            \App\Models\Notification::create([
                'user_id' => $order->product->seller_id,
                'type' => 'order_cancelled',
                'title' => 'تم إلغاء طلب',
                'body' => "تم إلغاء طلب على منتج {$order->product->name}",
                'data' => json_encode([
                    'order_id' => $order->id,
                    'product_id' => $order->product_id
                ])
            ]);

            // إرسال إشعار للمشتري
            \App\Models\Notification::create([
                'user_id' => $order->buyer_id,
                'type' => 'order_cancelled_confirmation',
                'title' => 'تم إلغاء الطلب',
                'body' => "تم إلغاء طلبك على منتج {$order->product->name} بنجاح",
                'data' => json_encode([
                    'order_id' => $order->id,
                    'product_id' => $order->product_id
                ])
            ]);
        });
        
        return response()->json([
            'message' => 'تم إلغاء الطلب بنجاح',
            'order' => $order->fresh()
        ]);
    }

    /**
     * تأكيد طلب (للبائع فقط)
     */
    public function confirm($id)
    {
        $order = Order::with('product')->findOrFail($id);
        
        // التحقق من الصلاحيات باستخدام Policy
        $this->authorize('confirm', $order);

        // التحقق من حالة الطلب
        if ($order->status !== 'pending') {
            return response()->json(['message' => 'لا يمكن تأكيد هذا الطلب'], 400);
        }

        $order->update(['status' => 'processing']);

        // إرسال إشعار للمشتري
        \App\Models\Notification::create([
            'user_id' => $order->buyer_id,
            'type' => 'order_confirmed',
            'title' => 'تم تأكيد الطلب',
            'body' => "تم تأكيد طلبك على منتج {$order->product->name}",
            'data' => json_encode([
                'order_id' => $order->id,
                'product_id' => $order->product_id
            ])
        ]);

        return response()->json([
            'message' => 'تم تأكيد الطلب بنجاح',
            'order' => $order->fresh()
        ]);
    }
}
