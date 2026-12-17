<?php
/**
 * Genera la versión estática de TIMELESS (index.html en la raíz del repo),
 * que es la que publica GitHub Pages.
 *
 * GitHub Pages solo sirve archivos: no ejecuta PHP ni tiene MySQL.
 * Este script ejecuta la página real (public/index.php, con sus includes y
 * sus consultas a la base de datos) y guarda el HTML que PHP devuelve.
 * Ese HTML ya no necesita servidor.
 *
 * Uso, con MySQL arrancado en XAMPP y config/db.php creado:
 *
 *     php tools/generar_estatico.php
 *
 * Hay que volver a ejecutarlo cada vez que cambie el contenido o la base de datos.
 */

$raiz = dirname(__DIR__);

// 1. Ejecutar la página igual que la ejecuta Apache: desde public/.
//    ob_start() guarda en memoria lo que PHP iba a enviar al navegador.
chdir($raiz . '/public');
ob_start();
include 'index.php';
$html = ob_get_clean();

// 2. Las rutas. public/index.php sube un nivel para llegar a assets ("../assets/").
//    index.html vive en la raíz, al lado de assets, así que sobra el "../".
$html = str_replace('../assets/', 'assets/', $html);

// 3. El formulario. Sin PHP no existe guardar.php, así que se quita el envío
//    y se avisa de que aquí el mensaje no se guarda.
$html = str_replace(
    '<form action="guardar.php" method="POST">',
    '<form id="formulario-demo">',
    $html
);

$avisoDemo = <<<HTML
    <script>
        // Versión estática: no hay PHP ni base de datos, el formulario no envía nada.
        const formularioDemo = document.getElementById('formulario-demo');
        formularioDemo.addEventListener('submit', (evento) => {
            evento.preventDefault();
            let aviso = document.getElementById('aviso-demo');
            if (!aviso) {
                aviso = document.createElement('p');
                aviso.id = 'aviso-demo';
                aviso.className = 'aviso';
                formularioDemo.appendChild(aviso);
            }
            aviso.textContent = 'Esta es la versión de demostración: el mensaje no se envía. '
                + 'En la versión completa (PHP + MySQL) se guarda en la base de datos.';
            formularioDemo.reset();
        });
    </script>
</body>
HTML;
$html = str_replace('</body>', $avisoDemo, $html);

// 4. Una nota al principio para que nadie edite index.html a mano.
$html = str_replace(
    '<html lang="es">',
    "<html lang=\"es\">\n<!-- Generado con tools/generar_estatico.php a partir de public/index.php. No editar a mano. -->",
    $html
);

file_put_contents($raiz . '/index.html', $html);
echo "index.html generado (" . strlen($html) . " bytes)\n";
