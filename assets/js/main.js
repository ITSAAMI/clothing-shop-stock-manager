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

document.addEventListener('DOMContentLoaded', () => {
    const deleteCategoryModal = document.getElementById('deleteCategoryModal');
    if (!deleteCategoryModal) {
        return;
    }

    const catIdInput = document.getElementById('delete-category-id');
    const catNameEl = document.getElementById('delete-category-name');
    const catCancelBtn = document.getElementById('delete-category-cancel-btn');

    deleteCategoryModal.addEventListener('show.bs.modal', (event) => {
        const triggerButton = event.relatedTarget;
        if (!triggerButton) {
            return;
        }

        const catId = triggerButton.getAttribute('data-category-id') || '';
        const catName = triggerButton.getAttribute('data-category-name') || 'this category';

        if (catIdInput) {
            catIdInput.value = catId;
        }
        if (catNameEl) {
            catNameEl.textContent = `"${catName}"`;
        }
    });

    deleteCategoryModal.addEventListener('shown.bs.modal', () => {
        if (catCancelBtn) {
            catCancelBtn.focus();
        }
    });
});

document.addEventListener('DOMContentLoaded', () => {
    const scrollTopBtn = document.getElementById('scrollTopBtn');
    if (!scrollTopBtn) {
        return;
    }

    scrollTopBtn.addEventListener('click', () => {
        const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
        window.scrollTo({
            top: 0,
            behavior: reducedMotion ? 'auto' : 'smooth',
        });
    });
});

document.addEventListener('DOMContentLoaded', () => {
    const fileInputs = document.querySelectorAll('input[type="file"][data-preview-target]');
    fileInputs.forEach((input) => {
        let activeObjectUrl = null;
        const imgEl = document.getElementById(input.dataset.previewTarget);
        const wrapEl = document.getElementById(input.dataset.previewWrap);

        if (!imgEl || !wrapEl) {
            return;
        }

        const initialSrc = imgEl.getAttribute('src') || '';
        const initiallyHidden = wrapEl.hidden;

        input.addEventListener('change', () => {
            if (activeObjectUrl) {
                URL.revokeObjectURL(activeObjectUrl);
                activeObjectUrl = null;
            }

            const file = input.files && input.files[0];
            if (!file) {
                imgEl.src = initialSrc;
                wrapEl.hidden = initiallyHidden;
                return;
            }

            if (!file.type.startsWith('image/')) {
                return;
            }

            activeObjectUrl = URL.createObjectURL(file);
            imgEl.src = activeObjectUrl;
            wrapEl.hidden = false;
        });

        const parentForm = input.closest('form');
        if (parentForm) {
            parentForm.addEventListener('reset', () => {
                if (activeObjectUrl) {
                    URL.revokeObjectURL(activeObjectUrl);
                    activeObjectUrl = null;
                }
                imgEl.src = initialSrc;
                wrapEl.hidden = initiallyHidden;
            });
        }
    });
});
