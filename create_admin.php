<?php

use App\Models\User;
use Spatie\Permission\Models\Role;

// إنشاء الأدوار إذا لم تكن موجودة
$roles = ['admin', 'farmer', 'buyer', 'consultant'];
foreach ($roles as $roleName) {
    Role::firstOrCreate(['name' => $roleName, 'guard_name' => 'web']);
}

// حذف admin القديم إذا كان موجوداً
User::where('email', 'admin@farm.com')->delete();

// إنشاء مستخدم Admin جديد
$admin = User::create([
    'name' => 'محمد احمد عبدالجليل الجنيد',
    'email' => 'modi@gmail.com',
    'password' => bcrypt('09371234'),
    'phone' => '777777777',
    'city' => 'صنعاء',
    'address' => 'المكتب الرئيسي',
    'role' => 'admin',
    'is_active' => true,
]);

// إعطاء صلاحيات admin
$admin->assignRole('admin');

echo "✅ تم إنشاء Admin بنجاح!\n";
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n";
echo "📧 Email: admin@farm.com\n";
echo "🔑 Password: admin123\n";
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n";
