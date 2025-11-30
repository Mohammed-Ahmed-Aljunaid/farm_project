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
        Schema::create('harvests', function (Blueprint $table) {
            $table->id();
            $table->unsignedBigInteger('farm_id'); // العلاقة مع جدول farms
            $table->unsignedBigInteger('created_by'); // المستخدم الذي أنشأ السجل
            $table->string('type'); // نوع المحصول
            $table->integer('quantity'); // الكمية
            $table->string('unit')->default('kg')->after('quantity');
            $table->date('harvest_date'); // تاريخ الحصاد
            $table->timestamps();
        
            // Foreign key
            $table->foreign('farm_id')->references('id')->on('farms')->onDelete('cascade');
            $table->foreign('created_by')->references('id')->on('users')->onDelete('cascade');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('harvests');
    }
};
