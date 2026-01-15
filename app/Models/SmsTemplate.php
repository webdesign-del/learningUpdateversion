<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Str;

class SmsTemplate extends Model
{
    use HasFactory;

    protected $table = 'sms_templates';
    protected $primaryKey = 'id';
    protected $fillable = [
        'name',
        'body',
        'status',
        'uuid',
    ];

    protected static function boot()
    {
        parent::boot();
        self::creating(function($model){
            $model->uuid =  Str::uuid()->toString();
        });
    }
} 