<?php
// app/Http/Controllers/AuthController.php
namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Password;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

class AuthController extends Controller
{
    /**
     * تسجيل الدخول - API
     */
    public function login(Request $request)
    {
        $credentials = $request->validate([
            'email' => 'required|email',
            'password' => 'required',
        ]);

        // محاولة المصادقة
        if (!Auth::attempt($credentials)) {
            throw ValidationException::withMessages([
                'email' => ['بيانات الاعتماد المقدمة غير متطابقة مع سجلاتنا.'],
            ]);
        }

        $user = Auth::user();

        // التحقق من أن المستخدم نشط
        if (!$user->is_active) {
            Auth::logout();
            return response()->json([
                'success' => false,
                'message' => 'حسابك غير نشط. يرجى التواصل مع الإدارة.',
            ], 403);
        }

        // إنشاء token جديد
        $token = $user->createToken('auth-token')->plainTextToken;

        return response()->json([
            'success' => true,
            'message' => 'تم تسجيل الدخول بنجاح',
            'data' => [
                'token' => $token,
                'user' => $user,
            ]
        ], 200);
    }

    /**
     * التسجيل - API
     */
    public function register(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|unique:users',
            'password' => 'required|min:8|confirmed',
            'phone' => 'required|unique:users',
            'city' => 'required|string',
            'address' => 'required|string',
            'national_id' => 'nullable|unique:users',
            'role' => 'required|in:admin,consultant,farmer,buyer',
            'user_type' => 'nullable|in:individual,institution',
            'buyer_type' => 'nullable|in:domestic,international',
            'institution_name' => 'nullable|string|max:255',
        ]);


        $validated['is_active'] = true; // تفعيل المستخدم الجديد مباشرة

        $user = User::create($validated);

        // إنشاء token للمستخدم الجديد
        $token = $user->createToken('auth-token')->plainTextToken;

        return response()->json([
            'success' => true,
            'message' => 'تم التسجيل بنجاح. يرجى انتظار موافقة المسؤول.',
            'data' => [
                'token' => $token,
                'user' => $user,
            ]
        ], 201);
    }

    /**
     * Get authenticated user
     */
    public function user(Request $request)
    {
        return response()->json([
            'success' => true, // إضافة: مطلوب للـ frontend
            'user' => $request->user(),
        ]);
    }

    /**
     * إرسال رابط إعادة تعيين كلمة المرور
     */
    public function sendResetLink(Request $request)
    {
        $request->validate([
            'email' => 'required|email|exists:users',
        ]);

        $status = Password::sendResetLink(
            $request->only('email')
        );

        if ($status === Password::RESET_LINK_SENT) {
            return response()->json([
                'success' => true,
                'message' => 'تم إرسال رابط إعادة التعيين إلى بريدك الإلكتروني',
            ], 200);
        }

        return response()->json([
            'success' => false,
            'message' => 'فشل في إرسال رابط إعادة التعيين',
        ], 400);
    }

    /**
     * إعادة تعيين كلمة المرور
     */
    public function resetPassword(Request $request)
    {
        $request->validate([
            'token' => 'required',
            'email' => 'required|email|exists:users',
            'password' => 'required|min:8|confirmed',
        ]);

        $status = Password::reset(
            $request->only('email', 'password', 'password_confirmation', 'token'),
            function (User $user, string $password) {
               $user->forceFill([
    'password' => Hash::make($password)
])->setRememberToken(Str::random(60));

                $user->save();
            }
        );

        if ($status === Password::PASSWORD_RESET) {
            return response()->json([
                'success' => true,
                'message' => 'تم إعادة تعيين كلمة المرور بنجاح',
            ], 200);
        }

        return response()->json([
            'success' => false,
            'message' => 'فشل في إعادة تعيين كلمة المرور',
        ], 400);
    }

    /**
     * تسجيل الخروج - API
     */
    public function logout(Request $request)
    {
        // حذف جميع tokens للمستخدم
        $request->user()->tokens()->delete();

        return response()->json([
            'success' => true,
            'message' => 'تم تسجيل الخروج بنجاح',
        ], 200);
    }
}
