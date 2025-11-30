<?php

namespace App\Http\Controllers;

use App\Models\LogisticsService;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Validator;

class LogisticsController extends Controller
{
    /**
     * عرض قائمة الخدمات اللوجستية
     */
    public function index(Request $request): JsonResponse
    {
        try {
            $query = LogisticsService::query();

            // تصفية حسب نوع الخدمة
            if ($request->has('service_type') && $request->service_type) {
                $query->where('service_type', $request->service_type);
            }

            // تصفية حسب الحالة
            if ($request->has('status') && $request->status) {
                $query->where('status', $request->status);
            }

            // تصفية بالمناطق المغطاة
            if ($request->has('location') && $request->location) {
                $location = $request->location;
                $query->where('coverage_areas', 'like', "%{$location}%");
            }

            // تصفية بالتبريد
            if ($request->has('temperature_controlled') && $request->temperature_controlled !== null) {
                $query->where('temperature_controlled', $request->boolean('temperature_controlled'));
            }

            // تصفية بالمتوفر 24/7
            if ($request->has('available_24_7') && $request->available_24_7 !== null) {
                $query->where('available_24_7', $request->boolean('available_24_7'));
            }

            // البحث
            if ($request->has('search') && $request->search) {
                $search = $request->search;
                $query->where(function ($q) use ($search) {
                    $q->where('name', 'like', "%{$search}%")
                      ->orWhere('description', 'like', "%{$search}%")
                      ->orWhere('provider_name', 'like', "%{$search}%")
                      ->orWhere('coverage_areas', 'like', "%{$search}%");
                });
            }

            // ترتيب النتائج
            $sortBy = $request->get('sort_by', 'rating');
            $sortOrder = $request->get('sort_order', 'desc');

            // التأكد من أن العمود موجود
            $allowedSortColumns = ['name', 'rating', 'base_price', 'created_at', 'provider_name'];
            if (!in_array($sortBy, $allowedSortColumns)) {
                $sortBy = 'rating';
            }

            $query->orderBy($sortBy, $sortOrder);

            $services = $query->paginate($request->get('per_page', 15));

            return response()->json([
                'success' => true,
                'data' => $services,
                'message' => 'تم جلب الخدمات اللوجستية بنجاح'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء جلب الخدمات اللوجستية: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * إنشاء خدمة لوجستية جديدة
     */
    public function create(Request $request): JsonResponse
    {
        try {
            $validator = Validator::make($request->all(), [
                'name' => 'required|string|max:255',
                'description' => 'required|string',
                'service_type' => 'required|in:transport,storage,packaging,delivery,cold_chain,other',
                'provider_name' => 'required|string|max:255',
                'provider_phone' => 'required|string|max:20',
                'provider_email' => 'nullable|email|max:255',
                'coverage_areas' => 'required|string',
                'base_price' => 'required|numeric|min:0',
                'pricing_type' => 'required|in:fixed,per_km,per_kg,per_hour,negotiable',
                'vehicle_types' => 'nullable|array',
                'vehicle_types.*' => 'string|max:100',
                'temperature_controlled' => 'boolean',
                'available_24_7' => 'boolean',
                'terms_conditions' => 'nullable|string',
                'working_hours' => 'nullable|array',
                'special_requirements' => 'nullable|string'
            ]);

            if ($validator->fails()) {
                return response()->json([
                    'success' => false,
                    'message' => 'بيانات غير صحيحة',
                    'errors' => $validator->errors()
                ], 422);
            }

            $service = LogisticsService::create([
                'name' => $request->name,
                'description' => $request->description,
                'service_type' => $request->service_type,
                'provider_name' => $request->provider_name,
                'provider_phone' => $request->provider_phone,
                'provider_email' => $request->provider_email,
                'coverage_areas' => $request->coverage_areas,
                'base_price' => $request->base_price,
                'pricing_type' => $request->pricing_type,
                'vehicle_types' => $request->vehicle_types,
                'temperature_controlled' => $request->boolean('temperature_controlled', false),
                'available_24_7' => $request->boolean('available_24_7', false),
                'terms_conditions' => $request->terms_conditions,
                'working_hours' => $request->working_hours,
                'special_requirements' => $request->special_requirements,
                'status' => Auth::user()->role === 'admin' ? 'active' : 'pending_approval'
            ]);

            return response()->json([
                'success' => true,
                'data' => $service,
                'message' => 'تم إنشاء الخدمة اللوجستية بنجاح'
            ], 201);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء إنشاء الخدمة اللوجستية: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * عرض خدمة لوجستية محددة
     */
    public function show(LogisticsService $logisticsService): JsonResponse
    {
        try {
            return response()->json([
                'success' => true,
                'data' => $logisticsService,
                'message' => 'تم جلب بيانات الخدمة اللوجستية بنجاح'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء جلب بيانات الخدمة اللوجستية: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * تحديث خدمة لوجستية
     */
    public function update(Request $request, LogisticsService $logisticsService): JsonResponse
    {
        try {
            $validator = Validator::make($request->all(), [
                'name' => 'sometimes|required|string|max:255',
                'description' => 'sometimes|required|string',
                'service_type' => 'sometimes|required|in:transport,storage,packaging,delivery,cold_chain,other',
                'provider_name' => 'sometimes|required|string|max:255',
                'provider_phone' => 'sometimes|required|string|max:20',
                'provider_email' => 'nullable|email|max:255',
                'coverage_areas' => 'sometimes|required|string',
                'base_price' => 'sometimes|required|numeric|min:0',
                'pricing_type' => 'sometimes|required|in:fixed,per_km,per_kg,per_hour,negotiable',
                'vehicle_types' => 'nullable|array',
                'vehicle_types.*' => 'string|max:100',
                'temperature_controlled' => 'boolean',
                'available_24_7' => 'boolean',
                'terms_conditions' => 'nullable|string',
                'status' => 'sometimes|in:active,inactive,pending_approval',
                'working_hours' => 'nullable|array',
                'special_requirements' => 'nullable|string'
            ]);

            if ($validator->fails()) {
                return response()->json([
                    'success' => false,
                    'message' => 'بيانات غير صحيحة',
                    'errors' => $validator->errors()
                ], 422);
            }

            // إعداد البيانات للتحديث
            $updateData = $request->only([
                'name', 'description', 'service_type', 'provider_name', 'provider_phone',
                'provider_email', 'coverage_areas', 'base_price', 'pricing_type',
                'vehicle_types', 'terms_conditions', 'working_hours', 'special_requirements'
            ]);

            // معالجة الحقول البوليانية
            if ($request->has('temperature_controlled')) {
                $updateData['temperature_controlled'] = $request->boolean('temperature_controlled');
            }

            if ($request->has('available_24_7')) {
                $updateData['available_24_7'] = $request->boolean('available_24_7');
            }

            // فقط المشرف يمكنه تغيير حالة الخدمة
            if ($request->has('status') && Auth::user()->role === 'admin') {
                $updateData['status'] = $request->status;
            }

            $logisticsService->update($updateData);

            return response()->json([
                'success' => true,
                'data' => $logisticsService->fresh(),
                'message' => 'تم تحديث الخدمة اللوجستية بنجاح'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء تحديث الخدمة اللوجستية: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * حذف خدمة لوجستية
     */
    public function delete(LogisticsService $logisticsService): JsonResponse
    {
        try {
            // فقط المشرف يمكنه حذف الخدمات
            if (Auth::user()->role !== 'admin') {
                return response()->json([
                    'success' => false,
                    'message' => 'ليس لديك صلاحية لحذف هذه الخدمة'
                ], 403);
            }

            $logisticsService->delete();

            return response()->json([
                'success' => true,
                'message' => 'تم حذف الخدمة اللوجستية بنجاح'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء حذف الخدمة اللوجستية: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * الموافقة على خدمة لوجستية (للمشرفين فقط)
     */
    public function approve(LogisticsService $logisticsService): JsonResponse
    {
        try {
            if (Auth::user()->role !== 'admin') {
                return response()->json([
                    'success' => false,
                    'message' => 'ليس لديك صلاحية للموافقة على الخدمات'
                ], 403);
            }

            $logisticsService->update(['status' => 'active']);

            return response()->json([
                'success' => true,
                'data' => $logisticsService->fresh(),
                'message' => 'تم الموافقة على الخدمة اللوجستية بنجاح'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء الموافقة على الخدمة: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * رفض خدمة لوجستية (للمشرفين فقط)
     */
    public function reject(LogisticsService $logisticsService): JsonResponse
    {
        try {
            if (Auth::user()->role !== 'admin') {
                return response()->json([
                    'success' => false,
                    'message' => 'ليس لديك صلاحية لرفض الخدمات'
                ], 403);
            }

            $logisticsService->update(['status' => 'inactive']);

            return response()->json([
                'success' => true,
                'data' => $logisticsService->fresh(),
                'message' => 'تم رفض الخدمة اللوجستية'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء رفض الخدمة: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * الحصول على إحصائيات الخدمات اللوجستية
     */
    public function statistics(): JsonResponse
    {
        try {
            $stats = [
                'total' => LogisticsService::count(),
                'active' => LogisticsService::where('status', 'active')->count(),
                'inactive' => LogisticsService::where('status', 'inactive')->count(),
                'pending_approval' => LogisticsService::where('status', 'pending_approval')->count(),
                'by_type' => LogisticsService::selectRaw('service_type, COUNT(*) as count')
                                         ->where('status', 'active')
                                         ->groupBy('service_type')
                                         ->get()
                                         ->pluck('count', 'service_type'),
                'average_rating' => LogisticsService::where('status', 'active')
                                                  ->where('total_ratings', '>', 0)
                                                  ->avg('rating'),
                'temperature_controlled' => LogisticsService::where('status', 'active')
                                                          ->where('temperature_controlled', true)
                                                          ->count(),
                'available_24_7' => LogisticsService::where('status', 'active')
                                                   ->where('available_24_7', true)
                                                   ->count(),
            ];

            return response()->json([
                'success' => true,
                'data' => $stats,
                'message' => 'تم جلب الإحصائيات بنجاح'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء جلب الإحصائيات: ' . $e->getMessage()
            ], 500);
        }
    }
}
