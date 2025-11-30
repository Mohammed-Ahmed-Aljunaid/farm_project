<?php
// app/Http/Middleware/FarmerMiddleware.php
namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class FarmerMiddleware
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

        // التحقق من أن المستخدم لديه صلاحية المزارع أو المدير
        if (!in_array(Auth::user()->role, ['admin', 'farmer'])) {
            // إذا كان طلب API، إرجاع JSON response
            if ($request->expectsJson() || $request->is('api/*')) {
                return response()->json([
                    'message' => 'غير مصرح لك بالوصول إلى هذه الصفحة. يجب أن تكون مزارعاً أو مديراً.',
                    'error' => 'Forbidden',
                    'required_roles' => ['admin', 'farmer'],
                    'user_role' => Auth::user()->role
                ], 403);
            }
            
            // إذا كان طلب ويب عادي، إعادة توجيه إلى لوحة التحكم مع رسالة خطأ
            return redirect()->route('dashboard')->with('error', 'غير مصرح لك بالوصول إلى هذه الصفحة. يجب أن تكون مزارعاً أو مديراً.');
        }

        // متابعة الطلب إذا كان المستخدم مزارعاً أو مديراً
        return $next($request);
    }
}
