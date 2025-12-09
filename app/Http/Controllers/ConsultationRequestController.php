<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Models\ConsultationRequest;
use Illuminate\Http\Request;
use Spatie\QueryBuilder\QueryBuilder;
use Spatie\QueryBuilder\AllowedFilter;

class ConsultationRequestController extends Controller
{
    public function index()
    {
        $requests = QueryBuilder::for(ConsultationRequest::class)
            ->allowedFilters([
                'type',
                'status',
                AllowedFilter::exact('farmer_id'),
                AllowedFilter::exact('consultant_id'),
            ])
            ->allowedSorts(['created_at'])
            ->with(['farmer', 'consultant'])
            ->paginate(10);

        return response()->json($requests);
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'type' => 'required|in:service,agricultural',
            'details' => 'required|array',
            'notes' => 'nullable|string',
            'consultant_id' => 'nullable|exists:users,id', // Optional request to specific consultant
        ]);

        $consultation = ConsultationRequest::create([
            'farmer_id' => $request->user()->id,
            'type' => $validated['type'],
            'status' => 'pending',
            'details' => $validated['details'],
            'notes' => $validated['notes'] ?? null,
            'consultant_id' => $validated['consultant_id'] ?? null,
        ]);

        return response()->json(['message' => 'Consultation requested successfully', 'data' => $consultation], 201);
    }

    public function show($id)
    {
        $request = ConsultationRequest::with(['farmer', 'consultant'])->findOrFail($id);
        return response()->json($request);
    }

    public function update(Request $request, $id)
    {
        $consultation = ConsultationRequest::findOrFail($id);
        
        $validated = $request->validate([
            'status' => 'sometimes|string',
            'report' => 'sometimes|string',
            'consultant_id' => 'sometimes|exists:users,id' // Assign consultant
        ]);
        
        $consultation->update($validated);
        
        return response()->json(['message' => 'Updated successfully', 'data' => $consultation]);
    }

    public function destroy($id)
    {
        ConsultationRequest::findOrFail($id)->delete();
        return response()->json(['message' => 'Deleted successfully']);
    }
}
