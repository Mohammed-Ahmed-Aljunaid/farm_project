<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User;
use App\Models\Product;

class TestDataSeeder extends Seeder
{
    public function run(): void
    {
        echo "=== إنشاء بيانات تجريبية ===\n\n";

        // 1. إنشاء مستخدم مسؤول
        echo "1. إنشاء مستخدم مسؤول...\n";
        $admin = User::firstOrCreate(
            ['email' => 'admin@test.com'],
            [
                'name' => 'المسؤول',
                'password' => bcrypt('password123'),
                'role' => 'admin',
                'phone' => '0771234567',
                'city' => 'صنعاء',
                'address' => 'شارع الزبيري',
                'is_active' => true
            ]
        );
        echo "   ✓ تم - ID: {$admin->id}\n\n";

        // 2. إنشاء مستخدم مزارع
        echo "2. إنشاء مستخدم مزارع...\n";
        $farmer = User::firstOrCreate(
            ['email' => 'farmer@test.com'],
            [
                'name' => 'مزارع تجريبي',
                'password' => bcrypt('password123'),
                'role' => 'farmer',
                'user_type' => 'individual',
                'phone' => '0779876543',
                'city' => 'ذمار',
                'address' => 'منطقة الحقل',
                'is_active' => true
            ]
        );
        echo "   ✓ تم - ID: {$farmer->id}\n\n";

        // 3. إنشاء مستخدم مشتري
        echo "3. إنشاء مستخدم مشتري...\n";
        $buyer = User::firstOrCreate(
            ['email' => 'buyer@test.com'],
            [
                'name' => 'مشتري تجريبي',
                'password' => bcrypt('password123'),
                'role' => 'buyer',
                'buyer_type' => 'domestic',
                'phone' => '0775555555',
                'city' => 'صنعاء',
                'address' => 'شارع حدة',
                'is_active' => true
            ]
        );
        echo "   ✓ تم - ID: {$buyer->id}\n\n";

        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n";
        echo "المسؤول:  admin@test.com   / password123\n";
        echo "المزارع:  farmer@test.com  / password123\n";
        echo "المشتري:  buyer@test.com   / password123\n";
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n";
    }
}
