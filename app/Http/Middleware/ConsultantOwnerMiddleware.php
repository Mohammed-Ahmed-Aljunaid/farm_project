<?php
// app/Http/Middleware/ConsultantOwnerMiddleware.php
namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\ConsultantReport;

class ConsultantOwnerMiddleware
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

        $user = Auth::user();
        
        // المدير يمكنه الوصول إلى كل شيء
        if ($user->role === 'admin') {
            return $next($request);
        }

        // الاستشاري يمكنه الوصول إلى تقاريره فقط
        if ($user->role === 'consultant') {
            // الحصول على معرف التقرير من الطلب
            $reportId = $request->route('id') ?? $request->route('consultantReport');
            
            if ($reportId) {
                $report = ConsultantReport::find($reportId);
                
                if (!$report) {
                    // إذا كان طلب API، إرجاع JSON response
                    if ($request->expectsJson() || $request->is('api/*')) {
                        return response()->json([
                            'message' => 'التقرير غير موجود.',
                            'error' => 'Report Not Found'
                        ], 404);
                    }
                    
                    // إذا كان طلب ويب عادي، إعادة توجيه إلى لوحة التحكم مع رسالة خطأ
                    return redirect()->route('dashboard')->with('error', 'التقرير غير موجود.');
                }
                
                // التحقق من أن الاستشاري هو مالك التقرير
                if ($report->consultant_id !== $user->id) {
                    // إذا كان طلب API، إرجاع JSON response
                    if ($request->expectsJson() || $request->is('api/*')) {
                        return response()->json([
                            'message' => 'غير مصرح لك بالوصول إلى هذا التقرير. يجب أن تكون مالكاً له.',
                            'error' => 'Forbidden - Not Owner'
                        ], 403);
                    }
                    
                    // إذا كان طلب ويب عادي، إعادة توجيه إلى لوحة التحكم مع رسالة خطأ
                    return redirect()->route('dashboard')->with('error', 'غير مصرح لك بالوصول إلى هذا التقرير. يجب أن تكون مالكاً له.');
                }
            }
            
            // متابعة الطلب إذا كان الاستشاري مالكاً للتقرير أو كان ينشئ تقريراً جديداً
            return $next($request);
        }

        // المستخدمون الآخرون غير مصرح لهم بالوصول
        // إذا كان طلب API، إرجاع JSON response
        if ($request->expectsJson() || $request->is('api/*')) {
            return response()->json([
                'message' => 'غير مصرح لك بالوصول إلى هذه الصفحة. يجب أن تكون استشارياً أو مديراً.',
                'error' => 'Forbidden',
                'required_roles' => ['admin', 'consultant'],
                'user_role' => $user->role
            ], 403);
        }
        
        // إذا كان طلب ويب عادي، إعادة توجيه إلى لوحة التحكم مع رسالة خطأ
        return redirect()->route('dashboard')->with('error', 'غير مصرح لك بالوصول إلى هذه الصفحة. يجب أن تكون استشارياً أو مديراً.');
    }
}
