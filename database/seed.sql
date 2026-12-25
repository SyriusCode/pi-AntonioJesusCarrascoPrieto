-- DinoReto - datos FICTICIOS y de ejemplo. Ejecutar una sola vez tras schema.sql.
-- Los nombres de juegos, umbrales y precios son provisionales.
-- Hashes de contraseñas aleatorias de prueba: no permiten un login conocido.
USE dinoreto;
START TRANSACTION;

INSERT INTO usuario (id, nombre_usuario, correo, password_hash, rol, monedas) VALUES
    (1, 'DinoExplorador', 'dino@example.test', 'scrypt$16384$8$1$8bfe098399f52cb55b69d9a00c84778f$44f156f10227600d5a32f90ad1395ba5d4225d3da334d63e5d28350640d69ca6', 'USUARIO', 130),
    (2, 'LunaRex', 'luna@example.test', 'scrypt$16384$8$1$ebcb216b7231e881230736043a609d18$d856b4483663b54328a9297c1da5351db2a2ddd478350c678f3c8b859cf26938', 'USUARIO', 45),
    (3, 'AdminDemo', 'admin@example.test', 'scrypt$16384$8$1$42086f4409299f501317826f6903a2c2$aa04f1373f66ea40625eeccec54ea67c490c9db4f896c0426901447d3ac7196f', 'ADMIN', 0);

INSERT INTO actividad (id, codigo, nombre, descripcion, tipo, asignatura, imagen, visible) VALUES
    (1, 'reto-logica', 'Reto de lógica', 'Minijuego de demostración.', 'MINIJUEGO', NULL, NULL, 1),
    (2, 'reto-mates', 'Reto de matemáticas', 'Actividad de cálculo sencillo.', 'PRUEBA_EDUCATIVA', 'Matemáticas', NULL, 1),
    (3, 'reto-lengua', 'Reto de lengua', 'Actividad de palabras.', 'PRUEBA_EDUCATIVA', 'Lengua', NULL, 1),
    (4, 'reto-oculto', 'Minijuego en pruebas', 'Pendiente de publicar.', 'MINIJUEGO', NULL, NULL, 0),
    (5, 'reto-ingles', 'Reto de inglés', 'Actividad de vocabulario.', 'PRUEBA_EDUCATIVA', 'Inglés', NULL, 1);

INSERT INTO nivel_experiencia (nivel, experiencia_minima) VALUES
    (1, 0), (2, 100), (3, 250);

INSERT INTO partida
    (id, codigo_partida, usuario_id, actividad_id, resultado, monedas_obtenidas, experiencia_obtenida, finalizada_en)
VALUES
    (1, 'demo-partida-001', 1, 1, 'SUPERADA', 110, 40, '2026-12-20 10:00:00'),
    (2, 'demo-partida-002', 1, 2, 'SUPERADA', 95, 50, '2026-12-20 10:10:00'),
    (3, 'demo-partida-003', 1, 3, 'SUPERADA', 100, 40, '2026-12-21 11:00:00'),
    (4, 'demo-partida-004', 1, 2, 'NO_SUPERADA', 0, 0, '2026-12-21 11:15:00'),
    (5, 'demo-partida-005', 2, 1, 'SUPERADA', 45, 20, '2026-12-22 12:00:00');

INSERT INTO refugio (id, usuario_id) VALUES (1, 1), (2, 2);

INSERT INTO elemento_refugio (id, codigo, nombre, descripcion) VALUES
    (1, 'cabana', 'Cabaña', 'Construcción principal del refugio.'),
    (2, 'vallado', 'Vallado', 'Zona delimitada del refugio.'),
    (3, 'torre', 'Torre de vigilancia', 'Construcción de observación.');

-- Rutas ilustrativas de los futuros recursos gráficos; aún no existen.
INSERT INTO nivel_elemento (elemento_id, nivel, coste, imagen) VALUES
    (1, 1, 50, 'assets/refugio/cabana-1.webp'),
    (1, 2, 75, 'assets/refugio/cabana-2.webp'),
    (1, 3, 150, 'assets/refugio/cabana-3.webp'),
    (2, 1, 50, 'assets/refugio/vallado-1.webp'),
    (2, 2, 90, 'assets/refugio/vallado-2.webp'),
    (3, 1, 150, 'assets/refugio/torre-1.webp'),
    (3, 2, 200, 'assets/refugio/torre-2.webp');

INSERT INTO refugio_elemento (refugio_id, elemento_id, nivel) VALUES
    (1, 1, 2), (1, 2, 1);

INSERT INTO mejora_refugio (id, refugio_id, elemento_id, nivel, coste_pagado, realizada_en) VALUES
    (1, 1, 1, 1, 50, '2026-12-20 10:05:00'),
    (2, 1, 1, 2, 75, '2026-12-20 10:20:00'),
    (3, 1, 2, 1, 50, '2026-12-21 11:05:00');

INSERT INTO logro (id, codigo, nombre, descripcion, imagen) VALUES
    (1, 'primer-reto', 'Primer reto', 'Superar la primera actividad.', NULL),
    (2, 'primer-edificio', 'Primer edificio', 'Construir un elemento del refugio.', NULL);

INSERT INTO usuario_logro (usuario_id, logro_id, conseguido_en) VALUES
    (1, 1, '2026-12-20 10:00:00'),
    (1, 2, '2026-12-20 10:05:00'),
    (2, 1, '2026-12-22 12:00:00');

COMMIT;

-- DinoExplorador: 305 monedas ganadas - 175 gastadas = 130 disponibles.
-- LunaRex: 45 ganadas - 0 gastadas = 45 disponibles.
