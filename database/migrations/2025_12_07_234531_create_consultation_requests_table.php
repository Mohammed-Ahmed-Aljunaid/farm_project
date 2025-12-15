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
            $table->id();
            $table->foreignId('farmer_id')->constrained('users')->onDelete('cascade');
            $table->foreignId('consultant_id')->nullable()->constrained('users')->onDelete('set null');
            
            $table->string('type'); // service, agricultural
            $table->date('consultation_date')->nullable();
            $table->string('governorate')->nullable();
            $table->string('region')->nullable();
            $table->string('status')->default('pending'); // pending, assigned, completed, rejected
            
            // Flex fields for different consultation types (soil type, water, crops, etc.)
            $table->json('details')->nullable(); 
            
            // The Consultant's Report
            $table->text('report')->nullable();
            
            $table->text('notes')->nullable();
            
            // Service Consultation Fields
            $table->decimal('land_area', 10, 2)->nullable();
            $table->string('soil_type')->nullable(); // sandy, clay, loamy, mixed
            $table->string('water_type')->nullable(); // well, river, rain, irrigation
            $table->text('suitable_crops')->nullable(); // JSON array of suitable crops
            $table->text('requirements')->nullable(); // fertilizers, nutrients, etc.
            
            // Agricultural Consultation Fields (Crop Sale)
            $table->string('crop_type')->nullable();
            $table->string('crop_quality')->nullable(); // acceptable, rejected, medium
            $table->decimal('ready_quantity', 10, 2)->nullable();
            $table->date('harvest_date')->nullable();
            $table->string('crop_image')->nullable();
            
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
