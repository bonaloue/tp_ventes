<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Vente;

class DashboardController extends Controller
{
    public function index(Request $request)
    {
        $mois = $request->input('mois'); // format YYYY-MM ou null

        $base = Vente::query()
            ->when($mois, fn($q) => $q->whereRaw("DATE_FORMAT(date, '%Y-%m') = ?", [$mois]));

        // Indicateurs globaux (filtrés)
        $nombreVentes    = (clone $base)->count();
        $chiffreAffaires = (clone $base)->selectRaw('SUM(quantite * prix) as total')->value('total') ?? 0;
        $moyenneCA       = (clone $base)->selectRaw('AVG(quantite * prix) as moyenne')->value('moyenne') ?? 0;

        // CA par mois pour le graphique (toujours sur toutes les données)
        $ventesParMois = Vente::selectRaw("DATE_FORMAT(date, '%Y-%m') as mois, SUM(quantite * prix) as total")
            ->groupBy('mois')
            ->orderBy('mois')
            ->get();

        // Top 5 ventes par CA
        $top5 = Vente::selectRaw('*, (quantite * prix) as ca')
            ->orderByRaw('quantite * prix DESC')
            ->limit(5)
            ->get();

        // Liste paginée (filtrée)
        $ventes = (clone $base)->orderByDesc('date')->paginate(10)->withQueryString();

        return view('dashboard', compact(
            'nombreVentes',
            'chiffreAffaires',
            'moyenneCA',
            'ventesParMois',
            'top5',
            'ventes',
            'mois'
        ));
    }
}
