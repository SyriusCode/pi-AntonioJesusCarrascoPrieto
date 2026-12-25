# Fase 05 · Modelo de datos

> 🔤 **Códigos que verás:** **RN-01** = regla de negocio 1 (y así sucesivamente)

**🎭 Hoy eres** **Diseñador/a de datos**: decide qué información guarda el sistema y cómo se relaciona.  
**📦 Al terminar tendrás:** El modelo de datos **y tu base de datos creada y con datos de ejemplo** · **⏱** 1-2 sesiones

`DESCUBRIR 01·02·03·04 │ DISEÑAR [05]·06 │ PLANIFICAR 07·08 │ CONSTRUIR 09·10·11·12·13 │ CALIDAD 14·15 │ ENTREGAR 16·17·18`

**Partes de:** [pantallas (04)](04-ux-ui.md), [historias (03)](03-historias.md) y [reglas de negocio (02)](02-requisitos.md).

**Proyecto:** DinoReto  
**Alumno:** Antonio Jesús Carrasco Prieto

## 1. ¿Qué información aparece?
🧭 Recorre tus pantallas y anota cada dato que se ve, se escribe o se consulta.

| Pantalla / historia | Datos que aparecen |
|---|---|
| Registro (HU-01) | Nombre de usuario, correo electrónico y contraseña. |
| Inicio de sesión (HU-01) | Nombre de usuario y contraseña. |
| Inicio / menú principal | Nombre de usuario y monedas disponibles. |
| Actividades / Jugar (HU-03) | Categoría, nombre de cada actividad, descripción, imagen, asignatura (cuando corresponda) y actividades disponibles. |
| Juego / prueba educativa (HU-03, HU-04, HU-07) | Actividad seleccionada, resultado, monedas y experiencia obtenidas, y fecha de finalización. |
| Mi refugio (HU-05, HU-06, HU-07) | Monedas disponibles, construcciones, niveles actuales, imágenes de los elementos, siguiente mejora y coste. |
| Mi perfil (HU-02, HU-05) | Nombre de usuario, nivel, experiencia, juegos y pruebas realizados, monedas disponibles, monedas obtenidas, logros y estadísticas. |
| Administración (HU-08) | Juegos incorporados, nombre, tipo, visibilidad y permisos de administrador. |

Algunos datos no se tienen que guardar por separado. Por ejemplo, las actividades realizadas, la experiencia total, el nivel y las estadísticas se pueden obtener a partir de las partidas guardadas. Los datos de acceso y el progreso pertenecen a cada cuenta.

## 2. Entidades, atributos y clave

| Entidad | Atributos principales | Clave primaria |
|---|---|---|
| USUARIO | id, nombre_usuario, correo, password_hash, rol, monedas, creado_en | id |
| ACTIVIDAD | id, codigo, nombre, descripcion, tipo, asignatura, imagen, visible | id |
| PARTIDA | id, codigo_partida, usuario_id, actividad_id, resultado, monedas_obtenidas, experiencia_obtenida, finalizada_en | id |
| NIVEL_EXPERIENCIA | nivel, experiencia_minima | nivel |
| REFUGIO | id, usuario_id | id |
| ELEMENTO_REFUGIO | id, codigo, nombre, descripcion | id |
| NIVEL_ELEMENTO | elemento_id, nivel, coste, imagen | elemento_id + nivel |
| REFUGIO_ELEMENTO | refugio_id, elemento_id, nivel | refugio_id + elemento_id |
| MEJORA_REFUGIO | id, refugio_id, elemento_id, nivel, coste_pagado, realizada_en | id |
| LOGRO | id, codigo, nombre, descripcion, imagen | id |
| USUARIO_LOGRO | usuario_id, logro_id, conseguido_en | usuario_id + logro_id |

He agrupado los minijuegos y las pruebas educativas en una misma entidad llamada ACTIVIDAD, diferenciándolos por su tipo. Así puedo añadir nuevos juegos más adelante sin cambiar el modelo. El administrador será un usuario con un rol diferente. Los padres o tutores son beneficiarios, pero no tienen un perfil propio en la primera versión.

El perfil se forma con los datos del usuario y sus partidas y logros. El nivel se calcula con la experiencia total obtenida en las partidas y los límites definidos en NIVEL_EXPERIENCIA. Las condiciones para conceder logros o experiencia quedan pendientes de concretar.

