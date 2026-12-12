<?php
require_once '../config/db.php';

$stmt = $pdo->query("SELECT * FROM linea_de_tiempo ORDER BY orden ASC");
$hitos = $stmt->fetchAll();
?>

<section id="lineadetiempo">

    <div class="linea-header reveal">
        <p class="linea-etiqueta">Cronología</p>
        <h2>Recorrido en el tiempo</h2>
        <p class="sala-intro">Una guía breve para ubicar las piezas dentro de la visita.</p>
    </div>

    <div class="timeline-visual">
        <?php foreach ($hitos as $index => $hito): ?>
            <article class="timeline-card reveal timeline-card-<?= $index + 1 ?>">
                <div class="timeline-imagen" aria-hidden="true"></div>
                <div class="timeline-contenido">
                    <p class="timeline-fecha"><?= htmlspecialchars($hito['fecha']) ?></p>
                    <h3><?= htmlspecialchars($hito['evento']) ?></h3>
                    <p><?= htmlspecialchars($hito['descripcion']) ?></p>
                </div>
            </article>
        <?php endforeach; ?>
    </div>

</section>