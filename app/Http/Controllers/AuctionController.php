<?php

namespace App\Http\Controllers;

use App\Models\Auction;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Validator;
use Carbon\Carbon;

class AuctionController extends Controller
{
    /**
     * عرض قائمة المزادات
     */
    public function index(Request $request): JsonResponse
    {
        try {
            $query = Auction::with(['seller', 'winner']);

            // تصفية حسب نوع المنتج
            if ($request->has('product_type') && $request->product_type) {
                $query->where('product_type', $request->product_type);
            }

            // تصفية حسب الحالة
            if ($request->has('status') && $request->status) {
                $query->where('status', $request->status);
            }

            // تصفية حسب البائع (للمزارعين)
            if (Auth::user()->role === 'farmer') {
                $query->where('seller_id', Auth::id());
            }

            // البحث
            if ($request->has('search') && $request->search) {
                $search = $request->search;
                $query->where(function ($q) use ($search) {
                    $q->where('title', 'like', "%{$search}%")
                      ->orWhere('description', 'like', "%{$search}%")
                      ->orWhere('location', 'like', "%{$search}%");
                });
            }

            // ترتيب النتائج
            $sortBy = $request->get('sort_by', 'created_at');
            $sortOrder = $request->get('sort_order', 'desc');
            $query->orderBy($sortBy, $sortOrder);

            // تحديث حالة المزادات المنتهية
            $this->updateExpiredAuctions();

            $auctions = $query->paginate($request->get('per_page', 15));

            return response()->json([
                'success' => true,
                'data' => $auctions,
                'message' => 'تم جلب المزادات بنجاح'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء جلب المزادات: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * إنشاء مزاد جديد
     */
    public function create(Request $request): JsonResponse
    {
        try {
            $validator = Validator::make($request->all(), [
                'title' => 'required|string|max:255',
                'description' => 'required|string',
                'product_type' => 'required|in:fruits,vegetables,grains,livestock,dairy,other',
                'quantity' => 'required|numeric|min:0.01',
                'unit' => 'required|string|max:50',
                'starting_price' => 'required|numeric|min:0.01',
                'minimum_increment' => 'nullable|numeric|min:1',
                'start_date' => 'required|date|after:now',
                'end_date' => 'required|date|after:start_date',
                'location' => 'nullable|string|max:255',
                'images' => 'nullable|array',
                'images.*' => 'string'
            ]);

            if ($validator->fails()) {
                return response()->json([
                    'success' => false,
                    'message' => 'بيانات غير صحيحة',
                    'errors' => $validator->errors()
                ], 422);
            }

            $auction = Auction::create([
                'title' => $request->title,
                'description' => $request->description,
                'product_type' => $request->product_type,
                'quantity' => $request->quantity,
                'unit' => $request->unit,
                'starting_price' => $request->starting_price,
                'minimum_increment' => $request->minimum_increment ?? 10.00,
                'start_date' => $request->start_date,
                'end_date' => $request->end_date,
                'location' => $request->location,
                'images' => $request->images,
                'seller_id' => Auth::id(),
                'status' => 'pending'
            ]);

            $auction->load(['seller', 'winner']);

            return response()->json([
                'success' => true,
                'data' => $auction,
                'message' => 'تم إنشاء المزاد بنجاح'
            ], 201);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء إنشاء المزاد: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * عرض مزاد محدد
     */
    public function show(Auction $auction): JsonResponse
    {
        try {
            $auction->load(['seller', 'winner', 'bids.bidder']);

            return response()->json([
                'success' => true,
                'data' => $auction,
                'message' => 'تم جلب بيانات المزاد بنجاح'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء جلب بيانات المزاد: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * تحديث مزاد
     */
    public function update(Request $request, Auction $auction): JsonResponse
    {
        try {
            // التحقق من الصلاحيات
            if (Auth::user()->role !== 'admin' && $auction->seller_id !== Auth::id()) {
                return response()->json([
                    'success' => false,
                    'message' => 'ليس لديك صلاحية لتعديل هذا المزاد'
                ], 403);
            }

            // لا يمكن تعديل مزاد نشط أو منتهي
            if (in_array($auction->status, ['active', 'ended', 'completed'])) {
                return response()->json([
                    'success' => false,
                    'message' => 'لا يمكن تعديل مزاد ' . $auction->status_label
                ], 400);
            }

            $validator = Validator::make($request->all(), [
                'title' => 'sometimes|required|string|max:255',
                'description' => 'sometimes|required|string',
                'product_type' => 'sometimes|required|in:fruits,vegetables,grains,livestock,dairy,other',
                'quantity' => 'sometimes|required|numeric|min:0.01',
                'unit' => 'sometimes|required|string|max:50',
                'starting_price' => 'sometimes|required|numeric|min:0.01',
                'minimum_increment' => 'nullable|numeric|min:1',
                'start_date' => 'sometimes|required|date|after:now',
                'end_date' => 'sometimes|required|date|after:start_date',
                'location' => 'nullable|string|max:255',
                'images' => 'nullable|array',
                'images.*' => 'string',
                'status' => 'sometimes|in:pending,active,cancelled'
            ]);

            if ($validator->fails()) {
                return response()->json([
                    'success' => false,
                    'message' => 'بيانات غير صحيحة',
                    'errors' => $validator->errors()
                ], 422);
            }

            $auction->update($request->only([
                'title', 'description', 'product_type', 'quantity', 'unit',
                'starting_price', 'minimum_increment', 'start_date', 'end_date',
                'location', 'images', 'status'
            ]));

            $auction->load(['seller', 'winner']);

            return response()->json([
                'success' => true,
                'data' => $auction,
                'message' => 'تم تحديث المزاد بنجاح'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء تحديث المزاد: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * حذف مزاد
     */
    public function delete(Auction $auction): JsonResponse
    {
        try {
            // التحقق من الصلاحيات
            if (Auth::user()->role !== 'admin' && $auction->seller_id !== Auth::id()) {
                return response()->json([
                    'success' => false,
                    'message' => 'ليس لديك صلاحية لحذف هذا المزاد'
                ], 403);
            }

            // لا يمكن حذف مزاد نشط أو مكتمل
            if (in_array($auction->status, ['active', 'completed'])) {
                return response()->json([
                    'success' => false,
                    'message' => 'لا يمكن حذف مزاد ' . $auction->status_label
                ], 400);
            }

            $auction->delete();

            return response()->json([
                'success' => true,
                'message' => 'تم حذف المزاد بنجاح'
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء حذف المزاد: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * تحديث حالة المزادات المنتهية
     */
    private function updateExpiredAuctions(): void
    {
        Auction::where('status', 'active')
               ->where('end_date', '<', Carbon::now())
               ->update(['status' => 'ended']);
    }

    /**
     * تنشيط المزادات المجدولة
     */
    public function activateScheduledAuctions(): JsonResponse
    {
        try {
            $activatedCount = Auction::where('status', 'pending')
                                   ->where('start_date', '<=', Carbon::now())
                                   ->update(['status' => 'active']);

            return response()->json([
                'success' => true,
                'message' => "تم تنشيط {$activatedCount} مزاد",
                'activated_count' => $activatedCount
            ]);

        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء تنشيط المزادات: ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * الحصول على إحصائيات المزادات
     */
    public function statistics(): JsonResponse
    {
        try {
            $userId = Auth::id();
            $userRole = Auth::user()->role;

            $baseQuery = Auction::query();

            // تصفية للمزارعين
            if ($userRole === 'farmer') {
                $baseQuery->where('seller_id', $userId);
            }

            $stats = [
                'total' => (clone $baseQuery)->count(),
                'active' => (clone $baseQuery)->where('status', 'active')->count(),
                'pending' => (clone $baseQuery)->where('status', 'pending')->count(),
                'ended' => (clone $baseQuery)->where('status', 'ended')->count(),
                'completed' => (clone $baseQuery)->where('status', 'completed')->count(),
                'cancelled' => (clone $baseQuery)->where('status', 'cancelled')->count(),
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
