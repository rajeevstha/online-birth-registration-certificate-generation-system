<?php

$db_name = 'mysql:host=localhost;dbname=birth_certificates';
$user_name = 'root';
$user_password = '';

try {
$conn = new PDO($db_name, $user_name, $user_password);
$conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
//echo "Connected successfully";
} catch(PDOException $e) {
    echo "Connection failed: " . $e->getMessage();
  }
?>