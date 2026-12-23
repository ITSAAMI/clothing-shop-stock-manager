<?php
/**
 * Step 17: Protected CSV Export Endpoint
 * Streams UTF-8 spreadsheet-ready CSV reports for Inventory Valuation, Sales & Profit,
 * and Low Stock Restock Lists using MySQLi prepared statements and PHP `fputcsv()`.
 * Includes CSV formula-injection neutralization for safe opening in Excel/Sheets.
 */

require_once __DIR__ . '/includes/auth.php';
requireShopkeeperAuth();

require_once __DIR__ . '/config/db.php';

if (!($conn instanceof mysqli)) {
    http_response_code(503);
    header('Content-Type: text/plain; charset=UTF-8');
    echo 'Store service is temporarily unavailable. Please try again in a moment.';
    exit;
}

/**
 * Neutralizes spreadsheet formula injection (cells starting with =, +, -, @, tab, or CR)
 * so text values like customer names or notes always open safely as plain text in Excel/Sheets.
 */
function sanitizeCsvCell(string $value): string
{
    if ($value !== '' && in_array($value[0], ['=', '+', '-', '@', "\t", "\r"], true)) {
        return "'" . $value;
    }
    return $value;
}

$type     = strtolower(trim((string) ($_GET['type'] ?? 'inventory')));
$range    = strtolower(trim((string) ($_GET['range'] ?? 'all')));
$category = trim((string) ($_GET['category'] ?? ''));

if (!in_array($type, ['inventory', 'sales', 'low_stock'], true)) {
    http_response_code(400);
    header('Content-Type: text/plain; charset=UTF-8');
    echo 'Invalid report export type requested.';
    exit;
}

if (!in_array($range, ['all', 'today', '7d', '30d'], true)) {
    $range = 'all';
}

$date_stamp = date('Y-m-d');
$threshold  = getLowStockThreshold($conn);

