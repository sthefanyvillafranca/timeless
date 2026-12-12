<?php
require_once '../config/db.php';

$stmt = $pdo->query("SELECT * FROM salas WHERE id = 2");
$sala = $stmt->fetch();

$stmtPiezas = $pdo->query("SELECT * FROM piezas WHERE sala_id = 2 ORDER BY numero ASC");
$piezas = $stmtPiezas->fetchAll();
?>

<section id="<?= htmlspecialchars($sala['seccion_id']) ?>" class="sala">

    <div class="sala-header">
        <p class="sala-numero">Sala <?= $sala['numero'] ?></p>
        <h2 class="sala-nombre"><?= htmlspecialchars($sala['nombre']) ?></h2>
        <p class="sala-pregunta"><?= htmlspecialchars($sala['pregunta']) ?></p>
        <p class="sala-intro"><?= htmlspecialchars($sala['introduccion']) ?></p>
    </div>

    <div class="dato-vertigo">
        <p>La luz de la estrella más lejana visible a simple vista tardó 16.000 años en llegar a tus ojos. Cuando partió, los humanos aún pintaban bisontes en las cuevas.</p>
        <p class="dato-fuente">Dato del museo</p>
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

    <div class="misterios">
        <h3>Lo que aún no sabemos</h3>
        <p>El 95% del universo está compuesto por materia y energía oscura — sustancias que sabemos que existen pero que no podemos ver, tocar ni comprender del todo. Explora este tipo de preguntas a través de las experiencias del museo.</p>
    </div>

</section>
