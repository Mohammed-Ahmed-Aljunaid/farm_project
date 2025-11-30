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
            $table->decimal('latitude', 10, 8)->nullable()->after('national_id');
            $table->decimal('longitude', 11, 8)->nullable()->after('latitude');
            $table->integer('experience_years')->nullable()->after('longitude');
            $table->string('farming_type')->nullable()->after('experience_years');
            $table->text('notes')->nullable()->after('farming_type');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('users', function (Blueprint $table) {
            $table->dropColumn(['latitude', 'longitude', 'experience_years', 'farming_type', 'notes']);
        });
    }
};
