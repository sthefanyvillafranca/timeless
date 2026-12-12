<?php
require_once '../config/db.php';
if (!function_exists('timeless_resumen')) {
    function timeless_resumen($texto, $limite = 155) {
        $texto = trim(strip_tags($texto));
        if (strlen($texto) <= $limite) {
            return $texto;
        }
        $corte = substr($texto, 0, $limite);
        $ultimoEspacio = strrpos($corte, ' ');
        if ($ultimoEspacio !== false) {
            $corte = substr($corte, 0, $ultimoEspacio);
        }
        return $corte . '...';
    }
}


$stmt = $pdo->query("SELECT * FROM salas WHERE id = 1");
$sala = $stmt->fetch();

$stmtPiezas = $pdo->query("SELECT * FROM piezas WHERE sala_id = 1 ORDER BY numero ASC");
$piezas = $stmtPiezas->fetchAll();

$imagenesOrigenes = ['manos1.png', 'petroglyphs.png', 'cuneiform.png', 'venus.png'];
?>

<section id="sala-origenes" class="sala-inmersiva sala-cover" style="background-image: url('../assets/img/origenes_fondo.png');">
    <div class="sala-inmersiva-entrada reveal">
        <p class="sala-numero">Sala I</p>
        <h2 class="sala-nombre">Orígenes</h2>
        <p class="sala-pregunta">Roca, fuego y primeras señales.</p>
    </div>
</section>

<section class="sala-contenido sala-origenes-contenido" style="--sala-bg: url('../assets/img/origenes_fondo.png');">
    <div class="thread-line" aria-hidden="true"></div>
    <div class="sala-intro-texto reveal">
        <p>La pared se acerca. La luz revela marcas que todavía parecen recientes.</p>
    </div>

    <?php foreach ($piezas as $i => $pieza): ?>
    <?php $imagenPieza = $imagenesOrigenes[$i % count($imagenesOrigenes)]; ?>
    <article class="pieza-inmersiva reveal <?= $i % 2 === 0 ? 'pieza-izquierda' : 'pieza-derecha' ?>">
        <div class="pieza-imagen">
            <img src="../assets/img/<?= htmlspecialchars($imagenPieza) ?>"
                 alt="<?= htmlspecialchars($pieza['nombre']) ?>">
        </div>
        <div class="pieza-texto panel-vidrio">
            <span class="pieza-numero">0<?= htmlspecialchars($pieza['numero']) ?></span>
            <h3><?= htmlspecialchars($pieza['nombre']) ?></h3>
            <p><?= htmlspecialchars($pieza['descripcion']) ?></p>

            <p class="pieza-dato"><?= htmlspecialchars($pieza['dato']) ?></p>
        </div>
    </article>
    <?php endforeach; ?>
</section>
