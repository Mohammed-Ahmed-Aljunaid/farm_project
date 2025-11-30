<?php
// app/Http/Middleware/UserMiddleware.php
namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class UserMiddleware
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
        if (!Auth::check()) {
            // إذا كان طلب API، إرجاع JSON response
            if ($request->expectsJson() || $request->is('api/*')) {
                return response()->json([
                    'message' => 'غير مصرح لك بالوصول. يرجى تسجيل الدخول أولاً.',
                    'error' => 'Unauthenticated'
                ], 401);
            }
            
            // إذا كان طلب ويب عادي، إعادة توجيه إلى صفحة تسجيل الدخول
            return redirect()->route('login');
        }

        // التحقق من أن المستخدم موجود (تحقق إضافي)
        if (!Auth::user()) {
            // إذا كان طلب API، إرجاع JSON response
            if ($request->expectsJson() || $request->is('api/*')) {
                return response()->json([
                    'message' => 'مشكلة في بيانات المستخدم. يرجى تسجيل الدخول مرة أخرى.',
                    'error' => 'User Not Found'
                ], 401);
            }
            
            // إذا كان طلب ويب عادي، إعادة توجيه إلى صفحة تسجيل الدخول
            return redirect()->route('login');
        }

        // متابعة الطلب إذا كان المستخدم مسجلاً وصالحاً
        return $next($request);
    }
}
