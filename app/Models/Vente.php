<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Vente extends Model
{
    /** @use HasFactory<\Database\Factories\VenteFactory> */
    use HasFactory;
    protected $fillable = [
        'quantite',
        'prix',
        'date',
    ];

    protected $casts = ['date' => 'date'];

    // CA d'une ligne
    public function getChiffreAffairesAttribute(): int
    {
        return $this->quantite * $this->prix;
    }
}
