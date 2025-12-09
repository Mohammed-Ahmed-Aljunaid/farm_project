<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\Product;
use App\Models\Order;
use App\Models\Bid;
use App\Models\ConsultationRequest;
use App\Models\LogisticsRequest;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Carbon\Carbon;

class DashboardController extends Controller
{
    /**
     * Get dashboard statistics
     */
    public function stats(Request $request)
    {
        try {
            // إحصائيات المستخدمين
            $totalUsers = User::count();
            $activeUsers = User::where('is_active', true)->count();
            $farmers = User::role('farmer')->count();
            $consultants = User::role('consultant')->count();
            
            // إحصائيات المنتجات
            $totalProducts = Product::count();
            $pendingProducts = Product::where('status', 'pending')->count();
            $approvedProducts = Product::where('status', 'approved')->count();
            $rejectedProducts = Product::where('status', 'rejected')->count();
            
            // إحصائيات المزادات
            $activeAuctions = Product::where('sales_method', 'auction')
                ->where('status', 'approved')
                ->where('auction_end_date', '>', now())
                ->count();
            
            // إحصائيات الطلبات
            $totalOrders = Order::count();
            $pendingOrders = Order::where('status', 'pending')->count();
            $completedOrders = Order::where('status', 'completed')->count();
            
            // إحصائيات النقل
            $pendingLogistics = LogisticsRequest::where('status', 'pending')->count();
            
            // إحصائيات الاستشارات
            $totalConsultations = ConsultationRequest::count();
            $pendingConsultations = ConsultationRequest::where('status', 'pending')->count();
            
            // توزيع المستخدمين حسب الدور
            $usersByRole = User::select('roles.name as role', DB::raw('count(*) as count'))
                ->join('model_has_roles', 'users.id', '=', 'model_has_roles.model_id')
                ->join('roles', 'model_has_roles.role_id', '=', 'roles.id')
                ->groupBy('roles.name')
                ->pluck('count', 'role')
                ->toArray();
            
            // المنتجات حسب الحالة
            $productsByStatus = [
                'معلق' => $pendingProducts,
                'مقبول' => $approvedProducts,
                'مرفوض' => $rejectedProducts
            ];
            
            // المستخدمون الجدد في آخر 7 أيام
            $newUsersLast7Days = [];
            for ($i = 6; $i >= 0; $i--) {
                $date = Carbon::now()->subDays($i)->startOfDay();
                $count = User::whereDate('created_at', $date)->count();
                $newUsersLast7Days[] = $count;
            }
            
            // حساب نسبة النمو
            $usersLastMonth = User::where('created_at', '>=', Carbon::now()->subMonth())->count();
            $usersGrowth = $totalUsers > 0 ? round(($usersLastMonth / $totalUsers) * 100, 1) : 0;
            
            return response()->json([
                'total_users' => $totalUsers,
                'active_users' => $activeUsers,
                'farmers' => $farmers,
                'consultants' => $consultants,
                'products' => $totalProducts,
                'pending_products' => $pendingProducts,
                'approved_products' => $approvedProducts,
                'active_auctions' => $activeAuctions,
                'orders' => $totalOrders,
                'pending_orders' => $pendingOrders,
                'completed_orders' => $completedOrders,
                'pending_logistics' => $pendingLogistics,
                'total_consultations' => $totalConsultations,
                'pending_consultations' => $pendingConsultations,
                'users_growth' => $usersGrowth,
                'users_by_role' => $usersByRole,
                'products_by_status' => $productsByStatus,
                'new_users_last_7_days' => $newUsersLast7Days
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'error' => 'Failed to fetch dashboard stats',
                'message' => $e->getMessage()
            ], 500);
        }
    }
}
