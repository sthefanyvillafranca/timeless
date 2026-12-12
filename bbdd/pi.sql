-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 22-05-2026 a las 00:44:11
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `pi`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contacto`
--

CREATE TABLE `contacto` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `asunto` text DEFAULT NULL,
  `mensaje` text DEFAULT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `datosempresa`
--

CREATE TABLE `datosempresa` (
  `id` int(11) NOT NULL,
  `logo` varchar(100) DEFAULT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `lema` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `datosempresa`
--

INSERT INTO `datosempresa` (`id`, `logo`, `nombre`, `lema`) VALUES
(1, 'logo.jpg', 'TIMELESS', 'Museo de lo eterno');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresa`
--

CREATE TABLE `empresa` (
  `id` int(11) NOT NULL,
  `nombre` varchar(150) DEFAULT NULL,
  `logourl` varchar(100) DEFAULT NULL,
  `descripcion` varchar(100) DEFAULT NULL,
  `lema` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `footer`
--

CREATE TABLE `footer` (
  `id` int(11) NOT NULL,
  `contacto` varchar(255) NOT NULL,
  `informacion` varchar(255) DEFAULT NULL,
  `ubicacion` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `fotos`
--

CREATE TABLE `fotos` (
  `id` int(11) NOT NULL,
  `url` varchar(100) DEFAULT NULL,
  `descripcion` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `fotos`
--

INSERT INTO `fotos` (`id`, `url`, `descripcion`) VALUES
(1, 'gatito.jpg', 'gatito sonriendo'),
(2, 'gatito2.jpg', 'gatito sonriendo 2'),
(3, 'gatito3.jpg', 'gato meme'),
(4, 'gatito4.jpg', 'explosion'),
(5, 'petroglyphs.png', 'Petroglifos À grabados en roca'),
(6, 'cuneiform.png', 'Tablillas cuneiformes À Mesopotamia'),
(7, 'venus.png', 'Venus de Willendorf À Austria'),
(8, 'disco_nebra_museo.png', 'Disco de Nebra À Mapa del cielo en bronce');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `header`
--

CREATE TABLE `header` (
  `id` int(11) NOT NULL,
  `imagen` varchar(255) NOT NULL,
  `titulo` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `linea_de_tiempo`
--

CREATE TABLE `linea_de_tiempo` (
  `id` int(11) NOT NULL,
  `fecha` varchar(30) NOT NULL,
  `evento` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `orden` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `linea_de_tiempo`
--

INSERT INTO `linea_de_tiempo` (`id`, `fecha`, `evento`, `descripcion`, `orden`) VALUES
(1, '~40.000 a.C.', 'Primeras pinturas rupestres', 'Primeras huellas visuales conservadas sobre piedra.', 1),
(2, '~25.000 a.C.', 'Venus de Willendorf', 'Figuras y objetos que convierten cuerpo, materia y memoria en símbolo.', 2),
(3, '~10.000 a.C.', 'Petroglifos en todos los continentes', 'El cielo empieza a leerse como mapa, calendario y orientación.', 3),
(4, '~3.200 a.C.', 'Primeros textos cuneiformes', 'La marca se convierte en mensaje. Nace la escritura en Mesopotamia.', 4),
(5, '~3.000 a.C.', 'Primeras momificaciones en Egipto', 'La humanidad formaliza su respuesta a la muerte: preservar el cuerpo para la eternidad.', 5),
(6, '~1.600 a.C.', 'El disco de Nebra', 'La representación más antigua del cielo conocida. El cosmos queda registrado en bronce y oro.', 6),
(7, '~1.500 a.C.', 'El Libro de los Muertos egipcio', 'Instrucciones para navegar el más allá. La humanidad escribe guías para un viaje que nadie ha podido confirmar.', 7),
(8, 'Siglo V a.C.', 'Primeros mandalas documentados', 'La idea de lo cíclico y lo infinito toma forma visual en la tradición hindú y budista.', 8);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `menu`
--

CREATE TABLE `menu` (
  `id` int(11) NOT NULL,
  `nombre` varchar(30) DEFAULT NULL,
  `orden` tinyint(4) DEFAULT NULL,
  `enlace` varchar(50) DEFAULT NULL,
  `activo` char(1) DEFAULT 'S'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `menu`
--

INSERT INTO `menu` (`id`, `nombre`, `orden`, `enlace`, `activo`) VALUES
(1, 'Museo', 1, '#about', 'S'),
(2, 'Vestigios', 2, '#sala-vestigios', 'S'),
(3, 'Cosmos', 3, '#sala-cosmos', 'S'),
(4, 'Eterno', 4, '#sala-eterno', 'S'),
(5, 'Cronología', 5, '#lineadetiempo', 'S'),
(6, 'Contacto', 6, '#contacto', 'S');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `piezas`
--

CREATE TABLE `piezas` (
  `id` int(11) NOT NULL,
  `sala_id` int(11) NOT NULL,
  `numero` tinyint(4) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `dato` varchar(200) DEFAULT NULL,
  `imagen` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `piezas`
--

INSERT INTO `piezas` (`id`, `sala_id`, `numero`, `nombre`, `descripcion`, `dato`, `imagen`) VALUES
(1, 1, 1, 'Pinturas rupestres y manos en cuevas', 'La sala reproduce una pared de piedra iluminada desde un lado. Las manos aparecen como señales de presencia: alguien estuvo aquí antes que nosotros.', '~40.000 a.C. · Arte rupestre paleolítico', 'ejemplo1.jpg'),
(2, 1, 2, 'Petroglifos', 'Grabados tallados directamente en la roca, encontrados en todos los continentes. Diferentes culturas separadas por miles de kilómetros eligieron el mismo soporte — la piedra — y el mismo gesto — grabar — para dejar constancia de sus símbolos, rituales y observaciones del mundo.', 'Desde ~10.000 a.C. · Distribución global', 'ejemplo1.jpg'),
(3, 1, 3, 'Tablillas cuneiformes', 'Los primeros textos escritos de la humanidad. Nacidas en Mesopotamia hace más de 5.000 años, estas tablillas de arcilla marcaron el paso de la marca al mensaje — del gesto instintivo al lenguaje estructurado.', '~3.200 a.C. · Mesopotamia', 'ejemplo1.jpg'),
(4, 1, 4, 'Venus de Willendorf', 'La figura aparece suspendida en una vitrina oscura. No se presenta como respuesta, sino como una de las primeras formas humanas de convertir el cuerpo en símbolo.', '~25.000 a.C. · Austria', 'ejemplo1.jpg'),
(5, 2, 1, 'Mapas estelares antiguos', 'Constelaciones, puntos y líneas aparecen alrededor del visitante. Cada cultura mira el mismo cielo, pero no todas dibujan el mismo mapa.', 'Observación celeste · Diversas culturas', 'ejemplo1.jpg'),
(6, 2, 2, 'El disco de Nebra', 'La sala se oscurece y el disco aparece sobre la pared como un cielo detenido. Sus formas de oro no solo representan astros: convierten la noche en algo que podía leerse.', '~1.600 a.C. · Sajonia-Anhalt, Alemania', 'ejemplo1.jpg'),
(7, 2, 3, 'Nebulosas y galaxias', 'A diferencia del resto de piezas del museo, estas no fueron creadas por manos humanas. Las nebulosas son nubes de gas donde nacen estrellas. Las galaxias son sistemas de miles de millones de soles. Existían antes de nosotros y seguirán existiendo — son lo verdaderamente atemporal.', 'Edad del universo: ~13.800 millones de años', 'ejemplo1.jpg'),
(8, 3, 1, 'Rituales funerarios comparados', 'Momificación en Egipto. Cremación en la India. Enterramientos vikingos con barcos encendidos. Ofrendas del Día de Muertos en México. Cada cultura ha creado su propia forma de despedir a sus muertos, pero todas comparten lo mismo: la negación de que alguien pueda simplemente desaparecer.', 'Todas las épocas · Todas las culturas', 'ejemplo1.jpg'),
(9, 3, 2, 'El Árbol de la Vida', 'Un símbolo que aparece en civilizaciones que nunca se conocieron entre sí. Yggdrasil en la mitología nórdica. El árbol sefirótico en la cábala. La ceiba sagrada en la cosmología maya. Incluso Darwin dibujó su teoría de la evolución como un árbol.', 'Presente en +30 culturas documentadas', 'ejemplo1.jpg'),
(10, 3, 3, 'Mandalas y geometría sagrada', 'Círculos dentro de círculos. Patrones que se repiten a escalas diferentes. Los mandalas representan la idea de que todo es cíclico: lo que termina vuelve a empezar. Son el cierre del recorrido de TIMELESS: después de hablar de huellas, de cosmos y de finales, los mandalas dicen que nada termina realmente.', 'Tradición hinduista y budista · Arte islámico, celta y nativo americano', 'ejemplo1.jpg');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `registro_visita`
--

CREATE TABLE `registro_visita` (
  `id` int(11) NOT NULL,
  `nombre` varchar(35) NOT NULL,
  `fecha` date NOT NULL,
  `logo` varchar(255) NOT NULL,
  `imagen` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `salas`
--

CREATE TABLE `salas` (
  `id` int(11) NOT NULL,
  `numero` tinyint(4) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `pregunta` varchar(100) DEFAULT NULL,
  `introduccion` text DEFAULT NULL,
  `seccion_id` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `salas`
--

INSERT INTO `salas` (`id`, `numero`, `nombre`, `pregunta`, `introduccion`, `seccion_id`) VALUES
(1, 1, 'Vestigios', 'Roca, fuego y primeras señales.', 'La pared se acerca. La luz revela marcas que todavía parecen recientes.', 'sala-vestigios'),
(2, 2, 'Cosmos', 'El cielo como primer mapa.', 'La sala se oscurece. Arriba, las estrellas ordenan la noche.', 'sala-cosmos'),
(3, 3, 'Eterno', '«¿Qué queda después del final?»', 'La última sala de TIMELESS es también la más íntima. Aquí se exploran las respuestas que la humanidad ha construido frente a lo inevitable: la desaparición. Desde rituales funerarios hasta símbolos de continuidad, esta sala muestra que la pregunta por lo que viene después del final es, quizá, la más atemporal de todas.', 'sala-eterno');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `contacto`
--
ALTER TABLE `contacto`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `datosempresa`
--
ALTER TABLE `datosempresa`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `empresa`
--
ALTER TABLE `empresa`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `footer`
--
ALTER TABLE `footer`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `fotos`
--
ALTER TABLE `fotos`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `header`
--
ALTER TABLE `header`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `linea_de_tiempo`
--
ALTER TABLE `linea_de_tiempo`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `piezas`
--
ALTER TABLE `piezas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sala_id` (`sala_id`);

--
-- Indices de la tabla `registro_visita`
--
ALTER TABLE `registro_visita`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `salas`
--
ALTER TABLE `salas`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `contacto`
--
ALTER TABLE `contacto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `datosempresa`
--
ALTER TABLE `datosempresa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `empresa`
--
ALTER TABLE `empresa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `footer`
--
ALTER TABLE `footer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `fotos`
--
ALTER TABLE `fotos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `header`
--
ALTER TABLE `header`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `linea_de_tiempo`
--
ALTER TABLE `linea_de_tiempo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `menu`
--
ALTER TABLE `menu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `piezas`
--
ALTER TABLE `piezas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de la tabla `registro_visita`
--
ALTER TABLE `registro_visita`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `salas`
--
ALTER TABLE `salas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `piezas`
--
ALTER TABLE `piezas`
  ADD CONSTRAINT `piezas_ibfk_1` FOREIGN KEY (`sala_id`) REFERENCES `salas` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
