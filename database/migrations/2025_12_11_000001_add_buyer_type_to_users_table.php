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
        Schema::table('users', function (Blueprint $table) {
            // إضافة حقل buyer_type لتحديد نوع المشتري (داخلي/خارجي)
            $table->string('buyer_type')->nullable()->after('user_type');
            // القيم المتوقعة: 'domestic' (داخلي), 'international' (خارجي/مستورد)
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->dropColumn('buyer_type');
        });
    }
};
