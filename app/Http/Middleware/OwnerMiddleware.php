<?php
// app/Http/Middleware/OwnerMiddleware.php
namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\Farm;
use App\Models\Harvest;
use App\Models\EvalRequest;

class OwnerMiddleware
{
    /**
     * Handle an incoming request.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \Closure  $next
     * @param  string  $model
     * @return mixed
     */
    public function handle(Request $request, Closure $next, $model)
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

        // الحصول على معرف المورد من الطلب
        $resourceId = $request->route('id') ?? $request->route('farm') ?? $request->route('harvest') ?? $request->route('evalRequest');
        
        if (!$resourceId) {
            // إذا كان طلب API، إرجاع JSON response
            if ($request->expectsJson() || $request->is('api/*')) {
                return response()->json([
                    'message' => 'معرف المورد غير صحيح.',
                    'error' => 'Invalid Resource ID'
                ], 400);
            }
            
            // إذا كان طلب ويب عادي، إعادة توجيه إلى لوحة التحكم مع رسالة خطأ
            return redirect()->route('dashboard')->with('error', 'معرف المورد غير صحيح.');
        }

        // التحقق من الملكية حسب نوع المورد
        $isOwner = false;
        
        switch (strtolower($model)) {
            case 'farm':
                $farm = Farm::find($resourceId);
                if ($farm && $farm->farmer_id === $user->id) {
                    $isOwner = true;
                }
                break;
                
            case 'harvest':
                $harvest = Harvest::find($resourceId);
                if ($harvest && $harvest->farm && $harvest->farm->farmer_id === $user->id) {
                    $isOwner = true;
                }
                break;
                
            case 'evalrequest':
                $evalRequest = EvalRequest::find($resourceId);
                if ($evalRequest && $evalRequest->farmer_id === $user->id) {
                    $isOwner = true;
                }
                break;
                
            default:
                // إذا كان طلب API، إرجاع JSON response
                if ($request->expectsJson() || $request->is('api/*')) {
                    return response()->json([
                        'message' => 'نوع المورد غير صحيح.',
                        'error' => 'Invalid Model Type'
                    ], 400);
                }
                
                // إذا كان طلب ويب عادي، إعادة توجيه إلى لوحة التحكم مع رسالة خطأ
                return redirect()->route('dashboard')->with('error', 'نوع المورد غير صحيح.');
        }

        // التحقق من الملكية
        if (!$isOwner) {
            // إذا كان طلب API، إرجاع JSON response
            if ($request->expectsJson() || $request->is('api/*')) {
                return response()->json([
                    'message' => 'غير مصرح لك بالوصول إلى هذا المورد. يجب أن تكون مالكاً له.',
                    'error' => 'Forbidden - Not Owner'
                ], 403);
            }
            
            // إذا كان طلب ويب عادي، إعادة توجيه إلى لوحة التحكم مع رسالة خطأ
            return redirect()->route('dashboard')->with('error', 'غير مصرح لك بالوصول إلى هذا المورد. يجب أن تكون مالكاً له.');
        }

        // متابعة الطلب إذا كان المستخدم مالكاً للمورد
        return $next($request);
    }
}
