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
        // إضافة حقول في users
        Schema::table('users', function (Blueprint $table) {
            $table->string('governorate')->nullable()->after('address');
            $table->string('region')->nullable()->after('governorate');
        });

        // إضافة حقول في products
        Schema::table('products', function (Blueprint $table) {
            $table->timestamp('admin_approval_date')->nullable()->after('status');
            $table->text('rejection_reason')->nullable()->after('admin_approval_date');
        });

        // إضافة حقول في consultation_requests
        Schema::table('consultation_requests', function (Blueprint $table) {
            $table->date('consultation_date')->nullable()->after('type');
            $table->string('governorate')->nullable()->after('consultation_date');
            $table->string('region')->nullable()->after('governorate');
        });

        // إضافة حقول في orders
        Schema::table('orders', function (Blueprint $table) {
            $table->string('delivery_method')->default('logistics')->after('status');
            $table->boolean('contact_seller')->default(false)->after('delivery_method');
        });

        // إضافة حقول في bids
        Schema::table('bids', function (Blueprint $table) {
            $table->boolean('is_winner')->default(false)->after('amount');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->dropColumn(['governorate', 'region']);
        });

        Schema::table('products', function (Blueprint $table) {
            $table->dropColumn(['admin_approval_date', 'rejection_reason']);
        });

        Schema::table('consultation_requests', function (Blueprint $table) {
            $table->dropColumn(['consultation_date', 'governorate', 'region']);
        });

        Schema::table('orders', function (Blueprint $table) {
            $table->dropColumn(['delivery_method', 'contact_seller']);
        });

        Schema::table('bids', function (Blueprint $table) {
            $table->dropColumn('is_winner');
        });
    }
};
