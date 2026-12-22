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

document.addEventListener('DOMContentLoaded', () => {
    const productSelect = document.getElementById('sale_product_id');
    const qtyInput = document.getElementById('sale_quantity');
    const priceInput = document.getElementById('sale_unit_price');
    const totalPreview = document.getElementById('sale-total-preview');

    if (productSelect && qtyInput && priceInput && totalPreview) {
        const formatCurrency = (amount) =>
            '$' +
            amount.toLocaleString('en-US', {
                minimumFractionDigits: 2,
                maximumFractionDigits: 2,
            });

        const getSelectedOption = () => productSelect.options[productSelect.selectedIndex] || null;

        const updateSalePreview = () => {
            const selected = getSelectedOption();
            const qty = parseInt(qtyInput.value, 10);
            let unitPrice = parseFloat(priceInput.value);

            if (Number.isNaN(unitPrice) && selected && selected.dataset.price) {
                unitPrice = parseFloat(selected.dataset.price);
            }

            if (Number.isInteger(qty) && qty > 0 && !Number.isNaN(unitPrice) && unitPrice >= 0) {
                totalPreview.textContent = formatCurrency(qty * unitPrice);
            } else {
                totalPreview.textContent = '$0.00';
            }
        };

        productSelect.addEventListener('change', () => {
            const selected = getSelectedOption();
            priceInput.value = selected && selected.dataset.price ? selected.dataset.price : '';
            updateSalePreview();
        });

        qtyInput.addEventListener('input', updateSalePreview);
        priceInput.addEventListener('input', updateSalePreview);

        // Initialize preview on load (e.g., preselected ?product_id= or sticky validation state)
        const initialSelected = getSelectedOption();
        if (priceInput.value === '' && initialSelected && initialSelected.dataset.price) {
            priceInput.value = initialSelected.dataset.price;
        }
        updateSalePreview();
    }

    const printReceiptBtn = document.getElementById('printReceiptBtn');
    if (printReceiptBtn) {
        printReceiptBtn.addEventListener('click', () => {
            window.print();
        });
    }

    const printReportBtn = document.getElementById('printReportBtn');
    if (printReportBtn) {
        printReportBtn.addEventListener('click', () => {
            window.print();
        });
    }

    const quickViewModal = document.getElementById('quickViewModal');
    if (quickViewModal) {
        const qvImage = document.getElementById('qv-image');
        const qvPlaceholder = document.getElementById('qv-placeholder');
        const qvCategory = document.getElementById('qv-category');
        const qvName = document.getElementById('qv-name');
        const qvPrice = document.getElementById('qv-price');
        const qvStatus = document.getElementById('qv-status');
        const qvSize = document.getElementById('qv-size');
        const qvColor = document.getElementById('qv-color');
        const qvStock = document.getElementById('qv-stock');

        quickViewModal.addEventListener('show.bs.modal', (event) => {
            const btn = event.relatedTarget;
            if (!btn) {
                return;
            }

            const name = btn.getAttribute('data-name') || 'Clothing Item';
            const category = btn.getAttribute('data-category') || '';
            const size = btn.getAttribute('data-size') || '—';
            const color = btn.getAttribute('data-color') || '—';
            const price = btn.getAttribute('data-price') || '$0.00';
            const stock = parseInt(btn.getAttribute('data-stock') || '0', 10);
            const statusLabel = btn.getAttribute('data-status-label') || 'In Stock';
            const statusClass = btn.getAttribute('data-status-class') || 'text-bg-success';
            const imagePath = btn.getAttribute('data-image') || '';

            if (qvCategory) qvCategory.textContent = category;
            if (qvName) qvName.textContent = name;
            if (qvPrice) qvPrice.textContent = price;
            if (qvSize) qvSize.textContent = size;
            if (qvColor) qvColor.textContent = color;
            if (qvStock) {
                qvStock.textContent = stock > 0 ? `${stock} unit${stock === 1 ? '' : 's'} available` : 'Currently out of stock';
            }
            if (qvStatus) {
                qvStatus.textContent = statusLabel;
                qvStatus.className = 'badge ' + statusClass;
            }

            if (qvImage && qvPlaceholder) {
                if (imagePath && imagePath.startsWith('uploads/products/')) {
                    qvImage.src = imagePath;
                    qvImage.alt = name;
                    qvImage.hidden = false;
                    qvPlaceholder.hidden = true;
                } else {
                    qvImage.src = '';
                    qvImage.alt = '';
                    qvImage.hidden = true;
                    qvPlaceholder.hidden = false;
                }
            }
        });
    }

    const passwordToggles = document.querySelectorAll('[data-toggle-password]');
    passwordToggles.forEach((toggleBtn) => {
        toggleBtn.addEventListener('click', () => {
            const targetId = toggleBtn.getAttribute('data-toggle-password');
            const input = targetId ? document.getElementById(targetId) : null;
            if (!input) {
                return;
            }
            const showing = input.type === 'text';
            input.type = showing ? 'password' : 'text';
            toggleBtn.setAttribute('aria-pressed', showing ? 'false' : 'true');
            toggleBtn.setAttribute('aria-label', showing ? 'Show password' : 'Hide password');

            const icon = toggleBtn.querySelector('i');
            if (icon) {
                icon.className = showing ? 'bi bi-eye' : 'bi bi-eye-slash';
            }
        });
    });
});
