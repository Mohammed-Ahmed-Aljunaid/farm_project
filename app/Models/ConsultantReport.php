<?php
// app/Models/ConsultantReport.php
namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class ConsultantReport extends Model
{
    use HasFactory;

    protected $fillable = [
        'eval_request_id',
        'consultant_id',
        'evaluation_date',
        'report',
        'is_accepted',
        'quality_score',
        'notes'
    ];

    // العلاقات
    public function evalRequest()
    {
        return $this->belongsTo(EvalRequest::class, 'eval_request_id');
    }

    public function consultant()
    {
        return $this->belongsTo(User::class, 'consultant_id');
    }

    // Accessors
    public function getIsAcceptedLabelAttribute()
    {
        return $this->is_accepted ? 'مقبول' : 'مرفوض';
    }

    public function getFormattedEvaluationDateAttribute()
    {
        return $this->evaluation_date->format('Y-m-d');
    }

    public function getQualityScoreWithStarsAttribute()
    {
        $score = $this->quality_score ?? 0;
        $fullStars = floor($score);
        $halfStar = $score - $fullStars >= 0.5 ? 1 : 0;
        $emptyStars = 5 - $fullStars - $halfStar;

        return str_repeat('★', $fullStars) .
               ($halfStar ? '☆' : '') .
               str_repeat('☆', $emptyStars);
    }
}
