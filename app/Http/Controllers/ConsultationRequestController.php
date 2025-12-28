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
            'details' => 'required', // يقبل string أو array
            'notes' => 'nullable|string',
            'consultant_id' => 'nullable|exists:users,id', // Optional request to specific consultant
        ]);

        // تحويل details إلى array إذا كان string
        $details = $validated['details'];
        if (is_string($details)) {
            $details = ['description' => $details];
        }

        $consultation = ConsultationRequest::create([
            'farmer_id' => $request->user()->id,
            'type' => $validated['type'],
            'status' => 'pending',
            'details' => $details,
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
        $consultation = ConsultationRequest::with(['farmer', 'consultant'])->findOrFail($id);
        
        $validated = $request->validate([
            'status' => 'sometimes|string',
            'report' => 'sometimes|string',
            'consultant_id' => 'sometimes|exists:users,id' // Assign consultant
        ]);
        
        // التحقق من تعيين استشاري جديد
        $isNewAssignment = isset($validated['consultant_id']) && 
                          $consultation->consultant_id !== $validated['consultant_id'];
        
        $consultation->update($validated);
        
        // إرسال إشعار للاستشاري عند التعيين
        if ($isNewAssignment && $validated['consultant_id']) {
            \App\Models\Notification::create([
                'user_id' => $validated['consultant_id'],
                'type' => 'consultation_assigned',
                'title' => 'طلب استشارة جديد',
                'body' => "تم تكليفك بطلب استشارة من المزارع {$consultation->farmer->name}",
                'data' => json_encode([
                    'consultation_id' => $consultation->id,
                    'farmer_id' => $consultation->farmer_id,
                    'type' => $consultation->type,
                ])
            ]);
        }
        
        return response()->json(['message' => 'Updated successfully', 'data' => $consultation->fresh(['farmer', 'consultant'])]);
    }

    public function destroy($id)
    {
        ConsultationRequest::findOrFail($id)->delete();
        return response()->json(['message' => 'Deleted successfully']);
    }

    /**
     * Get consultations for the current farmer
     */
    public function myConsultations(Request $request)
    {
        $consultations = ConsultationRequest::where('farmer_id', $request->user()->id)
            ->with(['consultant'])
            ->orderBy('created_at', 'desc')
            ->paginate(10);

        return response()->json($consultations);
    }

    /**
     * Get consultations assigned to the current consultant
     */
    public function assignedToMe(Request $request)
    {
        $consultations = ConsultationRequest::where('consultant_id', $request->user()->id)
            ->with(['farmer'])
            ->orderBy('created_at', 'desc')
            ->paginate(10);

        return response()->json($consultations);
    }

    /**
     * Submit report by consultant
     */
    public function submitReport(Request $request, $id)
    {
        $validated = $request->validate([
            'report' => 'required|string',
            'status' => 'sometimes|in:completed,rejected',
            
            // حقول اختيارية للاستشارة الخدمية
            'soil_type' => 'nullable|string',
            'suitable_crops' => 'nullable|string',
            'requirements' => 'nullable|string',
            
            // حقول اختيارية للاستشارة الزراعية
            'crop_quality' => 'nullable|string',
            
            // حقول مشتركة
            'notes' => 'nullable|string',
            'consultation_date' => 'nullable|date',
        ]);

        $consultation = ConsultationRequest::with(['farmer'])->findOrFail($id);

        // التحقق من أن الاستشاري هو المكلف بهذه الاستشارة
        if ($consultation->consultant_id !== $request->user()->id) {
            return response()->json(['message' => 'Unauthorized'], 403);
        }

        // تحديث البيانات الأساسية
        $updateData = [
            'report' => $validated['report'],
            'status' => $validated['status'] ?? 'completed',
        ];
        
        // إضافة الحقول الاختيارية إذا كانت موجودة
        if (isset($validated['soil_type'])) {
            $updateData['soil_type'] = $validated['soil_type'];
        }
        if (isset($validated['suitable_crops'])) {
            $updateData['suitable_crops'] = $validated['suitable_crops'];
        }
        if (isset($validated['requirements'])) {
            $updateData['requirements'] = $validated['requirements'];
        }
        if (isset($validated['crop_quality'])) {
            $updateData['crop_quality'] = $validated['crop_quality'];
        }
        if (isset($validated['notes'])) {
            $updateData['notes'] = $validated['notes'];
        }
        if (isset($validated['consultation_date'])) {
            $updateData['consultation_date'] = $validated['consultation_date'];
        }
        
        $consultation->update($updateData);

        // إرسال إشعار للمزارع
        if ($consultation->farmer) {
            \App\Models\Notification::create([
                'user_id' => $consultation->farmer_id,
                'type' => 'consultation_report_submitted',
                'title' => 'تم إرسال تقرير الاستشارة',
                'body' => "تم إرسال تقرير الاستشارة من قبل الاستشاري",
                'data' => json_encode([
                    'consultation_id' => $consultation->id,
                    'consultant_id' => $request->user()->id,
                ])
            ]);
        }

        return response()->json([
            'message' => 'Report submitted successfully',
            'data' => $consultation->fresh(['farmer', 'consultant'])
        ]);
    }

    /**
     * Approve consultation request
     */
    public function approve(Request $request, $id)
    {
        $validated = $request->validate([
            'consultant_id' => 'required|exists:users,id'
        ]);
        
        $consultation = ConsultationRequest::findOrFail($id);
        
        // التحقق من أن المستشار لديه دور consultant
        $consultant = \App\Models\User::findOrFail($validated['consultant_id']);
        if (!$consultant->hasRole('consultant')) {
            return response()->json([
                'message' => 'المستخدم المحدد ليس مستشاراً'
            ], 422);
        }
        
        $consultation->update([
            'status' => 'approved',
            'consultant_id' => $validated['consultant_id']
        ]);
        
        // إرسال إشعار للمزارع
        if ($consultation->farmer) {
            \App\Models\Notification::create([
                'user_id' => $consultation->farmer_id,
                'type' => 'consultation_approved',
                'title' => 'تمت الموافقة على طلب الاستشارة',
                'body' => "تمت الموافقة على طلب الاستشارة وتم تعيين المستشار: " . $consultant->name,
                'data' => json_encode([
                    'consultation_id' => $consultation->id,
                    'consultant_id' => $consultant->id
                ])
            ]);
        }
        
        // إرسال إشعار للمستشار
        \App\Models\Notification::create([
            'user_id' => $consultant->id,
            'type' => 'consultation_assigned',
            'title' => 'تم تعيينك لاستشارة جديدة',
            'body' => "تم تعيينك لاستشارة من المزارع: " . $consultation->farmer->name,
            'data' => json_encode([
                'consultation_id' => $consultation->id,
                'farmer_id' => $consultation->farmer_id
            ])
        ]);
        
        return response()->json([
            'message' => 'Consultation approved and consultant assigned successfully',
            'data' => $consultation->fresh(['farmer', 'consultant'])
        ]);
    }

    /**
     * Reject consultation request
     */
    public function reject(Request $request, $id)
    {
        $validated = $request->validate([
            'rejection_reason' => 'nullable|string|max:500'
        ]);
        
        $consultation = ConsultationRequest::findOrFail($id);
        
        $consultation->update([
            'status' => 'rejected',
            'notes' => $validated['rejection_reason'] ?? 'تم رفض الطلب'
        ]);
        
        // إرسال إشعار للمزارع
        if ($consultation->farmer) {
            \App\Models\Notification::create([
                'user_id' => $consultation->farmer_id,
                'type' => 'consultation_rejected',
                'title' => 'تم رفض طلب الاستشارة',
                'body' => "تم رفض طلب الاستشارة: " . ($validated['rejection_reason'] ?? 'غير محدد'),
                'data' => json_encode([
                    'consultation_id' => $consultation->id,
                    'reason' => $validated['rejection_reason'] ?? null
                ])
            ]);
        }
        
        return response()->json([
            'message' => 'Consultation rejected successfully',
            'data' => $consultation->fresh(['farmer', 'consultant'])
        ]);
    }
}
