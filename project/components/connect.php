<?php
$db_name = 'mysql:host=localhost;dbname=blog_db';
$user_name = 'root';
$user_password = 'Santyana3400';

try {
   $conn = new PDO($db_name, $user_name, $user_password);
   $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
   // echo "Conectado correctamente";
} catch (PDOException $e) {
   die("Error de conexión: " . $e->getMessage());
}
