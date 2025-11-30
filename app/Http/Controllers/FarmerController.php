<?php
// app/Http/Controllers/FarmerController.php
namespace App\Http\Controllers;

use App\Models\Farmer;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;

class FarmerController extends Controller
{
    /**
     * عرض قائمة المزارعين
     */
public function index(Request $request)
{
    $query = Farmer::with(['user', 'createdByUser']);

    // البحث
    if ($request->has('search')) {
        $search = $request->search;
        $query->where(function($q) use ($search) {
            $q->whereHas('user', function($userQuery) use ($search) {
                $userQuery->where('name', 'like', "%{$search}%")
                          ->orWhere('email', 'like', "%{$search}%")
                          ->orWhere('phone', 'like', "%{$search}%");
            });
        });
    }

    // فلترة حسب المدينة
    if ($request->has('city')) {
        $query->whereHas('user', function($userQuery) use ($request) {
            $userQuery->where('city', $request->city);
        });
    }

    // فلترة حسب الحالة
    if ($request->has('is_active')) {
        $query->whereHas('user', function($userQuery) use ($request) {
            $userQuery->where('is_active', $request->is_active);
        });
    }

    $farmers = $query->latest()->paginate(10);

    return response()->json($farmers);
}
    /**
     * إنشاء مزارع جديد
     */
    public function create(Request $request)
    {
        // التحقق من البيانات المرسلة
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|unique:users',
            'phone' => 'required|string|unique:users',
            'city' => 'required|string',
            'address' => 'required|string',
            'national_id' => 'nullable|string|unique:users',
            'password' => 'required|string|min:8',
        ]);

        try {
            // إنشاء مستخدم جديد أولاً
            $user = User::create([
                'name' => $validated['name'],
                'email' => $validated['email'],
                'phone' => $validated['phone'],
                'city' => $validated['city'],
                'address' => $validated['address'],
                'national_id' => $validated['national_id'] ?? null,
                'password' => Hash::make($validated['password']),
                'role' => 'farmer',
                'is_active' => true,
            ]);

            // إنشاء المزارع
            $farmer = Farmer::create([
                'user_id' => $user->id,
                'created_by' => Auth::id(),
            ]);

            // تحميل علاقات المزارع
            $farmer->load('user', 'createdByUser');

            return response()->json([
                'success' => true,
                'data' => $farmer,
                'message' => 'تم إنشاء المزارع بنجاح'
            ], 201);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء إنشاء المزارع: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * عرض مزارع محدد
     */
    public function show($id)
    {
        $farmer = Farmer::with([
            'user',
            'farms.harvests',
            'farms.evalRequests.consultantReport.consultant'
        ])->findOrFail($id);

        return response()->json($farmer);
    }

    /**
     * تحديث مزارع
     */
    public function update(Request $request, $id)
    {
        $farmer = Farmer::findOrFail($id);
        $user = $farmer->user;

        $validated = $request->validate([
            'name' => 'sometimes|string|max:255',
            'email' => 'sometimes|email|unique:users,email,' . $user->id,
            'phone' => 'sometimes|string|unique:users,phone,' . $user->id,
            'city' => 'sometimes|string',
            'address' => 'sometimes|string',
            'national_id' => 'sometimes|string|unique:users,national_id,' . $user->id,
            'is_active' => 'sometimes|boolean',
        ]);

        // تحديث بيانات المستخدم
        $user->update($validated);

        // تحميل العلاقات
        $farmer->load('user', 'createdByUser');

        return response()->json([
            'success' => true,
            'data' => $farmer,
            'message' => 'تم تحديث بيانات المزارع بنجاح'
        ]);
    }

    /**
     * حذف مزارع
     */
    public function delete($id)
    {
        $farmer = Farmer::findOrFail($id);
        $user = $farmer->user;

        // حذف المزارع أولاً
        $farmer->delete();

        // حذف المستخدم المرتبط
        $user->delete();

        return response()->json([
            'success' => true,
            'message' => 'تم حذف المزارع بنجاح'
        ]);
    }

    /**
     * تبديل حالة المزارع
     */
    public function toggleStatus($id)
    {
        $farmer = Farmer::findOrFail($id);
        $user = $farmer->user;

        if ($user) {
            $user->is_active = !$user->is_active;
            $user->save();

            $message = $user->is_active ? 'تم تفعيل المزارع بنجاح' : 'تم تعطيل المزارع بنجاح';

            return response()->json([
                'success' => true,
                'data' => [
                    'is_active' => $user->is_active
                ],
                'message' => $message
            ]);
        }

        return response()->json([
            'success' => false,
            'message' => 'لم يتم العثور على المستخدم'
        ], 404);
    }
}
