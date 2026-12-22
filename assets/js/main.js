/**
 * Main JavaScript — Clothing Shop Stock Management System
 * Handles populating the Bootstrap 5 delete confirmation modal safely.
 */

document.addEventListener('DOMContentLoaded', () => {
    const deleteModal = document.getElementById('deleteConfirmModal');
    if (!deleteModal) {
        return;
    }

    const idInput = document.getElementById('delete-product-id');
    const summaryEl = document.getElementById('delete-product-summary');
    const cancelBtn = document.getElementById('delete-cancel-btn');

    // Populate modal fields right before Bootstrap opens it
    deleteModal.addEventListener('show.bs.modal', (event) => {
        const triggerButton = event.relatedTarget;
        if (!triggerButton) {
            return;
        }

        const productId = triggerButton.getAttribute('data-product-id') || '';
        const productName = triggerButton.getAttribute('data-product-name') || 'this product';
        const productDetails = triggerButton.getAttribute('data-product-details') || '';

        if (idInput) {
            idInput.value = productId;
        }

        if (summaryEl) {
            // Use textContent (never innerHTML) to prevent XSS injection
            summaryEl.textContent = productDetails
                ? `"${productName}" (${productDetails})`
                : `"${productName}"`;
        }
    });

    // Focus the safe Cancel button by default once the modal finishes opening
    deleteModal.addEventListener('shown.bs.modal', () => {
        if (cancelBtn) {
            cancelBtn.focus();
        }
    });
});
