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
        Schema::table('consultation_requests', function (Blueprint $table) {
            // حقول الاستشارة الخدمية (Service Consultation)
            $table->decimal('land_area', 10, 2)->nullable()->after('notes');
            $table->string('soil_type')->nullable()->after('land_area'); // sandy, clay, loamy, mixed
            $table->string('water_type')->nullable()->after('soil_type'); // well, river, rain, irrigation
            $table->text('suitable_crops')->nullable()->after('water_type'); // JSON array of suitable crops
            $table->text('requirements')->nullable()->after('suitable_crops'); // fertilizers, nutrients, etc.
            
            // حقول الاستشارة الزراعية (Agricultural Consultation - Crop Sale)
            $table->string('crop_type')->nullable()->after('requirements');
            $table->string('crop_quality')->nullable()->after('crop_type'); // acceptable, rejected, medium
            $table->decimal('ready_quantity', 10, 2)->nullable()->after('crop_quality');
            $table->date('harvest_date')->nullable()->after('ready_quantity');
            $table->string('crop_image')->nullable()->after('harvest_date');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('consultation_requests', function (Blueprint $table) {
            $table->dropColumn([
                'land_area',
                'soil_type',
                'water_type',
                'suitable_crops',
                'requirements',
                'crop_type',
                'crop_quality',
                'ready_quantity',
                'harvest_date',
                'crop_image',
            ]);
        });
    }
};
