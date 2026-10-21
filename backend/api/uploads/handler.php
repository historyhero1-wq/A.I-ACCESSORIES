<?php

require_once __DIR__ . '/../helpers.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    echo json_encode(["status" => "error", "message" => "Method not allowed."]);
    exit;
}

$allowedExtensions = ['jpg', 'jpeg', 'png', 'webp', 'gif'];
$allowedMimeTypes = ['image/jpeg', 'image/png', 'image/webp', 'image/gif'];
$maxSize = 8 * 1024 * 1024; // 8MB

$allowedVideoExtensions = ['mp4', 'webm', 'mov', 'ogg', 'm4v'];
$allowedVideoMimes = ['video/mp4', 'video/webm', 'video/quicktime', 'video/ogg', 'video/x-m4v'];
$maxVideoSize = 50 * 1024 * 1024; // 50MB

$origin = public_upload_origin();

function uploadImageFile(array $file, string $uploadDir, string $publicBase, string $prefix): ?string
{
    global $allowedExtensions, $allowedMimeTypes, $maxSize;

    if ($file['error'] !== UPLOAD_ERR_OK) {
        return null;
    }

    if ($file['size'] > $maxSize) {
        http_response_code(400);
        echo json_encode(["status" => "error", "message" => "Image must be 8MB or less."]);
        exit;
    }

    $extension = strtolower(pathinfo($file['name'], PATHINFO_EXTENSION));
    if (!in_array($extension, $allowedExtensions, true)) {
        http_response_code(400);
        echo json_encode(["status" => "error", "message" => "Only JPG, PNG, WEBP, and GIF images are allowed."]);
        exit;
    }

    // Verify MIME type using finfo or mime_content_type if available
    if (function_exists('mime_content_type')) {
        $mime = mime_content_type($file['tmp_name']);
        if ($mime && !in_array($mime, $allowedMimeTypes, true)) {
            http_response_code(400);
            echo json_encode(["status" => "error", "message" => "Invalid image format detected."]);
            exit;
        }
    }

    // Double check with getimagesize for extra security against polyglot exploits
    if ($extension !== 'webp') {
        $imgCheck = @getimagesize($file['tmp_name']);
        if ($imgCheck === false) {
            http_response_code(400);
            echo json_encode(["status" => "error", "message" => "Corrupted or invalid image file."]);
            exit;
        }
    }

    if (!is_dir($uploadDir)) {
        mkdir($uploadDir, 0755, true);
    }

    $fileName = uniqid($prefix, true) . '.' . $extension;
    $targetPath = $uploadDir . '/' . $fileName;

    if (!move_uploaded_file($file['tmp_name'], $targetPath)) {
        return null;
    }

    return $publicBase . '/' . $fileName;
}

function uploadVideoFile(array $file, string $uploadDir, string $publicBase, string $prefix): ?string
{
    global $allowedVideoExtensions, $allowedVideoMimes, $maxVideoSize;

    if ($file['error'] !== UPLOAD_ERR_OK) {
        return null;
    }

    if ($file['size'] > $maxVideoSize) {
        http_response_code(400);
        echo json_encode(["status" => "error", "message" => "Video must be 50MB or less."]);
        exit;
    }

    $extension = strtolower(pathinfo($file['name'], PATHINFO_EXTENSION));
    if (!in_array($extension, $allowedVideoExtensions, true)) {
        http_response_code(400);
        echo json_encode(["status" => "error", "message" => "Only MP4, WEBM, MOV, and OGG videos are allowed."]);
        exit;
    }

    if (function_exists('mime_content_type')) {
        $mime = mime_content_type($file['tmp_name']);
        if ($mime && !in_array($mime, $allowedVideoMimes, true)) {
            http_response_code(400);
            echo json_encode(["status" => "error", "message" => "Invalid video format."]);
            exit;
        }
    }

    if (!is_dir($uploadDir)) {
        mkdir($uploadDir, 0755, true);
    }

    $fileName = uniqid($prefix, true) . '.' . $extension;
    $targetPath = $uploadDir . '/' . $fileName;

    if (!move_uploaded_file($file['tmp_name'], $targetPath)) {
        return null;
    }

    return $publicBase . '/' . $fileName;
}

if ($action === 'categories' || $action === 'banners') {
    if (empty($_FILES['image']) || $_FILES['image']['error'] === UPLOAD_ERR_NO_FILE) {
        http_response_code(400);
        echo json_encode(["status" => "error", "message" => "No image uploaded."]);
        exit;
    }

    $folder = $action === 'banners' ? 'banners' : 'categories';
    $prefix = $action === 'banners' ? 'banner_' : 'category_';

    $uploadDir = __DIR__ . '/../../uploads/' . $folder;
    $publicBase = $origin . '/uploads/' . $folder;
    $imageUrl = uploadImageFile($_FILES['image'], $uploadDir, $publicBase, $prefix);

    if (!$imageUrl) {
        http_response_code(500);
        echo json_encode(["status" => "error", "message" => "Unable to upload image."]);
        exit;
    }

    echo json_encode([
        "status" => "success",
        "message" => "Image uploaded successfully.",
        "image" => $imageUrl,
    ]);
    exit;
}

if ($action === 'product-video' || ($action === 'products' && !empty($_FILES['video']))) {
    if (empty($_FILES['video']) || $_FILES['video']['error'] === UPLOAD_ERR_NO_FILE) {
        http_response_code(400);
        echo json_encode(["status" => "error", "message" => "No video uploaded."]);
        exit;
    }

    $uploadDir = __DIR__ . '/../../uploads/products';
    $publicBase = $origin . '/uploads/products';
    $videoUrl = uploadVideoFile($_FILES['video'], $uploadDir, $publicBase, 'prod_video_');

    if (!$videoUrl) {
        http_response_code(500);
        echo json_encode(["status" => "error", "message" => "Unable to upload video."]);
        exit;
    }

    echo json_encode([
        "status" => "success",
        "message" => "Video uploaded successfully.",
        "video" => $videoUrl,
    ]);
    exit;
}

if ($action !== 'products') {
    http_response_code(404);
    echo json_encode(["status" => "error", "message" => "Upload endpoint not found."]);
    exit;
}

if (empty($_FILES['images'])) {
    http_response_code(400);
    echo json_encode(["status" => "error", "message" => "No images uploaded."]);
    exit;
}

$uploadDir = __DIR__ . '/../../uploads/products';
$publicBase = $origin . '/uploads/products';
$uploaded = [];
$files = $_FILES['images'];

$fileCount = is_array($files['name']) ? count($files['name']) : 1;

for ($i = 0; $i < $fileCount; $i++) {
    $file = [
        'name' => is_array($files['name']) ? $files['name'][$i] : $files['name'],
        'type' => is_array($files['type']) ? $files['type'][$i] : $files['type'],
        'tmp_name' => is_array($files['tmp_name']) ? $files['tmp_name'][$i] : $files['tmp_name'],
        'error' => is_array($files['error']) ? $files['error'][$i] : $files['error'],
        'size' => is_array($files['size']) ? $files['size'][$i] : $files['size'],
    ];

    $url = uploadImageFile($file, $uploadDir, $publicBase, 'product_');
    if ($url) {
        $uploaded[] = $url;
    }
}

if (!$uploaded) {
    http_response_code(500);
    echo json_encode(["status" => "error", "message" => "Unable to upload images."]);
    exit;
}

echo json_encode([
    "status" => "success",
    "message" => "Images uploaded successfully.",
    "images" => $uploaded,
]);
?>
