@extends('layouts.app')

@section('title', 'Mon profil')

@section('content')

    <div class="row justify-content-center">
        <div class="col-lg-7">

            {{-- Modifier les infos --}}
            <div class="card card-stat p-4 mb-4">
                <h6 class="fw-semibold mb-3">
                    <i class="bi bi-person me-2 text-primary"></i>Informations personnelles
                </h6>
                @include('profile.partials.update-profile-information-form')
            </div>

            {{-- Modifier le mot de passe --}}
            <div class="card card-stat p-4 mb-4">
                <h6 class="fw-semibold mb-3">
                    <i class="bi bi-lock me-2 text-warning"></i>Changer le mot de passe
                </h6>
                @include('profile.partials.update-password-form')
            </div>

            {{-- Supprimer le compte --}}
            <div class="card card-stat p-4 border border-danger border-opacity-25">
                <h6 class="fw-semibold mb-3 text-danger">
                    <i class="bi bi-trash me-2"></i>Supprimer le compte
                </h6>
                @include('profile.partials.delete-user-form')
            </div>

        </div>
    </div>

@endsection
