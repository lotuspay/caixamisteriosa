<?php
$host = 'localhost';
$db   = 'u852175255_caixamisterios';
$user = 'u852175255_caixamisterios';
$pass = 'Saragb12@'; // senha padrão do XAMPP é vazia
$charset = 'utf8mb4';

$dsn = "mysql:host=$host;dbname=$db;charset=$charset";
$options = [
  PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
  PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
  PDO::ATTR_EMULATE_PREPARES   => false,
];

try {
  $pdo = new PDO($dsn, $user, $pass, $options);
} catch (PDOException $e) {
  echo "Erro ao conectar ao banco: " . $e->getMessage();
  exit;
}
