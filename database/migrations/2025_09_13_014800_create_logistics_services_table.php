<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * تشغيل المايجريشن
     */
    public function up(): void
    {
        Schema::create('logistics_services', function (Blueprint $table) {
            $table->id();
            $table->string('name'); // اسم الخدمة
            $table->text('description'); // وصف الخدمة
            $table->enum('service_type', ['transport', 'storage', 'packaging', 'delivery', 'cold_chain', 'other']); // نوع الخدمة
            $table->string('provider_name'); // اسم مقدم الخدمة
            $table->string('provider_phone'); // هاتف مقدم الخدمة
            $table->string('provider_email')->nullable(); // إيميل مقدم الخدمة
            $table->text('coverage_areas'); // المناطق المغطاة
            $table->decimal('base_price', 10, 2); // السعر الأساسي
            $table->enum('pricing_type', ['fixed', 'per_km', 'per_kg', 'per_hour', 'negotiable']); // نوع التسعير
            $table->json('vehicle_types')->nullable(); // أنواع المركبات
            $table->boolean('temperature_controlled')->default(false); // مبرد أم لا
            $table->boolean('available_24_7')->default(false); // متاح 24/7
            $table->text('terms_conditions')->nullable(); // الشروط والأحكام
            $table->enum('status', ['active', 'inactive', 'pending_approval'])->default('pending_approval'); // حالة الخدمة
            $table->decimal('rating', 3, 2)->default(0.00); // التقييم
            $table->integer('total_ratings')->default(0); // عدد التقييمات
            $table->json('working_hours')->nullable(); // ساعات العمل
            $table->text('special_requirements')->nullable(); // متطلبات خاصة
            $table->timestamps();

            // إنشاء فهارس لتحسين الأداء
            $table->index(['service_type', 'status']);
            $table->index(['status', 'rating']);
            $table->index('provider_name');
        });
    }

    /**
     * إلغاء المايجريشن
     */
    public function down(): void
    {
        Schema::dropIfExists('logistics_services');
    }
};
