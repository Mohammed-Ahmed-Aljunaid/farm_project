<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Models\ConsultationRequest;
use Illuminate\Http\Request;


class ConsultationRequestController extends Controller
{
    public function index(Request $request)
    {
        $query = ConsultationRequest::with(['farmer', 'consultant']);

        // Filter by type
        if ($request->has('type') && $request->type != '') {
            $query->where('type', $request->type);
        }

        // Filter by status
        if ($request->has('status') && $request->status != '') {
            $query->where('status', $request->status);
        }

        // Filter by farmer_id
        if ($request->has('farmer_id')) {
            $query->where('farmer_id', $request->farmer_id);
        }

        // Filter by consultant_id
        if ($request->has('consultant_id')) {
            $query->where('consultant_id', $request->consultant_id);
        }

        $requests = $query->orderBy('created_at', 'desc')->paginate(10);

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