Para el refugio, he separado los tipos de construcción, sus niveles y los elementos que posee cada jugador. Cada nivel tiene un coste y una imagen diferente, de manera que al mejorar una construcción se puede cambiar su imagen sin tener que modificar todo el escenario. Si un elemento no aparece en REFUGIO_ELEMENTO, aún no está construido. El historial de mejoras conserva el coste pagado, aunque posteriormente cambien los precios del catálogo.

Como planteamiento inicial, cada jugador tendrá un refugio y una construcción de cada tipo como máximo. Los dinosaurios pueden formar parte de la representación visual sin crear todavía un sistema de inventario o crianza. Esas funcionalidades no se han definido como requisitos del MVP.

Los nombres de usuario y los correos serán únicos. La contraseña se guardará mediante un hash, no en texto plano.

## 3. Relaciones

| Relación | Cardinalidad | Se lee así… |
|---|---|---|
| USUARIO – PARTIDA | 1 : N | Un usuario puede realizar muchas partidas; cada partida pertenece a un usuario. |
| ACTIVIDAD – PARTIDA | 1 : N | Una actividad puede realizarse muchas veces por diferentes usuarios. |
| USUARIO – REFUGIO | 1 : 0..1 | Cada jugador tendrá un refugio propio. Un administrador puede no tenerlo. |
| ELEMENTO_REFUGIO – NIVEL_ELEMENTO | 1 : N | Un tipo de construcción puede tener varios niveles, cada uno con su coste e imagen. |
| REFUGIO – REFUGIO_ELEMENTO | 1 : N | Un refugio puede contener distintos elementos construidos. |
| NIVEL_ELEMENTO – REFUGIO_ELEMENTO | 1 : N | Un nivel de construcción puede estar presente en los refugios de muchos jugadores. |
| REFUGIO – MEJORA_REFUGIO | 1 : N | Un refugio puede registrar muchas compras y mejoras realizadas. |
| NIVEL_ELEMENTO – MEJORA_REFUGIO | 1 : N | Muchas mejoras realizadas pueden corresponder al mismo nivel de un elemento. |
| USUARIO – USUARIO_LOGRO | 1 : N | Un usuario puede conseguir diferentes logros. |
| LOGRO – USUARIO_LOGRO | 1 : N | Un mismo logro puede ser conseguido por varios usuarios. |

USUARIO y LOGRO tienen una relación N : M que se resuelve mediante USUARIO_LOGRO. Esta tabla impide que se registre dos veces el mismo logro para el mismo usuario.

NIVEL_EXPERIENCIA no necesita una clave ajena con USUARIO o PARTIDA: se utiliza para calcular el nivel a partir de la experiencia acumulada. En las relaciones 1 : N, la parte N puede tener cero registros.

## 4. Restricciones: las reglas de negocio dentro de la base de datos
🧭 Revisa tus reglas de negocio de la fase 02. Algunas se pueden proteger en la base de datos (`NOT NULL`, `UNIQUE`, `FOREIGN KEY`, `CHECK`) y otras se validan en el servidor.

| Regla | Dónde la protejo | Cómo |
|---|---|---|
| RN-01 · Cada usuario tiene su propio perfil y progreso. | Base de datos y servidor | Las partidas, el refugio y los logros se relacionan con el usuario mediante claves ajenas. `UNIQUE (usuario_id)` en REFUGIO evita que una cuenta tenga dos refugios. El servidor comprueba que la cuenta que ha iniciado sesión es la propietaria de los datos. |
| RN-02 · No se pueden gastar más monedas de las disponibles. | Base de datos y servidor | `CHECK (monedas >= 0)` impide un saldo negativo. El servidor comprueba el saldo, la propiedad y el nivel siguiente antes de realizar la compra. |
| RN-03 · Las monedas obtenidas y gastadas deben reflejarse correctamente en el saldo. | Base de datos y servidor | Las cantidades de monedas y los costes no pueden ser negativos. Se guarda un identificador de partida único para no repetir recompensas y una mejora no puede registrarse dos veces para el mismo refugio, elemento y nivel. El servidor registra la partida o mejora y actualiza el saldo dentro de la misma transacción; si algo falla, deshace todos los cambios. |
| RN-04 · Solo el administrador puede acceder a la administración, probar juegos ocultos y cambiar su visibilidad. | Base de datos y servidor | `CHECK (rol IN ('USUARIO', 'ADMIN'))` limita los roles disponibles y `CHECK (visible IN (0, 1))` limita el estado de visibilidad. El servidor comprueba el rol antes de permitir cualquier acción administrativa y filtra los juegos visibles para los jugadores. |

