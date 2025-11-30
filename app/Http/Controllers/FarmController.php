<?php
// app/Http/Controllers/FarmController.php
namespace App\Http\Controllers;

use App\Models\Farm;
use App\Models\Farmer;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Illuminate\Support\Facades\Auth;

class FarmController extends Controller
{
    /**
     * عرض قائمة المزارع
     */
    public function index(Request $request)
    {
        $query = Farm::with(['farmer.user', 'createdByUser']);

        // فلترة حسب المزارع
        if ($request->has('farmer_id')) {
            $query->where('farmer_id', $request->farmer_id);
        }

        // فلترة حسب الحالة
        if ($request->has('status')) {
            $query->where('status', $request->status);
        }

        // البحث
        if ($request->has('search')) {
            $search = $request->search;
            $query->where(function($q) use ($search) {
                $q->where('crop', 'like', "%{$search}%")
                  ->orWhere('location', 'like', "%{$search}%")
                  ->orWhereHas('farmer.user', function($userQuery) use ($search) {
                      $userQuery->where('name', 'like', "%{$search}%");
                  });
            });
        }

        $farms = $query->latest()->get();

        return response()->json($farms);
    }

    /**
     * إنشاء مزرعة جديدة
     */
    public function create(Request $request)
    {
        try {
            $validated = $request->validate([
                'farmer_id' => 'required|exists:farmers,id',
                'name' => 'nullable|string|max:255',
                'crop' => 'required|string|max:255',
                'location' => 'required|string|max:255',
                'area' => 'required|numeric|min:0.01|max:999999.99',
                'soil_type' => 'nullable|string|max:100',
                'water_source' => 'nullable|string|max:100',
                'crops_grown' => 'nullable|string',
                'status' => 'sometimes|in:active,inactive'
            ]);

            // تعيين القيم الافتراضية
            if (!isset($validated['status'])) {
                $validated['status'] = 'active';
            }

            // إضافة created_by تلقائيًا
            $validated['created_by'] = Auth::id();

            $farm = Farm::create($validated);

            // تحميل العلاقات
            $farm->load('farmer.user', 'createdByUser');

            return response()->json([
                'success' => true,
                'data' => $farm,
                'message' => 'تم إنشاء المزرعة بنجاح'
            ], 201);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء إنشاء المزرعة: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * عرض مزرعة محددة
     */
    public function show(Request $request, $id)
    {
        $farm = Farm::with([
            'farmer.user',
            'createdByUser',
            'harvests',
            'evalRequests.consultantReport.consultant'
        ])->findOrFail($id);

        return response()->json($farm);
    }

    /**
     * تحديث مزرعة
     */
    public function update(Request $request, $id)
    {
        $farm = Farm::findOrFail($id);

        $validated = $request->validate([
            'farmer_id' => 'sometimes|exists:farmers,id',
            'name' => 'sometimes|string|max:255',
            'crop' => 'sometimes|string|max:255',
            'location' => 'sometimes|string|max:255',
            'area' => 'sometimes|numeric|min:0.01|max:999999.99',
            'soil_type' => 'sometimes|string|max:100',
            'water_source' => 'sometimes|string|max:100',
            'crops_grown' => 'sometimes|string',
            'status' => 'sometimes|in:active,inactive'
        ]);

        $farm->update($validated);

        // تحميل العلاقات
        $farm->load('farmer.user', 'createdByUser');

        return response()->json($farm);
    }

    /**
     * حذف مزرعة
     */
    public function delete(Request $request, $id)
    {
        $farm = Farm::findOrFail($id);
        $farm->delete();

        return response()->json(null, 204);
    }

    /**
     * تبديل حالة المزرعة
     */
    public function toggleStatus(Request $request, $id)
    {
        $farm = Farm::findOrFail($id);
        $farm->status = $farm->status === 'active' ? 'inactive' : 'active';
        $farm->save();

        return response()->json([
            'status' => $farm->status,
            'status_label' => $farm->status_label
        ]);
    }

    /**
     * عرض مزارع مزارع معين
     */
    public function farmerFarms($farmerId)
    {
        $farmer = Farmer::findOrFail($farmerId);
        $farms = $farmer->farms()->with(['createdByUser'])->latest()->get();

        return response()->json($farms);
    }
}
