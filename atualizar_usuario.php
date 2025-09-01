<?php
session_start();
require 'db.php';

$id = $_POST['id'];
$saldo = $_POST['saldo'];
$comissao = $_POST['comissao'];

$usarGlobal = isset($_POST['usar_global']);
$percentual = $usarGlobal ? null : $_POST['percentual_ganho'];

$stmt = $pdo->prepare("UPDATE usuarios SET saldo = ?, percentual_ganho = ?, comissao = ? WHERE id = ?");
$stmt->execute([$saldo, $percentual, $comissao, $id]);


header('Location: usuarios_admin.php');
exit;
