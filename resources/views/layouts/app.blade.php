<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>@yield('title', 'Dashboard')</title>

    {{-- Bootstrap 5 --}}
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    {{-- Bootstrap Icons --}}
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body { background-color: #f0f2f5; }

        .sidebar {
            min-height: 100vh;
            background-color: #1e3a5f;
            width: 240px;
            flex-shrink: 0;
        }
        .sidebar a {
            color: #adb5bd;
            text-decoration: none;
            padding: 10px 20px;
            display: block;
            border-radius: 6px;
            margin: 2px 8px;
        }
        .sidebar a:hover, .sidebar a.active {
            background-color: #2c5282;
            color: #fff;
        }
        .sidebar .brand {
            color: #fff;
            font-size: 1.2rem;
            font-weight: 700;
            padding: 20px;
            border-bottom: 1px solid #2c5282;
        }
        .main-content {
            flex: 1;
            padding: 30px;
            overflow-y: auto;
        }
        .card-stat {
            border: none;
            border-radius: 12px;
            box-shadow: 0 2px 12px rgba(0,0,0,.08);
        }
        .icon-box {
            width: 52px;
            height: 52px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.4rem;
            flex-shrink: 0;
        }
    </style>
</head>
<body>

<div class="d-flex">

    {{-- SIDEBAR --}}
    <nav class="sidebar d-flex flex-column py-3">
        <div class="brand">
            <i class="bi bi-bar-chart-fill me-2"></i>Dashboard
        </div>
        <div class="mt-3">
            <a href="{{ route('dashboard') }}"
               class="{{ request()->routeIs('dashboard') ? 'active' : '' }}">
                <i class="bi bi-speedometer2 me-2"></i> Accueil
            </a>
            <a href="{{ route('profile.edit') }}"
               class="{{ request()->routeIs('profile.*') ? 'active' : '' }}">
                <i class="bi bi-person me-2"></i> Mon profil
            </a>
            <form method="POST" action="{{ route('logout') }}" class="mx-2 mt-1">
                @csrf
                <button type="submit"
                        class="btn btn-sm w-100 text-start text-secondary px-2"
                        style="background:none;border:none;">
                    <i class="bi bi-box-arrow-right me-2"></i> Déconnexion
                </button>
            </form>
        </div>
        <div class="mt-auto px-3 pb-3 text-center">
            <small class="text-secondary" style="font-size:.7rem">Laravel Breeze &mdash; TP Ventes</small>
        </div>
    </nav>

    {{-- CONTENU PRINCIPAL --}}
    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h4 class="fw-bold text-dark mb-0">@yield('title', 'Tableau de bord')</h4>
            <span class="text-muted small d-flex align-items-center gap-2">
                <i class="bi bi-person-circle fs-5 text-primary"></i>
                {{ auth()->user()->name }}
            </span>
        </div>

        @yield('content')
    </div>

</div>

{{-- Bootstrap JS --}}
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
{{-- Chart.js --}}
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

@stack('scripts')

</body>
</html>