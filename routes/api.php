<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\FarmerController;
use App\Http\Controllers\FarmController;
use App\Http\Controllers\HarvestController;
use App\Http\Controllers\EvalRequestController;
use App\Http\Controllers\ConsultantReportController;
use App\Http\Controllers\AuctionController;
use App\Http\Controllers\LogisticsController;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "api" middleware group. Make something great!
|
*/

// مسارات المصادقة (عامة - بدون مصادقة)
Route::post('/login', [AuthController::class, 'login']);
Route::post('/register', [AuthController::class, 'register']);
Route::post('/forgot-password', [AuthController::class, 'sendResetLink']);
Route::post('/reset-password', [AuthController::class, 'resetPassword']);

// مسارات محمية تحتاج إلى مصادقة
Route::middleware('auth:sanctum')->group(function () {
    // مسارات المستخدم
    Route::get('/user', [AuthController::class, 'user']);
    Route::post('/logout', [AuthController::class, 'logout']);

    // لوحة التحكم
    Route::get('/dashboard', [DashboardController::class, 'index']);

    // مسارات المستخدمين
    Route::get('/users', [UserController::class, 'index']);
    Route::post('/users', [UserController::class, 'create']);
    Route::get('/users/{id}', [UserController::class, 'show']);
    Route::put('/users/{id}', [UserController::class, 'update']);
    Route::delete('/users/{id}', [UserController::class, 'delete']);
    Route::post('/users/{id}/toggle-status', [UserController::class, 'toggleStatus']);

    // مسارات المزارعين
    Route::get('/farmers', [FarmerController::class, 'index']);
    Route::post('/farmers', [FarmerController::class, 'create']);
    Route::get('/farmers/{id}', [FarmerController::class, 'show']);
    Route::put('/farmers/{id}', [FarmerController::class, 'update']);
    Route::delete('/farmers/{id}', [FarmerController::class, 'delete']);
    Route::post('/farmers/{id}/toggle-status', [FarmerController::class, 'toggleStatus']);

    // مسارات المزارع
    Route::get('/farms', [FarmController::class, 'index']);
    Route::post('/farms', [FarmController::class, 'create']);
    Route::get('/farms/{id}', [FarmController::class, 'show']);
    Route::put('/farms/{id}', [FarmController::class, 'update']);
    Route::delete('/farms/{id}', [FarmController::class, 'delete']);
    Route::post('/farms/{id}/toggle-status', [FarmController::class, 'toggleStatus']);
    Route::get('/farmers/{id}/farms', [FarmController::class, 'farmerFarms']);

    // مسارات المحاصيل
    Route::get('/harvests', [HarvestController::class, 'index']);
    Route::post('/harvests', [HarvestController::class, 'create']);
    Route::get('/harvests/{id}', [HarvestController::class, 'show']);
    Route::put('/harvests/{id}', [HarvestController::class, 'update']);
    Route::delete('/harvests/{id}', [HarvestController::class, 'delete']);
    Route::get('/farms/{id}/harvests', [HarvestController::class, 'farmHarvests']);

    // مسارات طلبات التقييم
    Route::get('/eval-requests', [EvalRequestController::class, 'index']);
    Route::post('/eval-requests', [EvalRequestController::class, 'create']);
    Route::get('/eval-requests/{id}', [EvalRequestController::class, 'show']);
    Route::put('/eval-requests/{id}', [EvalRequestController::class, 'update']);
    Route::delete('/eval-requests/{id}', [EvalRequestController::class, 'delete']);
    Route::post('/eval-requests/{id}/update-status', [EvalRequestController::class, 'updateStatus']);
    Route::get('/farms/{id}/eval-requests', [EvalRequestController::class, 'farmEvalRequests']);

    // مسارات تقارير الاستشاريين
    Route::get('/consultant-reports', [ConsultantReportController::class, 'index']);
    Route::post('/consultant-reports', [ConsultantReportController::class, 'create']);
    Route::get('/consultant-reports/{id}', [ConsultantReportController::class, 'show']);
    Route::put('/consultant-reports/{id}', [ConsultantReportController::class, 'update']);
    Route::delete('/consultant-reports/{id}', [ConsultantReportController::class, 'delete']);

    // مسارات المزادات
    Route::get('/auctions', [AuctionController::class, 'index']);
    Route::post('/auctions', [AuctionController::class, 'create']);
    Route::get('/auctions/{auction}', [AuctionController::class, 'show']);
    Route::put('/auctions/{auction}', [AuctionController::class, 'update']);
    Route::delete('/auctions/{auction}', [AuctionController::class, 'delete']);
    Route::get('/auctions-statistics', [AuctionController::class, 'statistics']);
    Route::post('/auctions/activate-scheduled', [AuctionController::class, 'activateScheduledAuctions']);

    // مسارات الخدمات اللوجستية
    Route::get('/logistics', [LogisticsController::class, 'index']);
    Route::post('/logistics', [LogisticsController::class, 'create']);
    Route::get('/logistics/{logisticsService}', [LogisticsController::class, 'show']);
    Route::put('/logistics/{logisticsService}', [LogisticsController::class, 'update']);
    Route::delete('/logistics/{logisticsService}', [LogisticsController::class, 'delete']);
    Route::post('/logistics/{logisticsService}/approve', [LogisticsController::class, 'approve']);
    Route::post('/logistics/{logisticsService}/reject', [LogisticsController::class, 'reject']);
    Route::get('/logistics-statistics', [LogisticsController::class, 'statistics']);
});
