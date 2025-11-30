<?php
// app/Models/Farm.php
namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Farm extends Model
{
    use HasFactory;

    protected $fillable = [
        'farmer_id',
        'created_by',
        'name',
        'crop',
        'location',
        'area',
        'soil_type',
        'water_source',
        'crops_grown',
        'status'
    ];

    // العلاقات
    public function farmer()
    {
        return $this->belongsTo(Farmer::class);
    }

    public function createdByUser()
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    public function harvests()
    {
        return $this->hasMany(Harvest::class);
    }

    public function evalRequests()
    {
        return $this->hasMany(EvalRequest::class);
    }

    // Accessors
    public function getStatusLabelAttribute()
    {
        $statuses = [
            'active' => 'نشطة',
            'inactive' => 'غير نشطة',
        ];
        return $statuses[$this->status] ?? $this->status;
    }

    public function getAreaWithUnitAttribute()
    {
        return $this->area . ' هكتار';
    }
}
