<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
*/

// مسارات المصادقة (عامة - بدون مصادقة)
Route::post('/login', [AuthController::class, 'login']);
Route::post('/register', [AuthController::class, 'register']);
Route::post('/forgot-password', [AuthController::class, 'sendResetLink']);
Route::post('/reset-password', [AuthController::class, 'resetPassword']);

// مسارات محمية تحتاج إلى مصادقة
Route::middleware('auth:sanctum')->group(function () {
    
    // User Profile & Logout (متاح لجميع المستخدمين المصادق عليهم)
    Route::get('/user', [AuthController::class, 'user']);
    Route::post('/logout', [AuthController::class, 'logout']);
    
    // --- Dashboard Stats (متاح للجميع) ---
    Route::get('dashboard/stats', [\App\Http\Controllers\DashboardController::class, 'stats']);
    
    // --- Notifications (متاح للجميع) ---
    Route::post('notifications/mark-all-read', [\App\Http\Controllers\NotificationController::class, 'markAllRead']);
    Route::apiResource('notifications', \App\Http\Controllers\NotificationController::class);
    
    // --- Auctions (متاح للجميع) ---
    Route::get('auctions/active', [\App\Http\Controllers\ProductController::class, 'activeAuctions']);
    Route::get('products', [\App\Http\Controllers\ProductController::class, 'index']);
    
    // مسارات خاصة بالمشترين فقط (Buyer Only)
    // ========================================
    Route::middleware(['role:buyer'])->group(function () {
        // المزايدات
        Route::post('bids', [\App\Http\Controllers\BidController::class, 'store']);
        Route::put('bids/{id}', [\App\Http\Controllers\BidController::class, 'update']);
        Route::delete('bids/{id}', [\App\Http\Controllers\BidController::class, 'destroy']);
        Route::get('bids/my-bids', [\App\Http\Controllers\BidController::class, 'myBids']);
        Route::get('bids/won-auctions', [\App\Http\Controllers\BidController::class, 'wonAuctions']);
        Route::get('bids/lost-auctions', [\App\Http\Controllers\BidController::class, 'lostAuctions']);
        
        // الطلبات (الشراء)
        Route::post('orders', [\App\Http\Controllers\OrderController::class, 'store']);
        Route::get('orders/my-purchases', [\App\Http\Controllers\OrderController::class, 'myPurchases']);
    });
    
    // مسارات خاصة بالمزارعين/البائعين فقط (Farmer Only)
    // ========================================
    Route::middleware(['role:farmer'])->group(function () {
        // المنتجات
        Route::post('products', [\App\Http\Controllers\ProductController::class, 'store']);
        Route::put('products/{id}', [\App\Http\Controllers\ProductController::class, 'update']);
        Route::delete('products/{id}', [\App\Http\Controllers\ProductController::class, 'destroy']);
        Route::get('products/my-products', [\App\Http\Controllers\ProductController::class, 'myProducts']);
        
        // الطلبات (المبيعات)
        Route::get('orders/my-sales', [\App\Http\Controllers\OrderController::class, 'mySales']);
        Route::post('orders/{id}/confirm', [\App\Http\Controllers\OrderController::class, 'confirm']);
        Route::post('orders/{id}/cancel', [\App\Http\Controllers\OrderController::class, 'cancel']);
        
        
        // الاستشارات (طلب استشارة)
        Route::post('consultation-requests', [\App\Http\Controllers\ConsultationRequestController::class, 'store']);
        Route::get('consultation-requests/my-consultations', [\App\Http\Controllers\ConsultationRequestController::class, 'myConsultations']);
    });
    
    // مسارات مشتركة بين المشتري والمزارع (Buyer & Farmer)
    // ========================================
    Route::middleware(['role:buyer|farmer'])->group(function () {
        // الخدمات اللوجستية (متاحة للمشتري والمزارع)
        Route::post('logistics-requests', [\App\Http\Controllers\LogisticsRequestController::class, 'store']);
        Route::get('logistics-requests/my-requests', [\App\Http\Controllers\LogisticsRequestController::class, 'myRequests']);
        Route::get('logistics-requests/{id}', [\App\Http\Controllers\LogisticsRequestController::class, 'show']);
        Route::put('logistics-requests/{id}', [\App\Http\Controllers\LogisticsRequestController::class, 'update']);
        Route::delete('logistics-requests/{id}', [\App\Http\Controllers\LogisticsRequestController::class, 'destroy']);
        
        // قبول/رفض العرض اللوجستي
        Route::post('logistics-requests/{id}/accept', [\App\Http\Controllers\LogisticsRequestController::class, 'acceptOffer']);
        Route::post('logistics-requests/{id}/reject', [\App\Http\Controllers\LogisticsRequestController::class, 'rejectOffer']);
        
        // جلب الطلبات اللوجستية لطلب معين
        Route::get('orders/{orderId}/logistics', [\App\Http\Controllers\LogisticsRequestController::class, 'getOrderLogistics']);
    });
    
    // مسارات خاصة بالاستشاريين فقط (Consultant Only)
    // ========================================
    Route::middleware(['role:consultant'])->group(function () {
        // الاستشارات المكلف بها
        Route::get('consultation-requests/assigned-to-me', [\App\Http\Controllers\ConsultationRequestController::class, 'assignedToMe']);
        Route::post('consultation-requests/{id}/submit-report', [\App\Http\Controllers\ConsultationRequestController::class, 'submitReport']);
    });
    
    // ========================================
    // مسارات عامة (للعرض فقط - متاح للجميع)
    // ========================================
    // المنتجات (عرض فقط)
    Route::get('products', [\App\Http\Controllers\ProductController::class, 'index']);
    Route::get('products/{id}', [\App\Http\Controllers\ProductController::class, 'show']);
    Route::get('products/statistics', [\App\Http\Controllers\ProductController::class, 'statistics']);
    Route::get('products/approved', [\App\Http\Controllers\ProductController::class, 'approvedProducts']);
    Route::get('products/active-auctions', [\App\Http\Controllers\ProductController::class, 'activeAuctions']);
    
    // المزادات (عرض فقط)
    Route::get('auctions', [\App\Http\Controllers\AuctionController::class, 'index']);
    Route::get('auctions/statistics', [\App\Http\Controllers\AuctionController::class, 'statistics']);
    Route::get('auctions/{id}', [\App\Http\Controllers\AuctionController::class, 'show']);
    
    // المزايدات (عرض فقط)
    Route::get('bids', [\App\Http\Controllers\BidController::class, 'index']);
    Route::get('bids/{id}', [\App\Http\Controllers\BidController::class, 'show']);
    
    // الطلبات (عرض فقط)
    Route::get('orders', [\App\Http\Controllers\OrderController::class, 'index']);
    Route::get('orders/{id}', [\App\Http\Controllers\OrderController::class, 'show']);
    
    // الاستشارات (عرض فقط)
    Route::get('consultation-requests', [\App\Http\Controllers\ConsultationRequestController::class, 'index']);
    Route::get('consultation-requests/{id}', [\App\Http\Controllers\ConsultationRequestController::class, 'show']);
    
    // ========================================
    // مسارات خاصة بالمسؤول فقط (Admin Only)
    // ========================================
    Route::middleware(['role:admin'])->group(function () {
        // إدارة المستخدمين
        Route::post('users/{id}/toggle-status', [\App\Http\Controllers\UserController::class, 'toggleStatus']);
        Route::apiResource('users', \App\Http\Controllers\UserController::class)
            ->middleware(['prevent.user.deletion']);
        
        // الموافقة/الرفض على المنتجات
        Route::post('products/{id}/approve', [\App\Http\Controllers\ProductController::class, 'approve']);
        Route::post('products/{id}/reject', [\App\Http\Controllers\ProductController::class, 'reject']);
        
        // المزادات (إدارة كاملة - المسؤول فقط)
        Route::post('auctions', [\App\Http\Controllers\AuctionController::class, 'store']);
        Route::put('auctions/{id}', [\App\Http\Controllers\AuctionController::class, 'update']);
        Route::delete('auctions/{id}', [\App\Http\Controllers\AuctionController::class, 'destroy']);
        Route::post('auctions/{id}/cancel', [\App\Http\Controllers\AuctionController::class, 'cancel']);
        Route::post('auctions/{id}/complete', [\App\Http\Controllers\AuctionController::class, 'complete']);
        
        // تعيين استشاري لطلب استشارة
        Route::put('consultation-requests/{id}', [\App\Http\Controllers\ConsultationRequestController::class, 'update']);
        Route::delete('consultation-requests/{id}', [\App\Http\Controllers\ConsultationRequestController::class, 'destroy']);
        
        // الموافقة/الرفض على الاستشارات
        Route::post('consultations/{id}/approve', [\App\Http\Controllers\ConsultationRequestController::class, 'approve']);
        Route::post('consultations/{id}/reject', [\App\Http\Controllers\ConsultationRequestController::class, 'reject']);
        
        // الخدمات اللوجستية (للمسؤول)
        Route::get('logistics-requests', [\App\Http\Controllers\LogisticsRequestController::class, 'index']);
        Route::get('logistics-requests/statistics', [\App\Http\Controllers\LogisticsRequestController::class, 'statistics']);
        Route::post('logistics-requests/{id}/respond', [\App\Http\Controllers\LogisticsRequestController::class, 'respond']);
    });
});
