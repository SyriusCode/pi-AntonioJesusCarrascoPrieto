USE dinoreto;

-- 1. Jugar: ¿qué juegos y pruebas aparecen para un jugador?
SELECT nombre, tipo, asignatura
FROM actividad
WHERE visible = 1
ORDER BY tipo, nombre;

-- 2. Mi refugio: ¿qué nivel tiene cada elemento, cuál es el siguiente
--    coste y puede pagarlo DinoExplorador?
SELECT e.nombre,
       COALESCE(re.nivel, 0) AS nivel_actual,
       actual.imagen AS imagen_actual,
       siguiente.coste AS coste_siguiente,
       u.monedas AS saldo,
       CASE
           WHEN siguiente.nivel IS NULL THEN 'NIVEL_MAXIMO'
           WHEN u.monedas >= siguiente.coste THEN 'DISPONIBLE'
           ELSE 'SALDO_INSUFICIENTE'
       END AS estado
FROM usuario u
JOIN refugio r ON r.usuario_id = u.id
CROSS JOIN elemento_refugio e
LEFT JOIN refugio_elemento re
    ON re.refugio_id = r.id AND re.elemento_id = e.id
LEFT JOIN nivel_elemento actual
    ON actual.elemento_id = e.id AND actual.nivel = re.nivel
LEFT JOIN nivel_elemento siguiente
    ON siguiente.elemento_id = e.id
   AND siguiente.nivel = COALESCE(re.nivel, 0) + 1
WHERE u.nombre_usuario = 'DinoExplorador'
ORDER BY e.id;

-- 3. Mi perfil: ¿qué progreso tiene DinoExplorador?
SELECT u.nombre_usuario, u.monedas AS monedas_disponibles,
       COALESCE(MAX(ne.nivel), 1) AS nivel,
       COALESCE(p.experiencia, 0) AS experiencia,
       COALESCE(p.juegos, 0) AS juegos_realizados,
       COALESCE(p.pruebas, 0) AS pruebas_realizadas,
       COALESCE(p.superadas, 0) AS actividades_superadas,
       COALESCE(p.ganadas, 0) AS monedas_ganadas,
       COALESCE(m.gastadas, 0) AS monedas_gastadas,
       (SELECT COUNT(*) FROM usuario_logro ul WHERE ul.usuario_id = u.id) AS logros
FROM usuario u
LEFT JOIN (
    SELECT p.usuario_id,
           SUM(p.experiencia_obtenida) AS experiencia,
           SUM(CASE WHEN a.tipo = 'MINIJUEGO' THEN 1 ELSE 0 END) AS juegos,
           SUM(CASE WHEN a.tipo = 'PRUEBA_EDUCATIVA' THEN 1 ELSE 0 END) AS pruebas,
           SUM(CASE WHEN p.resultado = 'SUPERADA' THEN 1 ELSE 0 END) AS superadas,
           SUM(p.monedas_obtenidas) AS ganadas
    FROM partida p
    JOIN actividad a ON a.id = p.actividad_id
    GROUP BY p.usuario_id
) p ON p.usuario_id = u.id
LEFT JOIN nivel_experiencia ne ON ne.experiencia_minima <= COALESCE(p.experiencia, 0)
LEFT JOIN (
    SELECT r.usuario_id, SUM(m.coste_pagado) AS gastadas
    FROM mejora_refugio m
    JOIN refugio r ON r.id = m.refugio_id
    GROUP BY r.usuario_id
) m ON m.usuario_id = u.id
WHERE u.nombre_usuario = 'DinoExplorador'
GROUP BY u.id, u.nombre_usuario, u.monedas, p.experiencia,
         p.juegos, p.pruebas, p.superadas, p.ganadas, m.gastadas;
