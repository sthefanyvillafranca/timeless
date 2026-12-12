<?php
// Cargo la conexión con la base de datos
require_once '../config/db.php';

// Consulta a la tabla datosempresa
$stmt = $pdo->query("SELECT nombre, logo, lema FROM datosempresa WHERE id=1");
$data = $stmt->fetch();
?>

<!-- Datos del museo desde la base de datos -->
<?php if ($data): ?>
    <div class="header-db-inner">
        <?php if (!empty($data['logo'])): ?>
            <img src="../assets/img/<?= htmlspecialchars($data['logo']) ?>" alt="Logo <?= htmlspecialchars($data['nombre']) ?>" width="80">
        <?php endif; ?>
        <?php if (!empty($data['lema'])): ?>
            <p><?= htmlspecialchars($data['lema']) ?></p>
        <?php endif; ?>
    </div>
<?php endif; ?>