<?php
// app/Http/Middleware/IsActiveMiddleware.php
namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class IsActiveMiddleware
{
    /**
     * Handle an incoming request.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \Closure  $next
     * @return mixed
     */
    public function handle(Request $request, Closure $next)
    {
        // التحقق من وجود مستخدم مسجل الدخول
        if (Auth::check()) {
            // التحقق من أن المستخدم نشط
            if (!Auth::user()->is_active) {
                // تسجيل خروج المستخدم غير النشط
                Auth::logout();

                // إذا كان طلب API، إرجاع JSON response
                if ($request->expectsJson() || $request->is('api/*')) {
                    return response()->json([
                        'message' => 'حسابك غير نشط. يرجى التواصل مع الإدارة.',
                        'error' => 'Account Inactive'
                    ], 403);
                }

                // إذا كان طلب ويب عادي، إعادة توجيه إلى صفحة تسجيل الدخول مع رسالة خطأ
                return redirect()->route('login')->with('error', 'حسابك غير نشط. يرجى التواصل مع الإدارة.');
            }
        }

        // متابعة الطلب إذا كان المستخدم نشطاً
        return $next($request);
    }
}
