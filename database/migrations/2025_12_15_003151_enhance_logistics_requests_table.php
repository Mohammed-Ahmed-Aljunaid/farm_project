<?php
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
return new class extends Migration
{
    public function up(): void
    {
        Schema::table('logistics_requests', function (Blueprint $table) {
            // معلومات الطالب
            $table->string('requester_name')->after('buyer_id');
            $table->string('requester_phone')->after('requester_name');
            $table->enum('requester_type', ['buyer', 'farmer'])->after('requester_phone');
            
            // أنواع الخدمات المطلوبة
            $table->boolean('needs_transport')->default(false)->after('type');
            $table->boolean('needs_cooling')->default(false)->after('needs_transport');
            $table->boolean('needs_packaging')->default(false)->after('needs_cooling');
            
            // تفاصيل الطلب
            $table->text('pickup_location')->nullable()->after('details');
            $table->text('delivery_location')->nullable()->after('pickup_location');
            $table->decimal('estimated_weight', 10, 2)->nullable()->after('delivery_location');
            $table->date('requested_date')->nullable()->after('estimated_weight');
            
            // تكلفة مقدرة من المسؤول
            $table->decimal('estimated_cost', 10, 2)->nullable()->after('admin_response');
        });
    }
    public function down(): void
    {
        Schema::table('logistics_requests', function (Blueprint $table) {
            $table->dropColumn([
                'requester_name',
                'requester_phone',
                'requester_type',
                'needs_transport',
                'needs_cooling',
                'needs_packaging',
                'pickup_location',
                'delivery_location',
                'estimated_weight',
                'requested_date',
                'estimated_cost'
            ]);
        });
    }
};