Las claves y las restricciones protegen los datos, pero no comprueban por sí solas quién está iniciando sesión. El backend tendrá que realizar esas comprobaciones. En las compras y recompensas, se bloqueará la fila del usuario durante la transacción para evitar que dos operaciones al mismo tiempo gasten las mismas monedas. También se verificará que el nivel que se compra es el siguiente del elemento.

## 5. Diagrama
🧭 Con dbdiagram.io, draw.io o MySQL Workbench. Guárdalo en `docs/05-modelo.png`.

![Modelo de datos](05-modelo.png)

El diagrama contiene las entidades y sus relaciones. Se incluye el [modelo editable en DBML](05-modelo.dbml), que se puede importar en dbdiagram.io. La imagen se ha generado a partir de las tablas de schema.sql con Graphviz.

## 6. Hazlo real

1. Crear las tablas mediante [database/schema.sql](../database/schema.sql).
2. Insertar datos de ejemplo mediante [database/seed.sql](../database/seed.sql).
3. Ejecutar las tres comprobaciones de [database/consultas.sql](../database/consultas.sql) en MariaDB.

Todos los datos de prueba son ficticios. Las actividades, costes, cantidades de monedas, niveles, logros e imágenes son ejemplos que podré modificar más adelante. Las rutas de las imágenes del refugio representan recursos que todavía hay que crear. Los hashes de prueba no corresponden a credenciales de acceso conocidas.

| Pregunta de una pantalla | Consulta SQL | ¿Funciona? |
|---|---|---|
| ¿Qué juegos y pruebas puede ver un jugador en el catálogo? | Consulta 1: actividades con `visible = 1`. | ☐ Pendiente de MariaDB |
| ¿Qué nivel tiene cada construcción de DinoExplorador y puede pagar su siguiente mejora? | Consulta 2: refugio, elementos, niveles, costes y saldo. | ☐ Pendiente de MariaDB |
| ¿Qué nivel, experiencia, monedas, actividades y logros muestra el perfil de DinoExplorador? | Consulta 3: usuario, estadísticas de partidas, nivel, mejoras y logros. | ☐ Pendiente de MariaDB |

Las consultas SQL completas están en `database/consultas.sql`. Para comprobar que devuelven lo esperado con los datos de ejemplo, estos son los resultados previstos:

**Consulta 1 · Catálogo:** cuatro actividades visibles (Reto de lógica, Reto de inglés, Reto de lengua y Reto de matemáticas). El minijuego en pruebas permanece oculto para los jugadores.

**Consulta 2 · Refugio:** el jugador dispone de 130 monedas.

| Construcción | Nivel actual | Coste siguiente | Estado |
|---|---:|---:|---|
| Cabaña | 2 | 150 | Saldo insuficiente |
| Vallado | 1 | 90 | Disponible |
| Torre de vigilancia | 0 (sin construir) | 150 | Saldo insuficiente |

**Consulta 3 · Perfil:** DinoExplorador tendrá nivel 2, 130 puntos de experiencia, 130 monedas disponibles, 1 minijuego y 3 pruebas educativas realizadas, 3 actividades superadas y 2 logros. Ha ganado 305 monedas y gastado 175.

He ejecutado los scripts en MariaDB mediante XAMPP y
phpMyAdmin. Las tablas se han creado correctamente,
los datos de ejemplo se han insertado sin errores y las
tres consultas devuelven los resultados esperados.

## ✅ Hecho cuando
- [x] Todo dato que aparece en las pantallas tiene sitio en el modelo.
- [ ] Las reglas de negocio importantes están protegidas (base de datos o servidor).
- [x] `schema.sql` y `seed.sql` se ejecutan sin errores en una base vacía.
- [x] Las 3 consultas devuelven lo esperado.

Las restricciones de la base de datos están definidas.
Las validaciones correspondientes al servidor se implementarán durante el desarrollo del backend.

## 🗣 Compruébalo
Señala una restricción de tu `schema.sql` y explica **qué regla de negocio protege y qué pasaría sin ella.**

He utilizado `CHECK (monedas >= 0)` en la tabla USUARIO para proteger la regla RN-02. Si un error en la aplicación intenta guardar un saldo de monedas negativo, la base de datos rechazará el cambio. Sin esa restricción, se podría guardar un saldo negativo y el jugador podría acabar gastando monedas que no tiene. Además, el servidor tendrá que comprobar el saldo y guardar las compras dentro de una transacción.

---
**Revisión del profesor:** ☐ Validada · ☐ Validada con cambios · ☐ Replantear  
Cambios pedidos:
