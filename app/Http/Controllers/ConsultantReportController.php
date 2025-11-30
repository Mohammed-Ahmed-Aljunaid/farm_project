<?php
// app/Http/Controllers/ConsultantReportController.php
namespace App\Http\Controllers;

use App\Models\ConsultantReport;
use App\Models\EvalRequest;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Illuminate\Support\Facades\Auth;

class ConsultantReportController extends Controller
{
    /**
     * عرض قائمة التقارير
     */
    public function index(Request $request)
    {
        $query = ConsultantReport::with([
            'evalRequest.farmer.user',
            'evalRequest.farm',
            'consultant'
        ]);

        // فلترة حسب الاستشاري
        if ($request->has('consultant_id')) {
            $query->where('consultant_id', $request->consultant_id);
        }

        // فلترة حسب القبول
        if ($request->has('is_accepted')) {
            $query->where('is_accepted', $request->is_accepted);
        }

        // البحث
        if ($request->has('search')) {
            $search = $request->search;
            $query->where(function($q) use ($search) {
                $q->where('report', 'like', "%{$search}%")
                  ->orWhere('notes', 'like', "%{$search}%")
                  ->orWhereHas('evalRequest', function($evalRequestQuery) use ($search) {
                      $evalRequestQuery->where('request_type', 'like', "%{$search}%");
                  })
                  ->orWhereHas('consultant', function($consultantQuery) use ($search) {
                      $consultantQuery->where('name', 'like', "%{$search}%");
                  });
            });
        }

        $reports = $query->latest()->paginate(10);

        return $request->wantsJson()
            ? response()->json($reports)
            : view('consultant_reports.index', compact('reports'));
    }

    /**
     * إنشاء تقرير جديد
     */
    public function create(Request $request)
    {
        try {
            $validated = $request->validate([
                'eval_request_id' => 'required|exists:eval_requests,id',
                'evaluation_date' => 'required|date|after_or_equal:today',
                'report' => 'required|string',
                'recommendations' => 'nullable|string',
                'is_accepted' => 'required|boolean',
                'quality_score' => 'nullable|numeric|min:0|max:10',
                'notes' => 'nullable|string'
            ]);

            // التحقق من أن الطلب ليس له تقرير بالفعل
            if (ConsultantReport::where('eval_request_id', $validated['eval_request_id'])->exists()) {
                return response()->json([
                    'success' => false,
                    'message' => 'هذا الطلب لديه تقرير بالفعل'
                ], 409);
            }

            // التحقق من أن المستخدم استشاري
            if (Auth::user()->role !== 'consultant') {
                return response()->json([
                    'success' => false,
                    'message' => 'فقط الاستشاريون يمكنهم إنشاء التقارير'
                ], 403);
            }

            // التحقق من أن المستخدم نشط
            if (!Auth::user()->is_active) {
                return response()->json([
                    'success' => false,
                    'message' => 'لا يمكن إنشاء تقرير بحساب استشاري غير نشط'
                ], 403);
            }

            // إضافة consultant_id تلقائيًا
            $validated['consultant_id'] = Auth::id();

            $report = ConsultantReport::create($validated);

            // تحديث حالة طلب التقييم إلى مكتمل
            $evalRequest = EvalRequest::find($validated['eval_request_id']);
            $evalRequest->status = 'completed';
            $evalRequest->save();
            
            // تحميل العلاقات
            $report->load('evalRequest.farmer.user', 'evalRequest.farm', 'consultant');

            return response()->json([
                'success' => true,
                'data' => $report,
                'message' => 'تم إنشاء التقرير بنجاح'
            ], 201);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء إنشاء التقرير: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * عرض تقرير محدد
     */
    public function show(Request $request, $id)
    {
        $report = ConsultantReport::with([
            'evalRequest.farmer.user',
            'evalRequest.farm',
            'consultant'
        ])->findOrFail($id);

        return $request->wantsJson()
            ? response()->json($report)
            : view('consultant_reports.show', compact('report'));
    }

    /**
     * تحديث تقرير
     */
    public function update(Request $request, $id)
    {
        $report = ConsultantReport::findOrFail($id);

        $validated = $request->validate([
            'evaluation_date' => 'sometimes|date|after_or_equal:today',
            'report' => 'sometimes|string',
            'is_accepted' => 'sometimes|boolean',
            'quality_score' => 'sometimes|nullable|numeric|min:0|max:5',
            'notes' => 'nullable|string'
        ]);

        $report->update($validated);

        return $request->wantsJson()
            ? response()->json($report)
            : redirect()->route('consultant-reports.index')->with('success', 'تم تحديث التقرير بنجاح');
    }

    /**
     * حذف تقرير
     */
    public function delete(Request $request, $id)
    {
        $report = ConsultantReport::findOrFail($id);

        // تحديث حالة طلب التقييم إلى معلق
        $evalRequest = $report->evalRequest;
        $evalRequest->status = 'pending';
        $evalRequest->save();

        $report->delete();

        return $request->wantsJson()
            ? response()->json(null, 204)
            : redirect()->route('consultant-reports.index')->with('success', 'تم حذف التقرير بنجاح');
    }
}
