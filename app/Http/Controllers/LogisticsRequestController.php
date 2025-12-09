<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Models\LogisticsRequest;
use Illuminate\Http\Request;
use Spatie\QueryBuilder\QueryBuilder;
use Spatie\QueryBuilder\AllowedFilter;

class LogisticsRequestController extends Controller
{
    public function index()
    {
        $requests = QueryBuilder::for(LogisticsRequest::class)
            ->allowedFilters([
                'type',
                'status',
                AllowedFilter::exact('buyer_id'),
            ])
            ->allowedSorts(['created_at'])
            ->with(['buyer'])
            ->paginate(10);

        return response()->json($requests);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'type' => 'required|string',
            'details' => 'required|array',
        ]);

        $logistics = LogisticsRequest::create([
            'buyer_id' => $request->user()->id,
            'type' => $validated['type'],
            'status' => 'pending',
            'details' => $validated['details'],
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
    
    public function destroy($id)
    {
        LogisticsRequest::findOrFail($id)->delete();
        return response()->json(['message' => 'Deleted successfully']);
    }

    public function statistics()
    {
        $stats = [
            'total' => LogisticsRequest::count(),
            'pending' => LogisticsRequest::where('status', 'pending')->count(),
            'approved' => LogisticsRequest::where('status', 'approved')->count(),
            'rejected' => LogisticsRequest::where('status', 'rejected')->count(),
            'by_type' => LogisticsRequest::selectRaw('type, COUNT(*) as count')
                ->groupBy('type')
                ->pluck('count', 'type')
        ];

        return response()->json($stats);
    }
}
