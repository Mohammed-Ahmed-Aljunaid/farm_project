<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use App\Models\User;
use Symfony\Component\HttpFoundation\Response;

class PreventUserDeletionWithData
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        // فقط للطلبات DELETE على مسار المستخدمين
        if ($request->isMethod('DELETE') && $request->route('id')) {
            $userId = $request->route('id');
            $user = User::find($userId);

            if ($user) {
                // التحقق من وجود بيانات مرتبطة
                $hasProducts = $user->products()->exists();
                $hasOrders = $user->orders()->exists();
                $hasBids = $user->bids()->exists();
                $hasConsultations = $user->consultationRequests()->exists();
                $hasLogistics = $user->logisticsRequests()->exists();

                if ($hasProducts || $hasOrders || $hasBids || $hasConsultations || $hasLogistics) {
                    return response()->json([
                        'success' => false,
                        'message' => 'لا يمكن حذف هذا المستخدم لأنه يحتوي على بيانات مرتبطة',
                        'details' => [
                            'products_count' => $user->products()->count(),
                            'orders_count' => $user->orders()->count(),
                            'bids_count' => $user->bids()->count(),
                            'consultations_count' => $user->consultationRequests()->count(),
                            'logistics_count' => $user->logisticsRequests()->count(),
                        ],
                        'suggestion' => 'يمكنك تعطيل الحساب بدلاً من حذفه'
                    ], 422);
                }
            }
        }

        return $next($request);
    }
}
