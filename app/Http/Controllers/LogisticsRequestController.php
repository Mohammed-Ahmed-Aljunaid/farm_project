<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Models\LogisticsRequest;
use Illuminate\Http\Request;


class LogisticsRequestController extends Controller
{
    public function index(Request $request)
    {
        $query = LogisticsRequest::with(['buyer']);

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
        $validated = $request->validate([
            'type' => 'required|string',
            'details' => 'required|array',
            'requester_name' => 'required|string',
            'requester_phone' => 'required|string',
            'requester_type' => 'required|in:buyer,farmer',
            'needs_transport' => 'boolean',
            'needs_cooling' => 'boolean',
            'needs_packaging' => 'boolean',
            'pickup_location' => 'nullable|string',
            'delivery_location' => 'nullable|string',
            'estimated_weight' => 'nullable|numeric',
            'requested_date' => 'nullable|date',
        ]);

        $logistics = LogisticsRequest::create([
            'buyer_id' => $request->user()->id,
            'type' => $validated['type'],
            'status' => 'pending',
            'details' => $validated['details'],
            'requester_name' => $validated['requester_name'],
            'requester_phone' => $validated['requester_phone'],
            'requester_type' => $validated['requester_type'],
            'needs_transport' => $validated['needs_transport'] ?? false,
            'needs_cooling' => $validated['needs_cooling'] ?? false,
            'needs_packaging' => $validated['needs_packaging'] ?? false,
            'pickup_location' => $validated['pickup_location'] ?? null,
            'delivery_location' => $validated['delivery_location'] ?? null,
            'estimated_weight' => $validated['estimated_weight'] ?? null,
            'requested_date' => $validated['requested_date'] ?? null,
        ]);

        return response()->json(['message' => 'Logistics request sent successfully', 'data' => $logistics], 201);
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
            'status' => 'responded'
        ]);

        // إرسال إشعار للطالب
        if ($logistics->buyer) {
            $logistics->buyer->notifications()->create([
                'type' => 'logistics_responded',
                'title' => 'استجابة لطلبك اللوجستي',
                'message' => "تمت الاستجابة لطلبك اللوجستي #{$logistics->id}. التكلفة المقدرة: {$validated['estimated_cost']} ريال",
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
            'completed' => LogisticsRequest::where('status', 'completed')->count(),
            'by_type' => LogisticsRequest::selectRaw('type, COUNT(*) as count')
                ->groupBy('type')
                ->pluck('count', 'type')
        ];

        return response()->json($stats);
    }
}
