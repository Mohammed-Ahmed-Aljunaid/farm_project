<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;


class UserController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index(Request $request)
    {
        $query = User::query();

        // البحث بالاسم أو البريد
        if ($request->has('search') && $request->search) {
            $query->where(function($q) use ($request) {
                $q->where('name', 'like', '%' . $request->search . '%')
                  ->orWhere('email', 'like', '%' . $request->search . '%');
            });
        }

        // الفلترة حسب الدور
        if ($request->has('role') && $request->role) {
            $query->where('role', $request->role);
        }

        // الفلترة حسب نوع المستخدم
        if ($request->has('user_type') && $request->user_type) {
            $query->where('user_type', $request->user_type);
        }

        // الفلترة حسب الحالة
        if ($request->has('is_active') && $request->is_active !== '') {
            $query->where('is_active', $request->is_active);
        }

        $users = $query->paginate($request->get('per_page', 15));

        return response()->json($users);
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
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
            'is_active' => 'sometimes|boolean'
        ]);

        $validated['password'] = Hash::make($validated['password']);
        $validated['is_active'] = $validated['is_active'] ?? true;

        $user = User::create($validated);

        return response()->json($user, 201);
    }

    /**
     * Display the specified resource.
     */
    public function show($id)
    {
        $user = User::findOrFail($id);
        return response()->json($user);
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, $id)
    {
        $user = User::findOrFail($id);

        // حماية: التحقق من أن المستخدم المراد تعديله هو نفسه المستخدم المسجل حالياً
        $isCurrentUser = $request->user() && $request->user()->id == $id;

        $validated = $request->validate([
            'name' => 'sometimes|string|max:255',
            'email' => ['sometimes', 'email', Rule::unique('users')->ignore($id)],
            'password' => 'sometimes|nullable|min:8',
            'phone' => ['sometimes', Rule::unique('users')->ignore($id)],
            'city' => 'sometimes|string',
            'address' => 'sometimes|string',
            'national_id' => ['sometimes', 'nullable', Rule::unique('users')->ignore($id)],
            'role' => 'sometimes|in:admin,consultant,farmer,buyer',
            'is_active' => 'sometimes|boolean'
        ]);

        // Only update password if provided and not empty
        if (isset($validated['password']) && !empty($validated['password'])) {
            $validated['password'] = Hash::make($validated['password']);
        } else {
            unset($validated['password']);
        }

        // تحديث البيانات
        $user->update($validated);

        // إذا كان المستخدم المحدث هو نفسه المسجل حالياً وتم تغيير بيانات حساسة
        if ($isCurrentUser) {
            // إعادة تحميل بيانات المستخدم في الجلسة الحالية
            $request->user()->refresh();
            
            // إذا تم تغيير كلمة المرور، نحتاج لإعادة المصادقة
            if (isset($validated['password'])) {
                // حذف جميع tokens القديمة ما عدا الحالي
                $currentToken = $request->user()->currentAccessToken();
                $request->user()->tokens()->where('id', '!=', $currentToken->id)->delete();
            }
        }

        return response()->json([
            'message' => 'User updated successfully',
            'data' => $user->fresh()
        ]);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy($id)
    {
        $user = User::findOrFail($id);
        $user->delete();
        return response()->json(null, 204);
    }

    /**
     * Toggle User Status
     */
    public function toggleStatus($id)
    {
        $user = User::findOrFail($id);
        $user->is_active = !$user->is_active;
        $user->save();

        return response()->json([
            'message' => $user->is_active ? 'User Activated' : 'User Deactivated', 
            'is_active' => $user->is_active
        ]);
    }
}
