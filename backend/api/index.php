<?php
// api/index.php

// Dynamic & safe CORS handling
$origin = $_SERVER['HTTP_ORIGIN'] ?? '*';
header("Access-Control-Allow-Origin: " . ($origin ?: '*'));
header("Access-Control-Allow-Credentials: true");
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS");
header("Access-Control-Max-Age: 86400");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With, Origin, Accept");

// Security Headers against Clickjacking, MIME-sniffing, XSS
header("X-Content-Type-Options: nosniff");
header("X-Frame-Options: SAMEORIGIN");
header("X-XSS-Protection: 1; mode=block");
header("Referrer-Policy: strict-origin-when-cross-origin");

// Handle preflight OPTIONS request
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(204);
    exit;
}

require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/helpers.php';

// Get the path from query string or PATH_INFO or request URI
$path = isset($_GET['path']) ? $_GET['path'] : '';
if (empty($path) && !empty($_SERVER['PATH_INFO'])) {
    $path = trim($_SERVER['PATH_INFO'], '/');
}

$pathParts = explode('/', trim($path, '/'));
$module = isset($pathParts[0]) ? $pathParts[0] : '';
$action = isset($pathParts[1]) ? $pathParts[1] : '';

// Router
switch ($module) {
    case 'auth':
        require_once __DIR__ . '/auth/handler.php';
        break;
    case 'products':
        require_once __DIR__ . '/products/handler.php';
        break;
    case 'reviews':
        require_once __DIR__ . '/reviews/handler.php';
        break;
    case 'categories':
        require_once __DIR__ . '/categories/handler.php';
        break;
    case 'orders':
        require_once __DIR__ . '/orders/handler.php';
        break;
    case 'checkout-drafts':
        require_once __DIR__ . '/checkout-drafts/handler.php';
        break;
    case 'loyalty':
        require_once __DIR__ . '/loyalty/handler.php';
        break;
    case 'tracking':
        require_once __DIR__ . '/tracking/handler.php';
        break;
    case 'admin':
        require_once __DIR__ . '/admin/handler.php';
        break;
    case 'banners':
        require_once __DIR__ . '/banners/handler.php';
        break;
    case 'settings':
        require_once __DIR__ . '/settings/handler.php';
        break;
    case 'uploads':
        require_once __DIR__ . '/uploads/handler.php';
        break;
    default:
        if ($module === '') {
            http_response_code(200);
            echo json_encode([
                "message" => "A.I Mobile Accessories API is active and running",
                "status" => "ok",
                "version" => "2.0.0",
                "endpoints" => [
                    "GET /api/index.php?path=products",
                    "GET /api/index.php?path=categories",
                    "GET /api/index.php?path=banners",
                    "GET /api/index.php?path=settings",
                    "GET /api/ping.php",
                ],
            ]);
            break;
        }
        http_response_code(404);
        echo json_encode([
            "status" => "error",
            "message" => "Endpoint not found.",
            "path" => $path
        ]);
        break;
}
?>
