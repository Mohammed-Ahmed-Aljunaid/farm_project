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
        Schema::create('users', function (Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->string('email')->unique();
            $table->timestamp('email_verified_at')->nullable();
            $table->string('password');
            $table->string('role')->default('user'); // admin, farmer, consultant, user
            $table->boolean('is_active')->default(true);
            $table->string('phone')->unique();
            $table->string('city');
            $table->string('address');
            $table->string('governorate')->nullable();
            $table->string('region')->nullable();
            $table->string('national_id')->unique()->nullable();
            
            // Farmer/Institution specific fields
            $table->string('user_type')->nullable(); // individual, institution
            $table->string('buyer_type')->nullable(); // domestic, international
            $table->string('institution_name')->nullable();
            $table->decimal('latitude', 10, 8)->nullable();
            $table->decimal('longitude', 11, 8)->nullable();
            $table->integer('experience_years')->nullable();
            $table->string('farming_type')->nullable(); // Fields they farm (e.g., vegetables, fruits)
            $table->text('notes')->nullable();
            $table->rememberToken();
            $table->timestamps();
            
        });

        Schema::create('password_reset_tokens', function (Blueprint $table) {
            $table->string('email')->primary();
            $table->string('token');
            $table->timestamp('created_at')->nullable();
        });

        Schema::create('sessions', function (Blueprint $table) {
            $table->string('id')->primary();
            $table->foreignId('user_id')->nullable()->index();
            $table->string('ip_address', 45)->nullable();
            $table->text('user_agent')->nullable();
            $table->longText('payload');
            $table->integer('last_activity')->index();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('users');
        Schema::dropIfExists('password_reset_tokens');
        Schema::dropIfExists('sessions');
    }
};
