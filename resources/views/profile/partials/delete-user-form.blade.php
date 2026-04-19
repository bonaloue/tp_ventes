<p class="text-muted small mb-3">
    Une fois votre compte supprimé, toutes vos données seront définitivement effacées.
</p>

<button type="button" class="btn btn-danger btn-sm" data-bs-toggle="modal" data-bs-target="#modalSuppression">
    <i class="bi bi-trash me-1"></i>Supprimer mon compte
</button>

{{-- Modal de confirmation --}}
<div class="modal fade" id="modalSuppression" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header border-0">
                <h5 class="modal-title text-danger fw-bold">
                    <i class="bi bi-exclamation-triangle me-2"></i>Confirmer la suppression
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <p class="text-muted small">
                    Cette action est irréversible. Entrez votre mot de passe pour confirmer.
                </p>
                <form method="POST" action="{{ route('profile.destroy') }}" id="deleteForm">
                    @csrf
                    @method('delete')
                    <div class="mb-3">
                        <label for="del_password" class="form-label fw-semibold">Mot de passe</label>
                        <input id="del_password" type="password" name="password"
                               class="form-control @error('password', 'userDeletion') is-invalid @enderror"
                               placeholder="Votre mot de passe">
                        @error('password', 'userDeletion')
                            <div class="invalid-feedback">{{ $message }}</div>
                        @enderror
                    </div>
                </form>
            </div>
            <div class="modal-footer border-0">
                <button type="button" class="btn btn-secondary btn-sm" data-bs-dismiss="modal">Annuler</button>
                <button type="submit" form="deleteForm" class="btn btn-danger btn-sm">
                    <i class="bi bi-trash me-1"></i>Supprimer définitivement
                </button>
            </div>
        </div>
    </div>
</div>
