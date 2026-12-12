<?php
require_once '../config/db.php';

// Obtener todas las fotos
$stmt = $pdo->query("SELECT url, descripcion FROM fotos");
$fotos = $stmt->fetchAll();
?>

<section class="galeria">
    <h1>Galería del museo</h1>

    <?php if (count($fotos) > 0): ?>
        <div class="galeria-grid">
            <?php foreach ($fotos as $foto): ?>
                <div class="galeria-item">
                    <img src="../assets/img/<?= htmlspecialchars($foto['url']) ?>" alt="<?= htmlspecialchars($foto['descripcion']) ?>">
                    <h5><?= htmlspecialchars($foto['descripcion']) ?></h5>
                </div>
            <?php endforeach; ?>
        </div>
    <?php else: ?>
        <p style="text-align: center; color: var(--color-texto-suave);">No hay fotos disponibles en la galería.</p>
    <?php endif; ?>
</section>
