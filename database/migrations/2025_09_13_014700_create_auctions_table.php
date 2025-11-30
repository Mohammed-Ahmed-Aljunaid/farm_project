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
        Schema::create('auctions', function (Blueprint $table) {
            $table->id();
            $table->string('title'); // عنوان المزاد
            $table->text('description'); // وصف المزاد
            $table->enum('product_type', ['fruits', 'vegetables', 'grains', 'livestock', 'dairy', 'other']); // نوع المنتج
            $table->decimal('quantity', 10, 2); // الكمية
            $table->string('unit', 50); // الوحدة (كيلو، طن، قطعة، إلخ)
            $table->decimal('starting_price', 10, 2); // السعر الأساسي
            $table->decimal('current_bid', 10, 2)->nullable(); // المزايدة الحالية
            $table->decimal('minimum_increment', 8, 2)->default(10.00); // الحد الأدنى للزيادة
            $table->dateTime('start_date'); // تاريخ بداية المزاد
            $table->dateTime('end_date'); // تاريخ نهاية المزاد
            $table->enum('status', ['pending', 'active', 'ended', 'cancelled', 'completed'])->default('pending'); // حالة المزاد
            $table->foreignId('seller_id')->constrained('users')->onDelete('cascade'); // البائع
            $table->foreignId('winner_id')->nullable()->constrained('users')->onDelete('set null'); // الفائز
            $table->string('location')->nullable(); // الموقع
            $table->json('images')->nullable(); // صور المنتج
            $table->timestamps();

            // إنشاء فهارس لتحسين الأداء
            $table->index(['status', 'start_date', 'end_date']);
            $table->index(['product_type', 'status']);
            $table->index('seller_id');
        });
    }

    /**
     * إلغاء المايجريشن
     */
    public function down(): void
    {
        Schema::dropIfExists('auctions');
    }
};
