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
    // --- Products API ---
    Route::get('products/statistics', [\App\Http\Controllers\ProductController::class, 'statistics']);
    Route::get('products/my-products', [\App\Http\Controllers\ProductController::class, 'myProducts']);
    Route::get('products/approved', [\App\Http\Controllers\ProductController::class, 'approvedProducts']);
    Route::get('products/active-auctions', [\App\Http\Controllers\ProductController::class, 'activeAuctions']);
    Route::post('products/{id}/approve', [\App\Http\Controllers\ProductController::class, 'approve']);
    Route::post('products/{id}/reject', [\App\Http\Controllers\ProductController::class, 'reject']);
    Route::apiResource('products', \App\Http\Controllers\ProductController::class);

    // --- Orders API ---
    Route::get('orders/my-purchases', [\App\Http\Controllers\OrderController::class, 'myPurchases']);
    Route::get('orders/my-sales', [\App\Http\Controllers\OrderController::class, 'mySales']);
    Route::post('orders/{id}/confirm', [\App\Http\Controllers\OrderController::class, 'confirm']);
    Route::post('orders/{id}/cancel', [\App\Http\Controllers\OrderController::class, 'cancel']);
    Route::apiResource('orders', \App\Http\Controllers\OrderController::class);

    // --- Auctions & Bids API ---
    Route::apiResource('auctions', \App\Http\Controllers\AuctionController::class);
    
    // Bids - Custom endpoints (MUST be before apiResource)
    Route::get('bids/my-bids', [\App\Http\Controllers\BidController::class, 'myBids']);
    Route::get('bids/won-auctions', [\App\Http\Controllers\BidController::class, 'wonAuctions']);
    Route::get('bids/lost-auctions', [\App\Http\Controllers\BidController::class, 'lostAuctions']);
    Route::apiResource('bids', \App\Http\Controllers\BidController::class);

    // --- Consultations API ---
    Route::get('consultation-requests/my-consultations', [\App\Http\Controllers\ConsultationRequestController::class, 'myConsultations']);
    Route::get('consultation-requests/assigned-to-me', [\App\Http\Controllers\ConsultationRequestController::class, 'assignedToMe']);
    Route::post('consultation-requests/{id}/submit-report', [\App\Http\Controllers\ConsultationRequestController::class, 'submitReport']);
    Route::post('consultations/{id}/approve', [\App\Http\Controllers\ConsultationRequestController::class, 'approve']);
    Route::post('consultations/{id}/reject', [\App\Http\Controllers\ConsultationRequestController::class, 'reject']);
    Route::apiResource('consultation-requests', \App\Http\Controllers\ConsultationRequestController::class);

    // --- Logistics API ---
    Route::get('logistics-requests/statistics', [\App\Http\Controllers\LogisticsRequestController::class, 'statistics']);
    Route::apiResource('logistics-requests', \App\Http\Controllers\LogisticsRequestController::class);

    // --- Notifications API ---
    Route::post('notifications/mark-all-read', [\App\Http\Controllers\NotificationController::class, 'markAllRead']);
    Route::apiResource('notifications', \App\Http\Controllers\NotificationController::class);
    
    // --- Dashboard Stats ---
    Route::get('dashboard/stats', [\App\Http\Controllers\DashboardController::class, 'stats']);
    
    // --- Admin Only Actions ---
    Route::middleware(['role:admin'])->group(function () {
        Route::post('users/{id}/toggle-status', [\App\Http\Controllers\UserController::class, 'toggleStatus']);
        Route::apiResource('users', \App\Http\Controllers\UserController::class);
    });
    
    // User Profile
    Route::get('/user', [AuthController::class, 'user']);
    Route::post('/logout', [AuthController::class, 'logout']);
});
