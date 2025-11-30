<?php
// app/Http/Controllers/HarvestController.php
namespace App\Http\Controllers;

use App\Models\Harvest;
use App\Models\Farm;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Illuminate\Support\Facades\Auth;

class HarvestController extends Controller
{
    /**
     * عرض قائمة المحاصيل
     */
    public function index(Request $request)
    {
        $query = Harvest::with([
            'farm.farmer.user',
            'createdByUser'
        ]);

        // فلترة حسب المزرعة
        if ($request->has('farm_id')) {
            $query->where('farm_id', $request->farm_id);
        }

        // فلترة حسب نوع المحصول
        if ($request->has('type')) {
            $query->where('type', $request->type);
        }

        // البحث
        if ($request->has('search')) {
            $search = $request->search;
            $query->where(function($q) use ($search) {
                $q->where('type', 'like', "%{$search}%")
                  ->orWhereHas('farm', function($farmQuery) use ($search) {
                      $farmQuery->where('crop', 'like', "%{$search}%")
                                ->orWhere('location', 'like', "%{$search}%");
                  });
            });
        }

        $harvests = $query->latest()->paginate(10);

        return $request->wantsJson()
            ? response()->json($harvests)
            : view('harvests.index', compact('harvests'));
    }

    /**
     * عرض نموذج إنشاء حصاد جديد
     */
   
    /**
     * إنشاء حصاد جديد
     */
    public function create(Request $request)
    {
        try {
            $validated = $request->validate([
                'farm_id' => 'required|exists:farms,id',
                'product_name' => 'required|string|max:255',
                'type' => 'nullable|string|max:255',
                'quantity' => 'required|numeric|min:0.01',
                'unit' => 'sometimes|string|max:50',
                'harvest_date' => 'required|date|before_or_equal:today',
                'quality_grade' => 'nullable|string|max:50',
                'price_per_unit' => 'nullable|numeric|min:0',
                'status' => 'nullable|in:available,sold,reserved',
                'storage_location' => 'nullable|string|max:255',
                'notes' => 'nullable|string'
            ]);

            // تعيين القيم الافتراضية
            if (!isset($validated['unit'])) {
                $validated['unit'] = 'كيلو';
            }
            if (!isset($validated['status'])) {
                $validated['status'] = 'available';
            }

            // التحقق من أن المزرعة نشطة
            $farm = Farm::find($validated['farm_id']);
            if ($farm->status !== 'active') {
                return response()->json([
                    'success' => false,
                    'message' => 'لا يمكن تسجيل حصاد لمزرعة غير نشطة'
                ], 422);
            }

            // إضافة created_by تلقائيًا
            $validated['created_by'] = Auth::id();

            $harvest = Harvest::create($validated);
            
            // تحميل العلاقات
            $harvest->load('farm.farmer.user', 'createdByUser');

            return response()->json([
                'success' => true,
                'data' => $harvest,
                'message' => 'تم تسجيل الحصاد بنجاح'
            ], 201);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء تسجيل الحصاد: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * عرض حصاد محدد
     */
    public function show(Request $request, $id)
    {
        $harvest = Harvest::with([
            'farm.farmer.user',
            'createdByUser'
        ])->findOrFail($id);

        return $request->wantsJson()
            ? response()->json($harvest)
            : view('harvests.show', compact('harvest'));
    }

    /**
     * تحديث حصاد
     */
    public function update(Request $request, $id)
    {
        $harvest = Harvest::findOrFail($id);

        $validated = $request->validate([
            'farm_id' => 'sometimes|exists:farms,id',
            'type' => 'sometimes|string|max:255',
            'quantity' => 'sometimes|integer|min:1',
            'unit' => 'sometimes|string|max:10',
            'harvest_date' => 'sometimes|date|before_or_equal:today'
        ]);

        // التحقق من العلاقة إذا تم تغيير المزرعة
        if (isset($validated['farm_id']) && $validated['farm_id'] != $harvest->farm_id) {
            $farm = Farm::find($validated['farm_id']);
            if ($farm->status !== 'active') {
                $message = 'لا يمكن تحديث الحصاد بمزرعة غير نشطة';
                return $request->wantsJson()
                    ? response()->json(['message' => $message], 422)
                    : back()->withErrors(['farm_id' => $message])->withInput();
            }
        }

        $harvest->update($validated);

        return $request->wantsJson()
            ? response()->json($harvest)
            : redirect()->route('harvests.index')->with('success', 'تم تحديث الحصاد بنجاح');
    }

    /**
     * حذف حصاد
     */
    public function delete(Request $request, $id)
    {
        $harvest = Harvest::findOrFail($id);
        $harvest->delete();

        return $request->wantsJson()
            ? response()->json(null, 204)
            : redirect()->route('harvests.index')->with('success', 'تم حذف الحصاد بنجاح');
    }

    /**
     * عرض حصادات مزرعة معينة
     */
    public function farmHarvests($farmId)
    {
        $farm = Farm::findOrFail($farmId);
        $harvests = $farm->harvests()->with(['createdByUser'])->latest()->paginate(10);

        return request()->wantsJson()
            ? response()->json($harvests)
            : view('harvests.index', compact('harvests', 'farm'));
    }
}
