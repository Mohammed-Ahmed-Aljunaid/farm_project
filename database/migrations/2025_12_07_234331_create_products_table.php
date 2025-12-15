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
        Schema::create('products', function (Blueprint $table) {
            $table->id();
            $table->foreignId('seller_id')->constrained('users')->onDelete('cascade');
            $table->string('name');
            $table->text('description')->nullable();
            $table->string('type'); // vegetables, fruits, grains, etc.
            $table->string('image_url')->nullable();
            $table->decimal('land_area', 10, 2)->nullable();
            $table->decimal('quantity', 10, 2);
            $table->string('unit'); // kg, ton, box, etc.
            $table->string('location');
            
            // Sales Logic
            $table->string('sales_method'); // 'store' or 'auction'
            $table->string('status')->default('pending'); // pending, approved, rejected
            $table->timestamp('admin_approval_date')->nullable();
            $table->text('rejection_reason')->nullable();
            
            // Store Specific
            $table->decimal('price', 10, 2)->nullable();
            
            // Auction Specific
            $table->decimal('min_bid', 10, 2)->nullable();
            $table->timestamp('auction_start')->nullable();
            $table->timestamp('auction_end')->nullable();
            
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('products');
    }
};
