<?php
// app/Http/Controllers/UserController.php
namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;

class UserController extends Controller
{
    /**
     * عرض قائمة المستخدمين
     */
    public function index(Request $request)
    {
        $query = User::query();

        // فلترة حسب الدور
        if ($request->has('role')) {
            $query->where('role', $request->role);
        }

        // فلترة حسب الحالة
        if ($request->has('is_active')) {
          $query->where('is_active', $request->is_active);
        }

        // البحث
        if ($request->has('search')) {
            $search = $request->search;
            $query->where(function($q) use ($search) {
                $q->where('name', 'like', "%{$search}%")
                  ->orWhere('email', 'like', "%{$search}%")
                  ->orWhere('phone', 'like', "%{$search}%");
            });
        }

        $users = $query->latest()->paginate(10);
return response()->json($users, 201);
    
    }

    /**
     * عرض نموذج إنشاء مستخدم جديد
     */


    /**
     * إنشاء مستخدم جديد
     */
    public function create(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|unique:users',
            'password' => 'required|min:8|confirmed',
            'phone' => 'required|unique:users',
            'city' => 'required|string',
            'address' => 'required|string',
            'national_id' => 'nullable|unique:users',
            'role' => 'required|in:admin,consultant,farmer,user',
            'is_active' => 'sometimes|boolean'
        ]);

        $validated['password'] = Hash::make($validated['password']);

        if (!isset($validated['is_active'])) {
          $validated['is_active'] = true;
     }

        $user = User::create($validated);
return response()->json($user, 201);

    }

    /**
     * عرض مستخدم محدد
     */
    public function show(Request $request, $id)
    {
        $user = User::findOrFail($id);

        return response()->json($user);

    }

    /**
     * عرض نموذج تعديل مستخدم
     */
    public function edit($id)
    {
        $user = User::findOrFail($id);
        return view('users.edit', compact('user'));
    }

    /**
     * تحديث مستخدم
     */
    public function update(Request $request, $id)
    {
        $user = User::findOrFail($id);

        $validated = $request->validate([
            'name' => 'sometimes|string|max:255',
            'email' => ['sometimes', 'email', Rule::unique('users')->ignore($id)],
            'password' => 'sometimes|min:8|confirmed',
            'phone' => ['sometimes', Rule::unique('users')->ignore($id)],
            'city' => 'sometimes|string',
            'address' => 'sometimes|string',
            'national_id' => ['sometimes', Rule::unique('users')->ignore($id)],
            'role' => 'sometimes|in:admin,consultant,farmer,user',
            'is_active' => 'sometimes|boolean'
        ]);

        if (isset($validated['password'])) {
            $validated['password'] = Hash::make($validated['password']);
        }

        $user->update($validated);
     return   response()->json($user);

    }

    /**
     * حذف مستخدم
     */
    public function delete(Request $request, $id)
    {
        $user = User::findOrFail($id);
        $user->delete();
return response()->json(null, 204);

    }

    /**
     * تبديل حالة المستخدم
     */
    public function toggleStatus(Request $request, $id)
    {
        $user = User::findOrFail($id);
       $user->is_active = !$user->is_active;
        $user->save();

        $message = $user->is_active ? 'تم تفعيل المستخدم بنجاح' : 'تم تعطيل المستخدم بنجاح';



      return response()->json(['message' => $message, 'is_active' => $user->is_active]);

    }
}
