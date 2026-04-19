<?php

namespace Database\Factories;

use App\Models\Vente;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends Factory<Vente>
 */
class VenteFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        return [
            'quantite' => $this->faker->numberBetween(1, 20),
            'prix'     => $this->faker->randomElement([500, 1000, 1500, 2000, 2500, 3000, 5000]),
            'date'     => $this->faker->dateTimeBetween('2024-01-01', '2025-04-19'),
        ];
    }
}
