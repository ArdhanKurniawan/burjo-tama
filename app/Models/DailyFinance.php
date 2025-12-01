<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class DailyFinance extends Model
{
    use HasFactory;

    // Nama tabel
    protected $table = 'daily_finance';

    // Kolom yang boleh diisi (mass assignable)
    protected $fillable = [
        'date',
        'hpp',
        'omzet',
        'profit',
    ];
}
