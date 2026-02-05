<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Models\LogisticsRequest;
use Illuminate\Http\Request;


class LogisticsRequestController extends Controller
{
    public function index(Request $request)
    {
        $query = LogisticsRequest::with(['buyer', 'order.product.seller']);

        // Filter by type
        if ($request->has('type') && $request->type != '') {
            $query->where('type', $request->type);
        }

        // Filter by status
        if ($request->has('status') && $request->status != '') {
            $query->where('status', $request->status);
        }

        // Filter by requester_type
        if ($request->has('requester_type') && $request->requester_type != '') {
            $query->where('requester_type', $request->requester_type);
        }

        // Filter by buyer_id
        if ($request->has('buyer_id')) {
            $query->where('buyer_id', $request->buyer_id);
        }

        $requests = $query->orderBy('created_at', 'desc')->paginate(15);

        return response()->json($requests);
    }

    public function store(Request $request)
    {
        $user = $request->user();
        
        $validated = $request->validate([
            'order_id' => 'nullable|exists:orders,id',
            'type' => 'required|string',
            'details' => 'required|array',
            'needs_transport' => 'boolean',
            'needs_cooling' => 'boolean',
            'needs_packaging' => 'boolean',
            'pickup_location' => 'nullable|string',
            'delivery_location' => 'nullable|string',
            'estimated_weight' => 'nullable|numeric',
            'requested_date' => 'nullable|date',
        ]);

        // إذا كان الطلب مرتبط بطلب شراء، التحقق من ملكية الطلب
        if (isset($validated['order_id'])) {
            $order = \App\Models\Order::findOrFail($validated['order_id']);
            if ($order->buyer_id !== $user->id) {
                return response()->json(['message' => 'غير مصرح لك بطلب خدمة لوجستية لهذا الطلب'], 403);
            }
        }

        $logistics = LogisticsRequest::create([
            'buyer_id' => $user->id,
            'order_id' => $validated['order_id'] ?? null,
            'type' => $validated['type'],
            'status' => 'pending',
            'details' => $validated['details'],
            // ملء البيانات تلقائياً من المستخدم المسجل
            'requester_name' => $user->name,
            'requester_phone' => $user->phone,
            'requester_type' => $user->role, // buyer أو farmer تلقائياً من دور المستخدم
            'needs_transport' => $validated['needs_transport'] ?? false,
            'needs_cooling' => $validated['needs_cooling'] ?? false,
            'needs_packaging' => $validated['needs_packaging'] ?? false,
            'pickup_location' => $validated['pickup_location'] ?? null,
            'delivery_location' => $validated['delivery_location'] ?? null,
            'estimated_weight' => $validated['estimated_weight'] ?? null,
            'requested_date' => $validated['requested_date'] ?? null,
        ]);

        return response()->json(['message' => 'تم إرسال طلب الخدمة اللوجستية بنجاح', 'data' => $logistics], 201);
    }

    public function show($id)
    {
        $request = LogisticsRequest::with('buyer')->findOrFail($id);
        return response()->json($request);
    }

    public function update(Request $request, $id)
    {
        $logistics = LogisticsRequest::findOrFail($id);
        
        $validated = $request->validate([
            'status' => 'sometimes|string',
            'admin_response' => 'nullable|string'
        ]);

        $logistics->update($validated);
        
        return response()->json(['message' => 'Updated successfully', 'data' => $logistics]);
    }
    
    /**
     * Admin responds to logistics request
     */
    public function respond(Request $request, $id)
    {
        $validated = $request->validate([
            'estimated_cost' => 'required|numeric|min:0',
            'admin_response' => 'required|string|max:1000',
            'execution_date' => 'nullable|date'
        ]);

        $logistics = LogisticsRequest::with('buyer')->findOrFail($id);
        
        $logistics->update([
            'estimated_cost' => $validated['estimated_cost'],
            'admin_response' => $validated['admin_response'],
            'status' => 'responded',
            'response_date' => now()
        ]);

        // إرسال إشعار للطالب
        if ($logistics->buyer) {
            $logistics->buyer->notifications()->create([
                'type' => 'logistics_responded',
                'title' => 'استجابة لطلبك اللوجستي',
                'body' => "تمت الاستجابة لطلبك اللوجستي #{$logistics->id}. التكلفة المقدرة: {$validated['estimated_cost']} ريال",
                'data' => json_encode([
                    'logistics_id' => $logistics->id,
                    'estimated_cost' => $validated['estimated_cost'],
                    'admin_response' => $validated['admin_response'],
                    'responded_at' => now()->toDateTimeString()
                ])
            ]);
        }

        return response()->json([
            'success' => true,
            'message' => 'تم إرسال الاستجابة بنجاح',
            'data' => $logistics
        ]);
    }
    
