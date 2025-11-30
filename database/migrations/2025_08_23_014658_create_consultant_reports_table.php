<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('consultant_reports', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('eval_request_id'); // معرف الطلب المرتبط بالتقرير
            $table->unsignedBigInteger('consultant_id');  // معرف الاستشاري
            $table->date('evaluation_date');              // تاريخ التقييم
            $table->text('report');                       // نص التقرير
            $table->decimal('quality_score', 3, 1)->nullable()->after('is_accepted');
            $table->boolean('is_accepted');               // حالة المحصول (مقبول أو مرفوض)
            $table->text('notes')->nullable();            // ملاحظات إضافية
            $table->timestamps();
    
            // Foreign keys
            $table->foreign('eval_request_id')->references('id')->on('eval_requests')->onDelete('cascade');
            $table->foreign('consultant_id')->references('id')->on('users')->onDelete('cascade');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('consultant_reports');
    }
};
