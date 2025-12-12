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
        // التحقق من وجود العمود قبل إعادة التسمية
        if (Schema::hasColumn('bids', 'user_id')) {
            Schema::table('bids', function (Blueprint $table) {
                // إعادة تسمية user_id إلى buyer_id
                // لأن المزايدات حصرياً للمشترين فقط
                $table->renameColumn('user_id', 'buyer_id');
            });
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        if (Schema::hasColumn('bids', 'buyer_id')) {
            Schema::table('bids', function (Blueprint $table) {
                $table->renameColumn('buyer_id', 'user_id');
            });
        }
    }
};
