<?php
require_once '../config/db.php';

$stmt = $pdo->query("SELECT * FROM salas WHERE id = 1");
$sala = $stmt->fetch();

$stmtPiezas = $pdo->query("SELECT * FROM piezas WHERE sala_id = 1 ORDER BY numero ASC");
$piezas = $stmtPiezas->fetchAll();
?>

<section id="<?= htmlspecialchars($sala['seccion_id']) ?>" class="sala">

    <div class="sala-header">
        <p class="sala-numero">Sala <?= $sala['numero'] ?></p>
        <h2 class="sala-nombre"><?= htmlspecialchars($sala['nombre']) ?></h2>
        <p class="sala-pregunta"><?= htmlspecialchars($sala['pregunta']) ?></p>
        <p class="sala-intro"><?= htmlspecialchars($sala['introduccion']) ?></p>
    </div>

    <div class="piezas">
        <?php foreach ($piezas as $pieza): ?>
            <article class="pieza">
                <div class="pieza-img">
                    <img src="../assets/img/<?= htmlspecialchars($pieza['imagen']) ?>"
                        alt="<?= htmlspecialchars($pieza['nombre']) ?>">
                </div>
                <div class="pieza-contenido">
                    <p class="pieza-etiqueta">Pieza 0<?= $pieza['numero'] ?></p>
                    <h3><?= htmlspecialchars($pieza['nombre']) ?></h3>
                    <p><?= htmlspecialchars($pieza['descripcion']) ?></p>
                    <p class="pieza-dato"><?= htmlspecialchars($pieza['dato']) ?></p>
                </div>
            </article>
        <?php endforeach; ?>
    </div>

</section>