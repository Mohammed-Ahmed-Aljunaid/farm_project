<?php
// app/Http/Middleware/ConsultantMiddleware.php
namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class ConsultantMiddleware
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

        // التحقق من أن المستخدم لديه صلاحية الاستشاري أو المدير
        if (!in_array(Auth::user()->role, ['admin', 'consultant'])) {
            // إذا كان طلب API، إرجاع JSON response
            if ($request->expectsJson() || $request->is('api/*')) {
                return response()->json([
                    'message' => 'غير مصرح لك بالوصول إلى هذه الصفحة. يجب أن تكون استشارياً أو مديراً.',
                    'error' => 'Forbidden',
                    'required_roles' => ['admin', 'consultant'],
                    'user_role' => Auth::user()->role
                ], 403);
            }
            
            // إذا كان طلب ويب عادي، إعادة توجيه إلى لوحة التحكم مع رسالة خطأ
            return redirect()->route('dashboard')->with('error', 'غير مصرح لك بالوصول إلى هذه الصفحة. يجب أن تكون استشارياً أو مديراً.');
        }

        // متابعة الطلب إذا كان المستخدم استشارياً أو مديراً
        return $next($request);
    }
}
