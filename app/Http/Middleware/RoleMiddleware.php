<?php
// app/Http/Middleware/RoleMiddleware.php
namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class RoleMiddleware
{
    /**
     * Handle an incoming request.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \Closure  $next
     * @param  string  $role
     * @return mixed
     */
    public function handle(Request $request, Closure $next, $role)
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

        // تحويل الصلاحيات المطلوبة إلى مصفوفة
        $roles = explode('|', $role);

        // التحقق من أن المستخدم لديه إحدى الصلاحيات المطلوبة
        if (!in_array(Auth::user()->role, $roles)) {
            // إذا كان طلب API، إرجاع JSON response
            if ($request->expectsJson() || $request->is('api/*')) {
                return response()->json([
                    'message' => 'غير مصرح لك بالوصول إلى هذه الصفحة. الصلاحيات المطلوبة: ' . implode(' أو ', $roles),
                    'error' => 'Forbidden',
                    'required_roles' => $roles,
                    'user_role' => Auth::user()->role
                ], 403);
            }
            
            // إذا كان طلب ويب عادي، إعادة توجيه إلى لوحة التحكم مع رسالة خطأ
            return redirect()->route('dashboard')->with('error', 'غير مصرح لك بالوصول إلى هذه الصفحة. الصلاحيات المطلوبة: ' . implode(' أو ', $roles));
        }

        // متابعة الطلب إذا كان المستخدم لديه الصلاحية المطلوبة
        return $next($request);
    }
}
