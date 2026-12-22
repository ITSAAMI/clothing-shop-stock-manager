<?php
/**
 * Reusable Footer Layout
 * Closes the main body wrapper, displays the footer, and loads Bootstrap 5 JS.
 */
?>
    </div><!-- /.app-body -->

    <footer class="bg-white border-top py-3 px-4 mt-auto">
        <div class="container-fluid d-flex flex-column flex-sm-row justify-content-between align-items-center gap-2 small text-muted">
            <span>&copy; <?= htmlspecialchars(date('Y'), ENT_QUOTES, 'UTF-8') ?> Clothing Shop Stock Management System</span>
            <span>Built with Core PHP, MySQLi &amp; Bootstrap 5</span>
        </div>
    </footer>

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
