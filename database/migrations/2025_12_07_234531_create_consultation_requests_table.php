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
        Schema::create('consultation_requests', function (Blueprint $table) {
            $table->foreignId('farmer_id')->constrained('users')->onDelete('cascade');
            $table->foreignId('consultant_id')->nullable()->constrained('users')->onDelete('set null');
            
            $table->string('type'); // service, agricultural
            $table->string('status')->default('pending'); // pending, assigned, completed, rejected
            
            // Flex fields for different consultation types (soil type, water, crops, etc.)
            $table->json('details')->nullable(); 
            
            // The Consultant's Report
            $table->text('report')->nullable();
            
            $table->text('notes')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('consultation_requests');
    }
};
