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


$stmt = $pdo->query("SELECT * FROM salas WHERE id = 2");
$sala = $stmt->fetch();

$stmtPiezas = $pdo->query("SELECT * FROM piezas WHERE sala_id = 2 ORDER BY numero ASC");
$piezas = $stmtPiezas->fetchAll();

$imagenesUniverso = ['universo_contemplacion.png', 'disco_nebra_museo.png', 'transicion.png'];
?>

<section id="sala-universo" class="sala-inmersiva sala-cover" style="background-image: url('../assets/img/universo_fondo.png');">
    <div class="cover-blend-sky" aria-hidden="true"></div>
    <div class="sala-inmersiva-entrada reveal">
        <p class="sala-numero">Sala II</p>
        <h2 class="sala-nombre">Universo</h2>
        <p class="sala-pregunta">El cielo como primer mapa.</p>
    </div>
</section>

<section class="sala-contenido sala-universo-contenido" style="--sala-bg: url('../assets/img/universo_contemplacion.png');">
    <div class="thread-line" aria-hidden="true"></div>
    <div class="sala-intro-texto reveal">
        <p>La sala se oscurece. Arriba, las estrellas ordenan la noche.</p>
    </div>

    <?php foreach ($piezas as $i => $pieza): ?>
    <?php $imagenPieza = $imagenesUniverso[$i % count($imagenesUniverso)]; ?>
    <article class="pieza-inmersiva reveal <?= $i % 2 === 0 ? 'pieza-izquierda' : 'pieza-derecha' ?>">
        <div class="pieza-imagen">
            <img src="../assets/img/<?= htmlspecialchars($imagenPieza) ?>"
                 alt="<?= htmlspecialchars($pieza['nombre']) ?>">
        </div>
        <div class="pieza-texto panel-vidrio panel-cosmos">
            <span class="pieza-numero">0<?= htmlspecialchars($pieza['numero']) ?></span>
            <h3><?= htmlspecialchars($pieza['nombre']) ?></h3>
            <p><?= htmlspecialchars($pieza['descripcion']) ?></p>

            <p class="pieza-dato"><?= htmlspecialchars($pieza['dato']) ?></p>
        </div>
    </article>
    <?php endforeach; ?>
</section>
