<?php
/**
 * Reusable Footer Layout (Phase 3 Deep-Navy Retail Footer)
 * Closes the main body wrapper, displays structured navigation links and scroll-to-top button,
 * and loads Bootstrap 5 JS + project scripts.
 */
?>
    <footer class="app-footer mt-auto pt-4 pb-3 px-4">
        <div class="container-fluid px-0">
            <div class="row g-4 pb-4 align-items-start">
                <div class="col-12 col-md-6 col-lg-3">
                    <div class="d-flex align-items-center gap-2 mb-2">
                        <span class="brand-icon-box" style="width: 34px; height: 34px; font-size: 1rem;" aria-hidden="true">
                            <i class="bi bi-bag-check-fill"></i>
                        </span>
                        <span class="fs-5 fw-bold text-white">
                            Style<span style="color: #f87171;">Stock</span>
                        </span>
                    </div>
                    <p class="small mb-2" style="color: #cbd5e1; max-width: 34ch;">
                        StyleStock Pakistan &mdash; Liberty Market, Lahore. Bridal wear, ethnic apparel, sales tracking, and live online storefront.
                    </p>
                    <a
                        href="https://wa.me/923119899940"
                        target="_blank"
                        rel="noopener noreferrer"
                        class="app-footer-link"
                    >
                        <i class="bi bi-whatsapp text-success me-1" aria-hidden="true"></i>0311-9899940
                    </a>
                </div>

                <div class="col-6 col-md-3 col-lg-2">
                    <h2 class="app-footer-heading">Catalog</h2>
                    <ul class="list-unstyled mb-0">
                        <li><a class="app-footer-link" href="index.php">Dashboard</a></li>
                        <li><a class="app-footer-link" href="products.php">Products List</a></li>
                        <li><a class="app-footer-link" href="add_product.php">Add Product</a></li>
                        <li><a class="app-footer-link" href="categories.php">Categories</a></li>
                        <li><a class="app-footer-link" href="store.php">Public Storefront</a></li>
                    </ul>
                </div>

                <div class="col-6 col-md-3 col-lg-2">
                    <h2 class="app-footer-heading">Stock Control</h2>
                    <ul class="list-unstyled mb-0">
                        <li><a class="app-footer-link" href="sales.php">Sales &amp; Profit</a></li>
                        <li><a class="app-footer-link" href="add_stock.php">Add Stock (IN)</a></li>
                        <li><a class="app-footer-link" href="reduce_stock.php">Reduce Stock (OUT)</a></li>
                        <li><a class="app-footer-link" href="low_stock.php">Low Stock Alerts</a></li>
                        <li><a class="app-footer-link" href="stock_history.php">Inventory History</a></li>
                        <li><a class="app-footer-link" href="reports.php">Reports &amp; Exports</a></li>
                    </ul>
                </div>

                <div class="col-12 col-lg-5">
                    <h2 class="app-footer-heading">Developer &amp; System Architect</h2>
                    <div class="dev-credit-card">
                        <div class="dev-avatar-frame">
                            <img
                                src="assets/images/developer_amir.png"
                                alt="Syed Amir Hayat Kakahel — System Designer and Software Engineer"
                                loading="lazy"
                            >
                        </div>
                        <div class="min-w-0 flex-grow-1">
                            <span class="dev-eyebrow">Designed &amp; Engineered By</span>
                            <div class="dev-name">Syed Amir Hayat Kakahel</div>
                            <div class="dev-role mb-2">System Designer &amp; Software Engineer</div>
                            <div class="d-flex flex-wrap gap-2">
                                <a
                                    href="https://wa.me/923119899940"
                                    target="_blank"
                                    rel="noopener noreferrer"
                                    class="dev-contact-pill"
                                >
                                    <i class="bi bi-whatsapp" aria-hidden="true"></i>
                                    <span>0311-9899940</span>
                                </a>
                                <a
                                    href="https://github.com/ITSAAMI"
                                    target="_blank"
                                    rel="noopener noreferrer"
                                    class="dev-contact-pill dev-contact-pill--gh"
                                >
                                    <i class="bi bi-github" aria-hidden="true"></i>
                                    <span>GitHub</span>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="app-footer-bottom pt-3 d-flex flex-column flex-sm-row justify-content-between align-items-center gap-2">
                <span>&copy; <?= htmlspecialchars(date('Y'), ENT_QUOTES, 'UTF-8') ?> StyleStock Pakistan &mdash; Liberty Market, Lahore</span>
                <div class="d-flex align-items-center gap-3">
                    <a class="app-footer-link py-0" href="store.php">
                        <i class="bi bi-shop me-1" aria-hidden="true"></i>Customer Storefront
                    </a>
                    <button
                        type="button"
                        id="scrollTopBtn"
                        class="scroll-top-btn"
                        aria-label="Scroll back to top"
                        title="Back to top"
                    >
                        <i class="bi bi-chevron-up" aria-hidden="true"></i>
                    </button>
                </div>
            </div>
        </div>
    </footer>
        </div><!-- /.app-content-pane -->
    </div><!-- /.app-body -->

    <!-- Bootstrap 5 JS Bundle (required for responsive mobile sidebar offcanvas & modals) -->
    <script
        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
        crossorigin="anonymous"
    ></script>
    <!-- Project JavaScript -->
    <script src="assets/js/main.js"></script>
</body>
</html>
