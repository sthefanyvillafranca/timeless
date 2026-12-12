<?php
require_once '../config/db.php';

// Obtener los items del menú desde la base de datos
$stmt = $pdo->query("SELECT nombre, orden, enlace FROM menu ORDER BY orden ASC");
$menuItems = $stmt->fetchAll();
?>

<nav>
    <div class="nav-inner">
        <a href="#hero" class="nav-logo">
            TIMELESS
            <span>Museo inmersivo</span>
        </a>

        <button class="menu-toggle" type="button" aria-label="Abrir menú" aria-expanded="false">
            <span></span>
            <span></span>
        </button>

        <ul class="nav-links">
            <?php if (count($menuItems) > 0): ?>
                <?php foreach ($menuItems as $item): ?>
                    <li>
                        <a href="<?= htmlspecialchars($item['enlace']) ?>">
                            <?= htmlspecialchars($item['nombre']) ?>
                        </a>
                    </li>
                <?php endforeach; ?>
            <?php else: ?>
                <li><a href="#about">Museo</a></li>
                <li><a href="#sala-origenes">Orígenes</a></li>
                <li><a href="#sala-universo">Universo</a></li>
                <li><a href="#lineadetiempo">Cronología</a></li>
                <li><a href="#contacto">Contacto</a></li>
            <?php endif; ?>
        </ul>
    </div>
</nav>