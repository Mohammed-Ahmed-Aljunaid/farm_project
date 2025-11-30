<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;
use Illuminate\Support\Facades\Auth;

class RedirectIfAuthenticated
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        if (Auth::check()) {
            // إذا كان طلب API
            if ($request->expectsJson() || $request->is('api/*')) {
                return response()->json([
                    'message' => 'أنت مسجل الدخول بالفعل.',
                    'error' => 'Already Authenticated'
                ], 403);
            }
            // إذا كان طلب ويب
            return redirect()->route('dashboard');
        }

        return $next($request);
    }

}
