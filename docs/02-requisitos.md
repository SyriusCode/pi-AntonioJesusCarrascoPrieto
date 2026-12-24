# Fase 02 · Requisitos

> 🔤 **Códigos que verás:** **RF-01** = requisito funcional 1 · **RNF-01** = requisito no funcional 1 · **RN-01** = regla de negocio 1 (y así sucesivamente)

**🎭 Hoy eres** **Analista funcional**: traduce lo que el cliente necesita a requisitos claros y comprobables.  
**📦 Al terminar tendrás:** Requisitos funcionales, no funcionales y reglas de negocio de tu producto mínimo viable · **⏱** 1-2 sesiones

`DESCUBRIR 01·[02]·03·04 │ DISEÑAR 05·06 │ PLANIFICAR 07·08 │ CONSTRUIR 09·10·11·12·13 │ CALIDAD 14·15 │ ENTREGAR 16·17·18`

**Partes de:** usuarios y producto mínimo viable de la [fase 01](01-producto.md).

## 1. Entrevista al cliente
🧭 Prepara 5-8 preguntas **antes** de hablar con el cliente (el profesor). Pregunta por: quién lo usa, qué hace paso a paso, qué pasa si algo sale mal, qué límites hay. Evita preguntas de sí o no.

> 💡 **Ejemplo ReservAula:** «¿Qué pasa hoy cuando dos profesores quieren la misma aula a la misma hora?»

| Pregunta | Respuesta del cliente |
|---|---|
| ¿Qué datos necesita una persona para registrarse y cómo accede a su cuenta? | Registro con nombre de usuario, correo electrónico y contraseña. Inicio de sesión con usuario y contraseña. |
| ¿Qué información debe mostrar el perfil? | Nivel, experiencia, juegos y pruebas realizados, monedas disponibles, logros y estadísticas. Los cálculos y condiciones quedan pendientes. |
| ¿Qué actividades estarán disponibles y en qué formato? | Minijuegos y pruebas educativas de distintas asignaturas. Los juegos y formatos concretos quedan abiertos. |
| ¿Cuándo se guarda el progreso? | Automáticamente al terminar una partida, conseguir monedas o realizar una mejora del refugio. |
| ¿Qué puede hacer el administrador con los juegos? | Probarlos, incluso si están ocultos, y controlar su visibilidad. El responsable del proyecto los desarrollará e incorporará desde fuera de la aplicación. |
| ¿Cómo se ganarán monedas y experiencia? | Al realizar juegos y pruebas que concedan recompensas. Las reglas y cantidades concretas están pendientes. |
| ¿Qué puede hacer el usuario con las monedas y qué pasa si no tiene suficientes? | Construir y mejorar el refugio. Si no tiene monedas suficientes, no podrá realizar la operación. Los elementos y sus costes se definirán más adelante. |
| ¿Cómo se tratarán las valoraciones de los juegos? | Se reservan para una ampliación futura y no entran en el MVP. |

Las respuestas recogen las decisiones actuales del proyecto; queda pendiente la validación formal del profesor.

## 2. Requisitos funcionales: qué debe HACER el sistema
🧭 Formato: *El sistema permitirá a* [actor] [acción]. Cada requisito funcional sale de una capacidad del producto mínimo viable.

> 💡 **Ejemplo ReservAula:** RF-03 · El sistema permitirá al profesorado reservar una franja libre de un aula · Capacidad: reservar.

*Ejemplo:* `RF-03 · El sistema permitirá al profesorado reservar un aula libre indicando fecha y franja.`

| ID | Requisito | Capacidad del producto mínimo |
|---|---|---|
| RF-01 | El sistema permitirá al usuario registrarse con nombre de usuario, correo electrónico y contraseña e iniciar sesión con usuario y contraseña. | 1. Acceso, perfil y guardado del progreso |
| RF-02 | El sistema permitirá al usuario consultar su perfil personal. | 1. Acceso, perfil y guardado del progreso |
| RF-03 | El sistema mostrará en el perfil el nivel, la experiencia, los juegos y pruebas realizados, las monedas, los logros y las estadísticas del usuario. | 1. Acceso, perfil y guardado del progreso |
| RF-04 | El sistema permitirá al usuario acceder a los minijuegos y pruebas educativas disponibles. | 2. Minijuegos y pruebas educativas |
| RF-05 | El sistema permitirá al usuario conseguir monedas al realizar juegos y pruebas que concedan recompensas. | 3. Monedas y recompensas |
| RF-06 | El sistema permitirá al usuario consultar las monedas disponibles. | 3. Monedas y recompensas |
| RF-07 | El sistema permitirá al usuario utilizar monedas para construir o mejorar elementos de su refugio. | 4. Refugio de dinosaurios |
| RF-08 | El sistema guardará automáticamente el progreso del usuario al terminar una partida, conseguir monedas o mejorar el refugio. | 1. Acceso, perfil y guardado del progreso |
| RF-09 | El sistema permitirá al administrador acceder a una zona de administración restringida. | 5. Control de disponibilidad y prueba de juegos |
| RF-10 | El sistema permitirá al administrador probar los juegos, incluso los ocultos, y controlar su visibilidad para los usuarios. | 5. Control de disponibilidad y prueba de juegos |

