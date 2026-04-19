@extends('layouts.app')

@section('title', 'Tableau de bord')

@section('content')

    {{-- FILTRE PAR MOIS --}}
    <form method="GET" action="{{ route('dashboard') }}" class="mb-4 d-flex align-items-center gap-3">
        <label class="form-label mb-0 fw-semibold text-muted small">Filtrer par mois :</label>
        <input type="month" name="mois" value="{{ $mois ?? '' }}"
               class="form-control form-control-sm" style="width:180px">
        <button type="submit" class="btn btn-primary btn-sm">
            <i class="bi bi-funnel me-1"></i>Filtrer
        </button>
        @if($mois)
            <a href="{{ route('dashboard') }}" class="btn btn-outline-secondary btn-sm">
                <i class="bi bi-x-circle me-1"></i>Réinitialiser
            </a>
        @endif
    </form>

    {{-- CARTES INDICATEURS --}}
    <div class="row g-4 mb-5">

        <div class="col-md-4">
            <div class="card card-stat p-4">
                <div class="d-flex align-items-center gap-3">
                    <div class="icon-box bg-primary bg-opacity-10 text-primary">
                        <i class="bi bi-cash-stack"></i>
                    </div>
                    <div>
                        <p class="text-muted small mb-0">Chiffre d'affaires</p>
                        <h5 class="fw-bold mb-0">
                            {{ number_format($chiffreAffaires, 0, ',', ' ') }} FCFA
                        </h5>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card card-stat p-4">
                <div class="d-flex align-items-center gap-3">
                    <div class="icon-box bg-success bg-opacity-10 text-success">
                        <i class="bi bi-cart-check"></i>
                    </div>
                    <div>
                        <p class="text-muted small mb-0">Nombre de ventes</p>
                        <h5 class="fw-bold mb-0">{{ $nombreVentes }}</h5>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card card-stat p-4">
                <div class="d-flex align-items-center gap-3">
                    <div class="icon-box bg-warning bg-opacity-10 text-warning">
                        <i class="bi bi-graph-up"></i>
                    </div>
                    <div>
                        <p class="text-muted small mb-0">CA moyen / vente</p>
                        <h5 class="fw-bold mb-0">
                            {{ number_format($moyenneCA, 0, ',', ' ') }} FCFA
                        </h5>
                    </div>
                </div>
            </div>
        </div>

    </div>

    {{-- GRAPHIQUE --}}
    <div class="card card-stat p-4 mb-5">
        <h6 class="fw-semibold mb-3">
            <i class="bi bi-bar-chart-line me-2 text-primary"></i>
            Évolution du CA mensuel
        </h6>
        <canvas id="ventesChart" height="80"></canvas>
    </div>

    {{-- TOP 5 VENTES --}}
    <div class="card card-stat p-4 mb-5">
        <h6 class="fw-semibold mb-3">
            <i class="bi bi-trophy me-2 text-warning"></i>
            Top 5 ventes (CA le plus élevé)
        </h6>
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-light">
                    <tr>
                        <th>Rang</th>
                        <th>Date</th>
                        <th>Quantité</th>
                        <th>Prix unitaire</th>
                        <th>CA</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach($top5 as $rang => $vente)
                    <tr>
                        <td>
                            <span class="badge {{ $rang === 0 ? 'bg-warning text-dark' : 'bg-secondary' }}">
                                {{ $rang + 1 }}
                            </span>
                        </td>
                        <td>{{ $vente->date->format('d/m/Y') }}</td>
                        <td>{{ $vente->quantite }}</td>
                        <td>{{ number_format($vente->prix, 0, ',', ' ') }} FCFA</td>
                        <td class="fw-bold text-success">
                            {{ number_format($vente->ca, 0, ',', ' ') }} FCFA
                        </td>
                    </tr>
                    @endforeach
                </tbody>
            </table>
        </div>
    </div>

    {{-- TABLEAU TOUTES LES VENTES --}}
    <div class="card card-stat p-4">
        <h6 class="fw-semibold mb-3">
            <i class="bi bi-table me-2 text-primary"></i>
            Dernières ventes
        </h6>
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                    <tr>
                        <th>Date</th>
                        <th>Quantité</th>
                        <th>Prix unitaire</th>
                        <th>Sous-total</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($ventes as $vente)
                    <tr>
                        <td>{{ $vente->date->format('d/m/Y') }}</td>
                        <td>{{ $vente->quantite }}</td>
                        <td>{{ number_format($vente->prix, 0, ',', ' ') }} FCFA</td>
                        <td class="fw-semibold text-primary">
                            {{ number_format($vente->chiffre_affaires, 0, ',', ' ') }} FCFA
                        </td>
                    </tr>
                    @empty
                    <tr>
                        <td colspan="4" class="text-center text-muted py-4">
                            Aucune vente enregistrée.
                        </td>
                    </tr>
                    @endforelse
                </tbody>
            </table>
        </div>
        <div class="d-flex justify-content-end mt-3">
            {{ $ventes->links('pagination::bootstrap-5') }}
        </div>
    </div>

@endsection

@push('scripts')
<script>
    const labels = @json($ventesParMois->pluck('mois'));
    const data   = @json($ventesParMois->pluck('total'));

    new Chart(document.getElementById('ventesChart'), {
        type: 'line',
        data: {
            labels: labels,
            datasets: [{
                label: 'CA (FCFA)',
                data: data,
                borderColor: '#0d6efd',
                backgroundColor: 'rgba(13,110,253,0.1)',
                tension: 0.4,
                fill: true,
                pointRadius: 5,
                pointBackgroundColor: '#0d6efd',
            }]
        },
        options: {
            responsive: true,
            plugins: { legend: { display: false } },
            scales: { y: { beginAtZero: true } }
        }
    });
</script>
@endpush
