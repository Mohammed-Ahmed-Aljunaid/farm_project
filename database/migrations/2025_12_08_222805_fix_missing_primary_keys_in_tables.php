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
        // Fix orders table - add primary key
        if (!Schema::hasColumn('orders', 'id')) {
            Schema::table('orders', function (Blueprint $table) {
                $table->id()->first();
            });
        }

        // Fix consultation_requests table - add primary key
        if (!Schema::hasColumn('consultation_requests', 'id')) {
            Schema::table('consultation_requests', function (Blueprint $table) {
                $table->id()->first();
            });
        }

        // Fix logistics_requests table - add primary key
        if (!Schema::hasColumn('logistics_requests', 'id')) {
            Schema::table('logistics_requests', function (Blueprint $table) {
                $table->id()->first();
            });
        }
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('orders', function (Blueprint $table) {
            if (Schema::hasColumn('orders', 'id')) {
                $table->dropColumn('id');
            }
        });

        Schema::table('consultation_requests', function (Blueprint $table) {
            if (Schema::hasColumn('consultation_requests', 'id')) {
                $table->dropColumn('id');
            }
        });

        Schema::table('logistics_requests', function (Blueprint $table) {
            if (Schema::hasColumn('logistics_requests', 'id')) {
                $table->dropColumn('id');
            }
        });
    }
};
