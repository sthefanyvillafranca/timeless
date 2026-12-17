# TIMELESS — Museo de lo eterno

Web de un museo ficticio de salas inmersivas, hecha con PHP + MySQL (XAMPP). El menú, las piezas, la cronología y la galería salen de la base de datos.

**▶ Verla en directo:** https://sthefanyvillafranca.github.io/timeless/

## Dos versiones de la misma web

| Versión | Archivo | Cómo funciona |
|---|---|---|
| Completa | `public/index.php` | PHP consulta MySQL en cada visita. El formulario guarda el mensaje en la tabla `contacto`. |
| Estática | `index.html` | El HTML que devuelve la versión completa, ya guardado. No necesita servidor: es la que publica GitHub Pages. El formulario no envía nada. |

## Instalación local

1. Clona el repo dentro de `htdocs` de XAMPP.
2. Crea la base de datos `pi` en phpMyAdmin e importa `bbdd/pi.sql`.
3. Copia `config/db.example.php` como `config/db.php` y pon tus credenciales.
4. Abre `http://localhost/timeless/public/`.

`config/db.php` no se sube al repo (está en `.gitignore`).

## Generar la versión estática

Con MySQL arrancado y `config/db.php` creado:

```
php tools/generar_estatico.php
```

El script ejecuta `public/index.php`, guarda el HTML resultante en `index.html` y ajusta las rutas. Hay que volver a ejecutarlo cuando cambie el contenido o la base de datos.
