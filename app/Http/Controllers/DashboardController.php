<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\Farmer;
use App\Models\Farm;
use App\Models\Harvest;
use App\Models\EvalRequest;
use App\Models\ConsultantReport;
use App\Models\Auction;
use App\Models\LogisticsService;
use Illuminate\Http\Request;

class DashboardController extends Controller
{
    /**
     * عرض لوحة التحكم - API
     */
    public function index()
    {
        try {
            // إحصائيات عامة
            $usersCount = User::count();
            $activeUsersCount = User::where('is_active', true)->count();
            $farmersCount = Farmer::count();
            $farmsCount = Farm::count();
            $activeFarmsCount = Farm::where('status', 'active')->count();
            $harvestsCount = Harvest::count();
            
            // إحصائيات المزادات
            $auctionsCount = Auction::count();
            $activeAuctionsCount = Auction::where('status', 'active')->count();
            
            // إحصائيات الخدمات اللوجستية
            $logisticsCount = LogisticsService::count();
            $activeLogisticsCount = LogisticsService::where('status', 'active')->count();

            // إحصائيات طلبات التقييم حسب الحالة
            $evalRequestsByStatus = EvalRequest::selectRaw('status, COUNT(*) as count')
                ->groupBy('status')
                ->pluck('count', 'status')
                ->toArray();

            // إحصائيات تقارير الاستشاريين
            $consultantReportsCount = ConsultantReport::count();
            $acceptedReportsCount = ConsultantReport::where('is_accepted', true)->count();

            // أحدث طلبات التقييم
            $latestEvalRequests = EvalRequest::with(['farm'])
                ->latest()
                ->take(5)
                ->get();
                
            // أحدث المحاصيل
            $latestHarvests = Harvest::with(['farm'])
                ->latest()
                ->take(5)
                ->get();

            return response()->json([
                'success' => true,
                'data' => [
                    'stats' => [
                        'users' => [
                            'total' => $usersCount,
                            'active' => $activeUsersCount,
                        ],
                        'farmers' => $farmersCount,
                        'farms' => [
                            'total' => $farmsCount,
                            'active' => $activeFarmsCount,
                        ],
                        'harvests' => $harvestsCount,
                        'auctions' => [
                            'total' => $auctionsCount,
                            'active' => $activeAuctionsCount,
                        ],
                        'logistics' => [
                            'total' => $logisticsCount,
                            'active' => $activeLogisticsCount,
                        ],
                        'reports' => [
                            'total' => $consultantReportsCount,
                            'accepted' => $acceptedReportsCount,
                        ],
                    ],
                    'evalRequestsByStatus' => $evalRequestsByStatus,
                    'latestEvalRequests' => $latestEvalRequests,
                    'latestHarvests' => $latestHarvests,
                ],
                'message' => 'تم جلب بيانات لوحة التحكم بنجاح'
            ], 200);
            
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'حدث خطأ أثناء جلب بيانات لوحة التحكم: ' . $e->getMessage()
            ], 500);
        }
    }
}
