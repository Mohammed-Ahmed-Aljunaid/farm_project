<?php

namespace Database\Seeders;

use App\Models\User;
use App\Models\Product;
use Illuminate\Database\Seeder;
use Spatie\Permission\Models\Role;
use Illuminate\Support\Facades\Hash;

class DatabaseSeeder extends Seeder
{
    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        // 1. Create Roles
        $roles = ['admin', 'consultant', 'farmer', 'user'];
        foreach ($roles as $role) {
            Role::firstOrCreate(['name' => $role]);
        }

        // 2. Create Admin
        $admin = User::firstOrCreate(
            ['email' => 'admin@farmer.com'],
            [
                'name' => 'Admin User',
                'password' => Hash::make('password'),
                'phone' => '0500000000',
                'city' => 'Riyadh',
                'address' => 'Main HQ',
                'role' => 'admin',
                'is_active' => true
            ]
        );
        $admin->assignRole('admin');

        // 3. Create Farmers
        $farmers = [];
        for ($i = 1; $i <= 5; $i++) {
            $farmer = User::create([
                'name' => "Farmer {$i}",
                'email' => "farmer{$i}@test.com",
                'password' => Hash::make('password'),
                'phone' => "055555550{$i}",
                'city' => 'Jazan',
                'address' => "Farm Road {$i}",
                'role' => 'farmer',
                'is_active' => true
            ]);
            $farmer->assignRole('farmer');
            $farmers[] = $farmer;
        }

        // 4. Create Normal Users
        $user = User::create([
            'name' => "Normal User",
            'email' => "user@test.com",
            'password' => Hash::make('password'),
            'phone' => "0599999999",
            'city' => 'Jeddah',
            'address' => "Street 1",
            'role' => 'user',
            'is_active' => true
        ]);
        $user->assignRole('user');

        // 5. Create Products (Auctions & Store)
        $types = ['fruits', 'vegetables', 'dates'];
        
        foreach ($farmers as $farmer) {
            // Create 5 products for each farmer
            for ($j = 1; $j <= 5; $j++) {
                $isAuction = rand(0, 1);
                $type = $types[array_rand($types)];
                
                Product::create([
                    'seller_id' => $farmer->id,
                    'name' => "$type Batch #{$j}-{$farmer->id}",
                    'description' => "Fresh $type from {$farmer->name}",
                    'price' => rand(50, 500), // Base price
                    'quantity' => rand(100, 1000),
                    'unit' => 'kg',
                    'type' => $type,
                    'status' => 'approved',
                    'sales_method' => $isAuction ? 'auction' : 'fixed_price',
                    'min_bid' => $isAuction ? rand(50, 100) : null,
                    'auction_end' => $isAuction ? now()->addDays(rand(1, 7)) : null,
                    'auction_start' => $isAuction ? now() : null,
                    'location' => $farmer->city
                ]);
            }
        }
    }
}
