<?php
// config/database.php

class Database
{
    private $host = "localhost";
    private $db_name = "RCA";
    private $username = "root";
    private $password = "";
    public $conn;

    public function __construct()
    {
        // 1. Check for dedicated configuration file
        $configFile = __DIR__ . '/db_config.php';
        if (is_file($configFile)) {
            $config = include $configFile;
            if (is_array($config)) {
                $this->host = $config['host'] ?? $this->host;
                $this->db_name = $config['db_name'] ?? $this->db_name;
                $this->username = $config['username'] ?? $this->username;
                $this->password = $config['password'] ?? $this->password;
                return;
            }
        }

        // 2. Check for environment variables (common in Hostinger / Cloud)
        if (getenv('DB_NAME')) {
            $this->host = getenv('DB_HOST') ?: $this->host;
            $this->db_name = getenv('DB_NAME');
            $this->username = getenv('DB_USER') ?: $this->username;
            $this->password = getenv('DB_PASS') !== false ? getenv('DB_PASS') : $this->password;
        }
    }

    public function getConnection()
    {
        $this->conn = null;
        try {
            $dsn = "mysql:host=" . $this->host . ";dbname=" . $this->db_name . ";charset=utf8mb4";
            $options = [
                PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
                PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
                PDO::ATTR_EMULATE_PREPARES => false, // Critical protection against SQL injection
                PDO::MYSQL_ATTR_INIT_COMMAND => "SET NAMES utf8mb4 COLLATE utf8mb4_unicode_ci"
            ];
            $this->conn = new PDO($dsn, $this->username, $this->password, $options);
        } catch (PDOException $exception) {
            error_log("Database Connection Error: " . $exception->getMessage());
            
            // If running inside HTTP request, return JSON response
            if (!headers_sent() && php_sapi_name() !== 'cli') {
                http_response_code(500);
                header("Content-Type: application/json; charset=UTF-8");
                echo json_encode([
                    "status" => "error",
                    "message" => "Database connection failed. Please verify database credentials in config/db_config.php."
                ]);
                exit;
            }
        }
        return $this->conn;
    }
}
?>