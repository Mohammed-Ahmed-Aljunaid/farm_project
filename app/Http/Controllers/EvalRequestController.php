<?php
// app/Http/Controllers/EvalRequestController.php
namespace App\Http\Controllers;

use App\Models\EvalRequest;
use App\Models\Farm;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Illuminate\Support\Facades\Auth;

class EvalRequestController extends Controller
{
    /**
     * عرض قائمة طلبات التقييم
     */
    public function index(Request $request)
    {
        $query = EvalRequest::with([
            'farmer.user',
            'farm',
            'createdByUser',
            'consultantReport.consultant'
        ]);

        // فلترة حسب المزارع
        if ($request->has('farmer_id')) {
            $query->where('farmer_id', $request->farmer_id);
        }

        // فلترة حسب المزرعة
        if ($request->has('farm_id')) {
            $query->where('farm_id', $request->farm_id);
        }

        // فلترة حسب الحالة
        if ($request->has('status')) {
            $query->where('status', $request->status);
        }

        // فلترة حسب نوع الطلب
        if ($request->has('request_type')) {
            $query->where('request_type', $request->request_type);
        }

        // البحث
        if ($request->has('search')) {
            $search = $request->search;
            $query->where(function($q) use ($search) {
                $q->where('request_type', 'like', "%{$search}%")
                  ->orWhere('notes', 'like', "%{$search}%")
                  ->orWhereHas('farmer.user', function($userQuery) use ($search) {
                      $userQuery->where('name', 'like', "%{$search}%");
                  })
                  ->orWhereHas('farm', function($farmQuery) use ($search) {
                      $farmQuery->where('crop', 'like', "%{$search}%")
                                ->orWhere('location', 'like', "%{$search}%");
                  });
            });
        }

        $requests = $query->latest()->paginate(10);

        return $request->wantsJson()
            ? response()->json($requests)
            : view('eval_requests.index', compact('requests'));
    }

    /**
     * إنشاء طلب تقييم جديد
     */
    public function create(Request $request)
    {
        try {
            $validated = $request->validate([
                'farmer_id' => 'required|exists:farmers,id',
                'farm_id' => 'required|exists:farms,id',
                'request_type' => 'required|string|max:255',
                'request_date' => 'required|date|after_or_equal:today',
                'description' => 'nullable|string',
                'notes' => 'nullable|string',
                'priority' => 'nullable|in:low,medium,high,urgent',
                'status' => 'nullable|in:pending,in_progress,completed,cancelled'
            ]);

            // تعيين القيم الافتراضية
            if (!isset($validated['status'])) {
                $validated['status'] = 'pending';
            }
            if (!isset($validated['priority'])) {
                $validated['priority'] = 'medium';
            }

            // التحقق من أن المزرعة تابعة للمزارع
            $farm = Farm::findOrFail($validated['farm_id']);
            if ($farm->farmer_id != $validated['farmer_id']) {
                return response()->json([
                    'success' => false,
                    'message' => 'المزرعة غير تابعة لهذا المزارع'
                ], 422);
            }

            // التحقق من أن المزرعة نشطة
            if ($farm->status !== 'active') {
                return response()->json([
                    'success' => false,
                    'message' => 'لا يمكن إنشاء طلب تقييم لمزرعة غير نشطة'
                ], 422);
            }

            // إضافة created_by تلقائيًا
            $validated['created_by'] = Auth::id();

            $evalRequest = EvalRequest::create($validated);
            
            // تحميل العلاقات
            $evalRequest->load('farmer.user', 'farm', 'createdByUser');

            return response()->json([
                'success' => true,
                'data' => $evalRequest,
                'message' => 'تم إنشاء طلب التقييم بنجاح'
            ], 201);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء إنشاء طلب التقييم: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * عرض طلب تقييم محدد
     */
    public function show(Request $request, $id)
    {
        $request = EvalRequest::with([
            'farmer.user',
            'farm',
            'createdByUser',
            'consultantReport.consultant'
        ])->findOrFail($id);

        return $request->wantsJson()
            ? response()->json($request)
            : view('eval_requests.show', compact('request'));
    }

    /**
     * تحديث طلب تقييم
     */
    public function update(Request $request, $id)
    {
        $evalRequest = EvalRequest::findOrFail($id);

        $validated = $request->validate([
            'farmer_id' => 'sometimes|exists:farmers,id',
            'farm_id' => 'sometimes|exists:farms,id',
            'request_type' => 'sometimes|string|max:255',
            'date' => 'sometimes|date|after_or_equal:today',
            'notes' => 'nullable|string',
            'status' => 'sometimes|in:pending,in_progress,completed'
        ]);

        // التحقق من العلاقة إذا تم تغيير المزرعة أو المزارع
        if ($request->has('farm_id') || $request->has('farmer_id')) {
            $farmId = $validated['farm_id'] ?? $evalRequest->farm_id;
            $farmerId = $validated['farmer_id'] ?? $evalRequest->farmer_id;

            $farm = Farm::findOrFail($farmId);
            if ($farm->farmer_id != $farmerId) {
                $message = 'المزرعة غير تابعة لهذا المزارع';
                return $request->wantsJson()
                    ? response()->json(['message' => $message], 422)
                    : back()->withErrors(['farm_id' => $message])->withInput();
            }

            // التحقق من أن المزرعة نشطة
            if ($farm->status !== 'active') {
                $message = 'لا يمكن تحديث طلب تقييم بمزرعة غير نشطة';
                return $request->wantsJson()
                    ? response()->json(['message' => $message], 422)
                    : back()->withErrors(['farm_id' => $message])->withInput();
            }

        }

        $evalRequest->update($validated);

        return $request->wantsJson()
            ? response()->json($evalRequest)
            : redirect()->route('eval-requests.index')->with('success', 'تم تحديث الطلب بنجاح');
    }

    /**
     * حذف طلب تقييم
     */
    public function delete(Request $request, $id)
    {
        $evalRequest = EvalRequest::findOrFail($id);
        $evalRequest->delete();

        return $request->wantsJson()
            ? response()->json(null, 204)
            : redirect()->route('eval-requests.index')->with('success', 'تم حذف الطلب بنجاح');
    }

    /**
     * تحديث حالة طلب التقييم
     */
    public function updateStatus(Request $request, $id)
    {
        $evalRequest = EvalRequest::findOrFail($id);

        $validated = $request->validate([
            'status' => 'required|in:pending,in_progress,completed'
        ]);

        $evalRequest->status = $validated['status'];
        $evalRequest->save();

        $statusLabels = [
            'pending' => 'معلق',
            'in_progress' => 'قيد المعالجة',
            'completed' => 'مكتمل'
        ];

        $message = 'تم تحديث حالة الطلب إلى: ' . $statusLabels[$validated['status']];

        return $request->wantsJson()
            ? response()->json(['message' => $message, 'status' => $evalRequest->status])
            : redirect()->route('eval-requests.index')->with('success', $message);
    }

    /**
     * عرض طلبات تقييم مزرعة معينة
     */
    public function farmEvalRequests($farmId)
    {
        $farm = Farm::findOrFail($farmId);
        $requests = $farm->evalRequests()->with([
            'farmer.user',
            'createdByUser',
            'consultantReport.consultant'
        ])->latest()->paginate(10);

        return request()->wantsJson()
            ? response()->json($requests)
            : view('eval_requests.index', compact('requests', 'farm'));
    }
}
