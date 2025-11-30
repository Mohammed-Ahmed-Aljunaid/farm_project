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
        Schema::create('eval_requests', function (Blueprint $table) {
        $table->id();
        $table->unsignedBigInteger('farmer_id'); 
        $table->unsignedBigInteger('farm_id');   
        $table->unsignedBigInteger('created_by'); 
        $table->string('request_type');  
        $table->enum('status', ['pending', 'in_progress', 'completed'])->default('pending')->after('request_type');       
        $table->date('date');                 
        $table->text('notes')->nullable();         

        // Timestamps
        $table->timestamps();

        // Foreign Key Constraints
        $table->foreign('farmer_id')->references('id')->on('farmers')->onDelete('cascade');
        $table->foreign('farm_id')->references('id')->on('farms')->onDelete('cascade');
        $table->foreign('created_by')->references('id')->on('users')->onDelete('cascade');   
    });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('eval_requests');
    }
};
