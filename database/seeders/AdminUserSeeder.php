<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User;
use Spatie\Permission\Models\Role;
use Illuminate\Support\Facades\Hash;

class AdminUserSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // إنشاء الأدوار إذا لم تكن موجودة
        $roles = ['admin', 'farmer', 'consultant', 'buyer'];
        
        foreach ($roles as $roleName) {
            Role::firstOrCreate(['name' => $roleName]);
        }

        // إنشاء مستخدم Admin
        $admin = User::firstOrCreate(
            ['email' => 'admin@test.com'],
            [
                'name' => 'المدير العام',
                'password' => Hash::make('admin123'),
                'phone' => '777000000',
                'city' => 'صنعاء',
                'address' => 'المكتب الرئيسي',
                'is_active' => true,
            ]
        );

        // تعيين دور Admin
        if (!$admin->hasRole('admin')) {
            $admin->assignRole('admin');
        }

        $this->command->info('✅ تم إنشاء مستخدم Admin بنجاح!');
        $this->command->info('Email: admin@test.com');
        $this->command->info('Password: admin123');
        $this->command->info('الأدوار المتاحة: admin, farmer, consultant, buyer');
    }
}
