<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;
use App\Models\User;
use App\Models\Farmer;
use App\Models\Farm;
use App\Models\Harvest;
use App\Models\EvalRequest;
use App\Models\ConsultantReport;
use App\Models\Auction;
use App\Models\LogisticsService;

class TestUsersSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // 1. إنشاء حساب المدير
        $admin = User::create([
            'name' => 'مدير النظام',
            'email' => 'admin@thamor.com',
            'password' => Hash::make('admin123'),
            'role' => 'admin',
            'is_active' => true,
            'phone' => '967771234567',
            'city' => 'صنعاء',
            'address' => 'شارع الزبيري - صنعاء',
            'national_id' => '1234567890',
            'email_verified_at' => now(),
        ]);

        // 2. إنشاء حساب مزارع تجريبي
        $farmerUser = User::create([
            'name' => 'أحمد محمد الحضرمي',
            'email' => 'farmer@thamor.com',
            'password' => Hash::make('farmer123'),
            'role' => 'farmer',
            'is_active' => true,
            'phone' => '967773456789',
            'city' => 'الحديدة',
            'address' => 'الزهرة - منطقة تهامة - الحديدة',
            'national_id' => '1234567891',
            'email_verified_at' => now(),
        ]);

        $farmer = Farmer::create([
            'user_id' => $farmerUser->id,
            'created_by' => $admin->id,
            'name' => 'أحمد محمد الحضرمي',
            'address' => 'الزهرة - منطقة تهامة - الحديدة',
            'phone' => '967773456789',
            'email' => 'farmer@thamor.com',
        ]);

        // إنشاء مزارع للمزارع
        $farm1 = Farm::create([
            'farmer_id' => $farmer->id,
            'created_by' => $admin->id,
            'crop' => 'خضروات وطماطم',
            'location' => 'الحديدة - الزهرة',
            'area' => 800.75,
            'status' => 'active',
        ]);

        $farm2 = Farm::create([
            'farmer_id' => $farmer->id,
            'created_by' => $admin->id,
            'crop' => 'حبوب وذرة رفيعة',
            'location' => 'الحديدة - بيت الفقيه',
            'area' => 1200.50,
            'status' => 'active',
        ]);

        // إنشاء محاصيل
        Harvest::create([
            'farm_id' => $farm1->id,
            'created_by' => $admin->id,
            'type' => 'طماطم',
            'quantity' => 500,
            'unit' => 'kg',
            'harvest_date' => now()->subDays(30),
        ]);

        Harvest::create([
            'farm_id' => $farm2->id,
            'created_by' => $admin->id,
            'type' => 'ذرة رفيعة',
            'quantity' => 300,
            'unit' => 'kg',
            'harvest_date' => now()->subDays(15),
        ]);

        // 3. إنشاء حساب مستشار تجريبي
        $consultantUser = User::create([
            'name' => 'د. فاطمة أحمد المقطري',
            'email' => 'consultant@thamor.com',
            'password' => Hash::make('consultant123'),
            'role' => 'consultant',
            'is_active' => true,
            'phone' => '967712345678',
            'city' => 'إب',
            'address' => 'جامعة إب - كلية الزراعة - إب',
            'national_id' => '1234567892',
            'email_verified_at' => now(),
        ]);

        // إنشاء طلب تقييم
        $evalRequest = EvalRequest::create([
            'farmer_id' => $farmer->id,
            'farm_id' => $farm1->id,
            'created_by' => $admin->id,
            'request_type' => 'تقييم جودة المحصول',
            'status' => 'pending',
            'date' => now()->subDays(7),
            'notes' => 'طلب تقييم جودة محصول الطماطم للموسم الحالي',
        ]);

        // إنشاء تقرير استشاري
        ConsultantReport::create([
            'eval_request_id' => $evalRequest->id,
            'consultant_id' => $consultantUser->id,
            'evaluation_date' => now()->subDays(2),
            'report' => 'تقرير شامل عن حالة المحصول وجودته. المحصول في حالة ممتازة ويوصى بالحصاد خلال الأسبوع القادم. يُنصح باستخدام تقنيات التبريد المناسبة والحصاد في الساعات المبكرة من الصباح.',
            'quality_score' => 95.0,
            'is_accepted' => true,
            'notes' => 'محصول عالي الجودة وجاهز للتسويق',
        ]);

        // تحديث حالة طلب التقييم
        $evalRequest->update(['status' => 'completed']);

        // 4. إنشاء حساب مستخدم عادي
        User::create([
            'name' => 'سارة علي الشامي',
            'email' => 'user@thamor.com',
            'password' => Hash::make('user123'),
            'role' => 'user',
            'is_active' => true,
            'phone' => '967733456789',
            'city' => 'تعز',
            'address' => 'شارع جمال - المدينة - تعز',
            'national_id' => '01234567893',
            'email_verified_at' => now(),
        ]);

        // 5. إنشاء حساب خدمات لوجستية
        $logisticsUser = User::create([
            'name' => 'شركة النقل اليمني السريع',
            'email' => 'logistics@thamor.com',
            'password' => Hash::make('logistics123'),
            'role' => 'logistics',
            'is_active' => true,
            'phone' => '967787654321',
            'city' => 'عدن',
            'address' => 'منطقة المعلا الصناعية - عدن',
            'national_id' => '01234567894',
            'email_verified_at' => now(),
        ]);

        // إنشاء خدمات لوجستية (حسب هيكل الجدول الصحيح)
        LogisticsService::create([
            'name' => 'نقل المنتجات الزراعية اليمنية',
            'description' => 'خدمات نقل شاملة للمنتجات الزراعية في جميع أنحاء اليمن مع ضمان الجودة والسرعة',
            'service_type' => 'transport',
            'provider_name' => 'شركة النقل اليمني السريع',
            'provider_phone' => '967787654321',
            'provider_email' => 'logistics@thamor.com',
            'coverage_areas' => 'عدن، الحديدة، تعز، إب، صنعاء، لحج، حضرموت',
            'base_price' => 150.00,
            'pricing_type' => 'per_km',
            'vehicle_types' => json_encode(['شاحنات مبردة', 'شاحنات عادية', 'عربات صغيرة']),
            'temperature_controlled' => true,
            'available_24_7' => true,
            'terms_conditions' => 'شروط الخدمة تشمل التأمين على البضائع والالتزام بالمواعيد المحددة',
            'status' => 'active',
            'rating' => 4.5,
            'total_ratings' => 150,
            'working_hours' => json_encode(['السبت-الخميس: 24 ساعة', 'الجمعة: حسب الطلب']),
            'special_requirements' => 'يرجى التنسيق المسبق للشحنات الكبيرة أو المنتجات الحساسة للحرارة',
        ]);

        // إنشاء مزاد تجريبي
        Auction::create([
            'title' => 'مزاد الطماطم التهامية الطازجة',
            'description' => 'طماطم طازجة من مزرعة تهامة الخضراء، جودة عالية ومناسبة للأسواق اليمنية والتصدير. المحصول تم قطفه حديثاً وهو في حالة ممتازة.',
            'product_type' => 'vegetables',
            'quantity' => 200.0,
            'unit' => 'kg',
            'starting_price' => 800.00,
            'current_bid' => 1200.00,
            'minimum_increment' => 50.00,
            'start_date' => now()->subHours(2),
            'end_date' => now()->addDays(3),
            'status' => 'active',
            'seller_id' => $farmerUser->id,
            'location' => 'الحديدة - الزهرة',
            'images' => json_encode(['/images/tomatoes1.jpg', '/images/tomatoes2.jpg']),
        ]);

        // إنشاء مزارع إضافي لاختبار أكثر شمولية
        $farmer2User = User::create([
            'name' => 'علي محمد الشرعبي',
            'email' => 'farmer2@thamor.com',
            'password' => Hash::make('farmer123'),
            'role' => 'farmer',
            'is_active' => true,
            'phone' => '967734567890',
            'city' => 'لحج',
            'address' => 'يافع - لحج',
            'national_id' => '01234567895',
            'email_verified_at' => now(),
        ]);

        $farmer2 = Farmer::create([
            'user_id' => $farmer2User->id,
            'created_by' => $admin->id,
            'name' => 'علي محمد الشرعبي',
            'address' => 'يافع - لحج',
            'phone' => '967734567890',
            'email' => 'farmer2@thamor.com',
        ]);

        Farm::create([
            'farmer_id' => $farmer2->id,
            'created_by' => $admin->id,
            'crop' => 'البن اليمني الفاخر',
            'location' => 'لحج - يافع - جبال البن',
            'area' => 1500.0,
            'status' => 'active',
        ]);

        // إنشاء مستشار إضافي
        User::create([
            'name' => 'أ.د. خالد أحمد الحكيمي',
            'email' => 'consultant2@thamor.com',
            'password' => Hash::make('consultant123'),
            'role' => 'consultant',
            'is_active' => true,
            'phone' => '967777777777',
            'city' => 'صنعاء',
            'address' => 'جامعة صنعاء - كلية الزراعة - صنعاء',
            'national_id' => '01234567896',
            'email_verified_at' => now(),
        ]);

        $this->command->info('تم إنشاء الحسابات التجريبية بنجاح!');
        $this->command->info('═══════════════════════════════════════════════');
        $this->command->info('الحسابات التجريبية للمشروع الزراعي اليمني:');
        $this->command->info('═══════════════════════════════════════════════');
        $this->command->info('المدير: admin@thamor.com / admin123');
        $this->command->info('مزارع 1: farmer@thamor.com / farmer123');
        $this->command->info('مزارع 2: farmer2@thamor.com / farmer123');
        $this->command->info('مستشار 1: consultant@thamor.com / consultant123');
        $this->command->info('مستشار 2: consultant2@thamor.com / consultant123');
        $this->command->info('مستخدم عادي: user@thamor.com / user123');
        $this->command->info('خدمات لوجستية: logistics@thamor.com / logistics123');

    }
}
