<?php
require_once '../config/db.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['enviar_formulario'])) {

    $nombre   = trim($_POST['nombre']   ?? '');
    $email    = trim($_POST['email']    ?? '');
    $telefono = trim($_POST['telefono'] ?? '');
    $asunto   = trim($_POST['asunto']   ?? '');
    $mensaje  = trim($_POST['mensaje']  ?? '');

    if ($nombre && $email && $asunto && $mensaje) {
        $stmt = $pdo->prepare(
            "INSERT INTO contacto (nombre, email, telefono, asunto, mensaje)
             VALUES (:nombre, :email, :telefono, :asunto, :mensaje)"
        );
        $stmt->execute([
            ':nombre'   => $nombre,
            ':email'    => $email,
            ':telefono' => $telefono,
            ':asunto'   => $asunto,
            ':mensaje'  => $mensaje
        ]);

        header('Location: index.php?enviado=1');
        exit;
    } else {
        header('Location: index.php?error=1');
        exit;
    }
}

header('Location: index.php');
exit;
?>