try {
    $rows     = [];
    $headers  = [];
    $filename = "syedandsons-{$type}-{$date_stamp}.csv";

    if ($type === 'inventory') {
        $headers = [
            'ID',
            'Product Name',
            'Category',
            'Size',
            'Color',
            'Purchase Price (PKR)',
            'Selling Price (PKR)',
            'Discount (%)',
            'Net Price (PKR)',
            'Quantity',
            'Stock Status',
            'Total Cost Value (PKR)',
            'Total Retail Value (PKR)',
            'Potential Profit (PKR)',
            'Added Date',
        ];

        if ($category !== '') {
            $stmt = $conn->prepare("
                SELECT id, product_name, category, size, color, purchase_price, selling_price, discount_percent, quantity, created_at
                FROM products
                WHERE category = ?
                ORDER BY category ASC, product_name ASC
            ");
            $stmt->bind_param('s', $category);
        } else {
            $stmt = $conn->prepare("
                SELECT id, product_name, category, size, color, purchase_price, selling_price, discount_percent, quantity, created_at
                FROM products
                ORDER BY category ASC, product_name ASC
            ");
        }
        $stmt->execute();
        $result = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $stmt->close();

        foreach ($result as $p) {
            $qty    = (int) $p['quantity'];
            $buy    = (float) $p['purchase_price'];
            $sell   = (float) $p['selling_price'];
            $disc   = (int) ($p['discount_percent'] ?? 0);
            $net    = getDiscountedPrice($sell, $disc);
            $status = $qty <= 0 ? 'Out of Stock' : ($qty <= $threshold ? 'Low Stock' : 'In Stock');
            $cost_v = $buy * $qty;
            $ret_v  = $net * $qty;
            $pot_p  = $ret_v - $cost_v;

            $rows[] = [
                (int) $p['id'],
                sanitizeCsvCell((string) $p['product_name']),
                sanitizeCsvCell((string) $p['category']),
                sanitizeCsvCell((string) $p['size']),
                sanitizeCsvCell((string) $p['color']),
                number_format($buy, 0, '.', ''),
                number_format($sell, 0, '.', ''),
                $disc,
                number_format($net, 0, '.', ''),
                $qty,
                $status,
                number_format($cost_v, 0, '.', ''),
                number_format($ret_v, 0, '.', ''),
                number_format($pot_p, 0, '.', ''),
                date('Y-m-d', strtotime((string) $p['created_at'])),
            ];
        }
    } elseif ($type === 'low_stock') {
        $filename = "syedandsons-low-stock-{$date_stamp}.csv";
        $headers  = [
            'ID',
            'Product Name',
            'Category',
            'Size',
            'Color',
            'Current Qty',
            'Min Stock Level',
            'Status',
            'Purchase Price (PKR)',
            'Selling Price (PKR)',
        ];

        $stmt = $conn->prepare("
            SELECT id, product_name, category, size, color, quantity, purchase_price, selling_price
            FROM products
            WHERE quantity <= ?
            ORDER BY quantity ASC, product_name ASC
        ");
        $stmt->bind_param('i', $threshold);
        $stmt->execute();
        $result = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $stmt->close();

        foreach ($result as $p) {
            $qty = (int) $p['quantity'];
            $rows[] = [
                (int) $p['id'],
                sanitizeCsvCell((string) $p['product_name']),
                sanitizeCsvCell((string) $p['category']),
                sanitizeCsvCell((string) $p['size']),
                sanitizeCsvCell((string) $p['color']),
                $qty,
                $threshold,
                $qty <= 0 ? 'Out of Stock' : 'Low Stock',
                number_format((float) $p['purchase_price'], 2, '.', ''),
                number_format((float) $p['selling_price'], 2, '.', ''),
            ];
        }
    } else {
        // Sales & Profit CSV export
        $filename = "syedandsons-sales-{$range}-{$date_stamp}.csv";
        $headers  = [
            'Sale #',
            'Date & Time',
            'Customer',
            'Product Name',
            'Category',
            'Size',
            'Color',
            'Qty Sold',
            'Unit Cost (PKR)',
            'Unit Selling Price (PKR)',
            'Total Revenue (PKR)',
            'Net Profit (PKR)',
            'Notes',
        ];

        $date_where = match ($range) {
            'today' => 'WHERE DATE(s.sold_at) = CURDATE()',
            '7d'    => 'WHERE s.sold_at >= DATE_SUB(NOW(), INTERVAL 7 DAY)',
            '30d'   => 'WHERE s.sold_at >= DATE_SUB(NOW(), INTERVAL 30 DAY)',
            default => '',
        };

        $stmt = $conn->prepare("
            SELECT
                s.id,
                s.sold_at,
                s.customer_name,
                p.product_name,
                p.category,
                p.size,
                p.color,
                s.quantity_sold,
                s.unit_purchase_price,
                s.unit_selling_price,
                s.total_amount,
                s.total_profit,
                s.notes
            FROM sales s
            INNER JOIN products p ON p.id = s.product_id
            {$date_where}
            ORDER BY s.sold_at DESC, s.id DESC
        ");
        $stmt->execute();
        $result = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $stmt->close();

        foreach ($result as $s) {
            $rows[] = [
                (int) $s['id'],
                date('Y-m-d H:i:s', strtotime((string) $s['sold_at'])),
                sanitizeCsvCell((string) $s['customer_name']),
                sanitizeCsvCell((string) $s['product_name']),
                sanitizeCsvCell((string) $s['category']),
                sanitizeCsvCell((string) $s['size']),
                sanitizeCsvCell((string) $s['color']),
                (int) $s['quantity_sold'],
                number_format((float) $s['unit_purchase_price'], 2, '.', ''),
                number_format((float) $s['unit_selling_price'], 2, '.', ''),
                number_format((float) $s['total_amount'], 2, '.', ''),
                number_format((float) $s['total_profit'], 2, '.', ''),
                sanitizeCsvCell((string) $s['notes']),
            ];
        }
    }

    // Stream clean UTF-8 CSV download (BOM helps Excel recognize UTF-8 characters properly)
    header('Content-Type: text/csv; charset=UTF-8');
    header('Content-Disposition: attachment; filename="' . $filename . '"');
    header('Cache-Control: no-store, no-cache, must-revalidate');

    $out = fopen('php://output', 'w');
    if ($out !== false) {
        fwrite($out, "\xEF\xBB\xBF");
        fputcsv($out, $headers);
        foreach ($rows as $row) {
            fputcsv($out, $row);
        }
        fclose($out);
    }
    exit;
} catch (mysqli_sql_exception $e) {
    http_response_code(500);
    header('Content-Type: text/plain; charset=UTF-8');
    echo 'Could not generate report export right now. Please try again.';
    exit;
}