    public function destroy($id)
    {
        LogisticsRequest::findOrFail($id)->delete();
        return response()->json(['message' => 'Deleted successfully']);
    }
    
    /**
     * Get current user's logistics requests
     */
    public function myRequests(Request $request)
    {
        $requests = LogisticsRequest::where('buyer_id', $request->user()->id)
            ->orderBy('created_at', 'desc')
            ->paginate(15);
        
        return response()->json($requests);
    }

    public function statistics()
    {
        $stats = [
            'total' => LogisticsRequest::count(),
            'pending' => LogisticsRequest::where('status', 'pending')->count(),
            'responded' => LogisticsRequest::where('status', 'responded')->count(),
            'accepted' => LogisticsRequest::where('status', 'accepted')->count(),
            'rejected' => LogisticsRequest::where('status', 'rejected')->count(),
            'completed' => LogisticsRequest::where('status', 'completed')->count(),
            'by_type' => LogisticsRequest::selectRaw('type, COUNT(*) as count')
                ->groupBy('type')
                ->pluck('count', 'type')
        ];

        return response()->json($stats);
    }

    /**
     * قبول العرض اللوجستي من المشتري
     */
    public function acceptOffer(Request $request, $id)
    {
        $logistics = LogisticsRequest::with('buyer')->findOrFail($id);
        
        // التحقق من أن الطلب يخص المستخدم الحالي
        if ($logistics->buyer_id !== $request->user()->id) {
            return response()->json(['message' => 'غير مصرح لك بهذا الإجراء'], 403);
        }
        
        // التحقق من أن الطلب في حالة responded
        if ($logistics->status !== 'responded') {
            return response()->json(['message' => 'لا يمكن قبول هذا الطلب في حالته الحالية'], 400);
        }
        
        $logistics->update([
            'status' => 'accepted',
            'buyer_response' => 'تم قبول العرض',
            'buyer_response_date' => now()
        ]);
        
        // تحديث حالة الطلب الأصلي إلى "مكتمل"
        if ($logistics->order_id) {
            \App\Models\Order::where('id', $logistics->order_id)
                ->update(['status' => 'completed']);
        }
        
        // إرسال إشعار للأدمن
        $admins = \App\Models\User::where('role', 'admin')->get();
        foreach ($admins as $admin) {
            $admin->notifications()->create([
                'type' => 'logistics_accepted',
                'title' => 'قبول عرض لوجستي',
                'body' => "قام {$logistics->buyer->name} بقبول العرض اللوجستي {$logistics->id}",
                'data' => json_encode([
                    'logistics_id' => $logistics->id,
                    'buyer_name' => $logistics->buyer->name,
                    'accepted_at' => now()->toDateTimeString()
                ])
            ]);
        }
        
        return response()->json([
            'success' => true,
            'message' => 'تم قبول العرض بنجاح',
            'data' => $logistics
        ]);
    }
    
    /**
     * رفض العرض اللوجستي من المشتري
     */
    public function rejectOffer(Request $request, $id)
    {
        $validated = $request->validate([
            'reason' => 'required|string|max:500'
        ]);
        
        $logistics = LogisticsRequest::with('buyer')->findOrFail($id);
        
        // التحقق من أن الطلب يخص المستخدم الحالي
        if ($logistics->buyer_id !== $request->user()->id) {
            return response()->json(['message' => 'غير مصرح لك بهذا الإجراء'], 403);
        }
        
        // التحقق من أن الطلب في حالة responded
        if ($logistics->status !== 'responded') {
            return response()->json(['message' => 'لا يمكن رفض هذا الطلب في حالته الحالية'], 400);
        }
        
        $logistics->update([
            'status' => 'rejected',
            'buyer_response' => $validated['reason'],
            'buyer_response_date' => now()
        ]);
        
        // إرسال إشعار للأدمن
        $admins = \App\Models\User::where('role', 'admin')->get();
        foreach ($admins as $admin) {
            $admin->notifications()->create([
                'type' => 'logistics_rejected',
                'title' => 'رفض عرض لوجستي',
                'body' => "قام {$logistics->buyer->name} برفض العرض اللوجستي #{$logistics->id}. السبب: {$validated['reason']}",
                'data' => json_encode([
                    'logistics_id' => $logistics->id,
                    'buyer_name' => $logistics->buyer->name,
                    'reason' => $validated['reason'],
                    'rejected_at' => now()->toDateTimeString()
                ])
            ]);
        }
        
        return response()->json([
            'success' => true,
            'message' => 'تم رفض العرض',
            'data' => $logistics
        ]);
    }
    
    /**
     * جلب الطلبات اللوجستية لطلب معين
     */
    public function getOrderLogistics($orderId)
    {
        $logistics = LogisticsRequest::where('order_id', $orderId)
            ->orderBy('created_at', 'desc')
            ->get();
        
        return response()->json($logistics);
    }
}
