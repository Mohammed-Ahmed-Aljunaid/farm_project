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
        Schema::create('logistics_requests', function (Blueprint $table) {
            $table->id();
            $table->foreignId('buyer_id')->constrained('users')->onDelete('cascade');
            $table->string('type'); // transport, storage, etc.
            $table->string('status')->default('pending'); // pending, approved, rejected
            
            $table->json('details')->nullable(); // Origin, Destination, Quanity, etc.
            $table->text('admin_response')->nullable(); // Rejection reason or approval details
            
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('logistics_requests');
    }
};
