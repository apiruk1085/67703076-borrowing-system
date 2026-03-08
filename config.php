<?php
// config.php
$host = 'db'; // The name of the database service in docker-compose.yml
$dbname = 'sports_borrow_db'; // The name of the database defined in docker-compose.yml
$username = 'root'; // Root user
$password = 'rootpassword'; // Password defined in docker-compose.yml

try {
    $pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8mb4", $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    // echo "Connected successfully";
} catch(PDOException $e) {
    die("Connection failed: " . $e->getMessage());
}
?>
