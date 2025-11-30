<?php
// app/Models/EvalRequest.php
namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class EvalRequest extends Model
{
    use HasFactory;

    protected $fillable = ['farmer_id', 'farm_id', 'request_type', 'date', 'notes', 'status'];

    // العلاقات
    public function farmer()
    {
        return $this->belongsTo(Farmer::class);
    }

    public function farm()
    {
        return $this->belongsTo(Farm::class);
    }

    public function consultantReport()
    {
        return $this->hasOne(ConsultantReport::class, 'eval_request_id');
    }

    public function createdByUser()
    {
        return $this->belongsTo(User::class, 'created_by');
    }

    // Accessors
    public function getStatusLabelAttribute()
    {
        $statuses = [
            'pending' => 'معلق',
            'in_progress' => 'قيد المعالجة',
            'completed' => 'مكتمل',
        ];
        return $statuses[$this->status] ?? $this->status;
    }

    public function getFormattedDateAttribute()
    {
        return $this->date->format('Y-m-d');
    }
}
