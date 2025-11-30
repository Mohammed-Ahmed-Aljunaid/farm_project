<?php
// app/Models/Harvest.php
namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Harvest extends Model
{
    use HasFactory;

    protected $fillable = ['farm_id', 'type', 'quantity', 'unit', 'harvest_date'];

    // العلاقات
    public function farm()
    {
        return $this->belongsTo(Farm::class);
    }

    public function createdByUser()
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    // Accessors
    public function getQuantityWithUnitAttribute()
    {
        return $this->quantity . ' ' . $this->unit;
    }

    public function getFormattedHarvestDateAttribute()
    {
        return $this->harvest_date->format('Y-m-d');
    }
}