## 3. Requisitos no funcionales: CÓMO de bien debe hacerlo
🧭 Solo los que importan en tu proyecto (3-5) y que se puedan **comprobar**. *Mal:* «que sea rápida». *Bien:* «el listado carga en menos de 2 s con 100 registros».

| ID | Requisito | Cómo lo comprobaré |
|---|---|---|
| RNF-01 | La aplicación podrá utilizarse desde ordenador, tableta y móvil. | Probar las pantallas principales en los tres tamaños, comprobando que se leen los textos y se pueden utilizar los botones sin desplazamiento horizontal involuntario. |
| RNF-02 | Cada jugador solo podrá acceder a su propio perfil y progreso privado. | Probar con dos cuentas diferentes e intentar acceder al progreso de la otra. El acceso debe denegarse. |
| RNF-03 | Las contraseñas no se almacenarán como texto plano. | Revisar los datos guardados y comprobar que la contraseña no es legible. |
| RNF-04 | La interfaz mostrará textos y controles comprensibles para niños de 8 a 12 años. | Pedir a un usuario del público objetivo, con supervisión adulta, que localice las actividades y consulte su refugio sin indicaciones sobre dónde pulsar. |
| RNF-05 | Los usuarios normales no podrán acceder a las funciones de administración. | Iniciar sesión con una cuenta normal e intentar acceder al panel y a sus acciones. |

## 4. Reglas de negocio: las normas del mundo real
🧭 *Ejemplo:* `RN-01 · Un aula no puede tener dos reservas en la misma fecha y franja.`

| ID | Regla | Qué pasa si se incumple |
|---|---|---|
| RN-01 | Cada usuario tendrá su propio perfil y progreso, independientes de los demás. | No se mostrará ni modificará el progreso de otra cuenta. |
| RN-02 | Un usuario no podrá gastar más monedas de las que tiene disponibles. | Se rechazará la compra o mejora y no se modificarán el saldo ni el refugio. |
| RN-03 | Las monedas obtenidas y gastadas deberán reflejarse correctamente en el saldo del usuario. | No se dará por realizada la operación si no puede guardarse el cambio de saldo correspondiente. |
| RN-04 | Solo el administrador podrá acceder a la administración, probar juegos ocultos y modificar su visibilidad. Los jugadores solo accederán a los juegos visibles. | Se denegará el acceso o la acción cuando el usuario no tenga los permisos necesarios. |

## 5. Dudas, contradicciones y cambios de alcance

> 💡 **Ejemplo ReservAula:** Duda: ¿un profesor puede reservar para otro? La pregunto al cliente y apunto aquí su respuesta.

- Queda pendiente decidir qué minijuegos y pruebas educativas se incorporarán primero y sus formatos.
- Se deberán definir las cantidades y condiciones para obtener monedas y experiencia, el sistema de niveles, los logros y las estadísticas del perfil.
- Queda pendiente concretar los elementos del refugio, sus niveles y los costes de construcción y mejora.
- Por ahora se inicia sesión con nombre de usuario y contraseña; el acceso mediante correo electrónico queda pendiente de valoración.
- La gestión de juegos se limita a probarlos y controlar su visibilidad. No se contempla un editor de juegos ni un panel de control para el refugio; queda por concretar si las pruebas educativas tendrán los mismos controles de visibilidad.
- El perfil y la administración son concreciones del alcance inicial, reflejadas en la fase 01 actualizada. Las valoraciones de juegos, las funciones sociales y los logros por rangos quedan fuera del MVP.
- En el diseño se ha propuesto pedir confirmación antes de gastar monedas en una mejora. Esta decisión queda pendiente de validar.
- Debe confirmarse con el profesor la validación de estas decisiones.

🧭 Añade en [`TRAZABILIDAD.md`](TRAZABILIDAD.md) qué requisito funcional sale de cada capacidad del producto mínimo viable.

## ✅ Hecho cuando
- [x] Cada requisito funcional sale de una capacidad del producto mínimo viable. No hay requisitos funcionales «huérfanos».
- [x] Todos los requisitos no funcionales se pueden comprobar.
- [x] He incluido reglas sobre lo que **no** se permite.
- [x] El cliente ha respondido mis dudas o están anotadas.

## 🗣 Compruébalo
Deberías poder explicar **la diferencia entre un requisito funcional, uno no funcional y una regla de negocio** usando un ejemplo de tu propio proyecto.

---
**Revisión del cliente/profesor:** ☐ Validada · ☐ Validada con cambios · ☐ Replantear
Cambios pedidos:
