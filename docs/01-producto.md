# Fase 01 · Producto mínimo viable

**🎭 Hoy eres** **Product Manager**: decides qué problema merece la pena resolver y qué se construye primero.  
**📦 Al terminar tendrás:** Una propuesta de producto clara y acotada, lista para revisar con el cliente · **⏱** 1 sesión

`DESCUBRIR [01]·02·03·04 │ DISEÑAR 05·06 │ PLANIFICAR 07·08 │ CONSTRUIR 09·10·11·12·13 │ CALIDAD 14·15 │ ENTREGAR 16·17·18`

> 🧭 Hoy **no** hay tecnologías, ni base de datos ni código. Solo problema, personas y valor.

**Proyecto:** DinoReto · **Alumno:** Antonio Jesús Carrasco Prieto · **Modalidad:** Individual

## 1. El problema
🧭 Describe la situación real, no la app. *Mal:* «una web de reservas». *Bien:* «el profesorado reserva aulas en una hoja de conserjería; hay dobles reservas y nadie sabe qué está libre sin ir a mirar».

- **Qué pasa hoy:** Hay juegos educativos para niños, pero muchos acaban pareciendo ejercicios de clase y no consiguen mantener su interés. Creo que faltan juegos en los que aprender forme parte de la diversión y el niño pueda ver su progreso.
- **Cómo se resuelve ahora (y por qué falla):** Los niños utilizan aplicaciones educativas para practicar y videojuegos para entretenerse, pero muchas veces ambas cosas están separadas. No siempre encuentran una experiencia que combine aprendizaje, diversión y progreso.
- **Por qué merece la pena mejorarlo:** Si el aprendizaje se integra dentro del juego, el niño puede tener más ganas de seguir jugando y practicar contenidos sin sentir que está haciendo deberes.

## 2. Los usuarios

> 💡 **Ejemplo ReservAula:** Profesorado · «Nunca sé si el aula está libre» · Reservar en un minuto sin ir a conserjería.

| Usuario / perfil | Qué le duele hoy | Qué quiere conseguir |
|---|---|---|
| Niño/a de 8 a 12 años | Busca juegos divertidos en los que también pueda aprender y ver sus avances. | Jugar, aprender y conseguir recompensas para mejorar su refugio. |
| Padre, madre o tutor | Busca una actividad de ocio segura que también tenga valor educativo. | Que el menor aprenda mientras se divierte. |
| Administrador | Necesita comprobar que los juegos funcionen antes de ponerlos a disposición de los niños. | Probar los juegos y controlar cuáles están visibles. |

Los padres o tutores son beneficiarios indirectos del producto. No tendrán un perfil ni funciones propias en el MVP.

## 3. La propuesta de valor
🧭 Plantilla: *Una aplicación web para* [usuario] *que le permita* [acción] *y así* [resultado].

> 💡 **Ejemplo ReservAula:** Una aplicación web para el profesorado que le permita reservar aulas por franjas y así acabar con las dobles reservas.

> Una aplicación web para niños de 8 a 12 años que les permita aprender y divertirse mediante minijuegos y pruebas educativas, ganar monedas y utilizarlas para construir y mejorar su propio refugio de dinosaurios.

## 4. El producto mínimo viable: qué entra y qué no
🧭 El producto mínimo viable es la versión **más pequeña que ya resuelve el problema principal**. Pon entre 3 y 5 capacidades.

> 💡 **Ejemplo ReservAula:** Entra: ver la semana de un aula, reservar una franja y cancelar mi reserva. Fuera: avisos por correo y app de móvil.

| # | Capacidad del producto mínimo viable | Usuario | Qué necesidad resuelve |
|---|---|---|---|
| 1 | Acceso, perfil y guardado del progreso | Niño/a | Crear una cuenta, consultar sus avances y conservarlos entre sesiones. |
| 2 | Minijuegos y pruebas educativas | Niño/a | Divertirse y aprender mediante retos de distintas asignaturas y formatos. |
| 3 | Monedas y recompensas | Niño/a | Obtener monedas jugando y consultar las disponibles. |
| 4 | Refugio de dinosaurios | Niño/a | Utilizar las monedas para construir y mejorar el refugio, viendo su evolución. |
| 5 | Control de disponibilidad y prueba de juegos | Administrador | Comprobar el funcionamiento de los juegos y decidir cuáles están disponibles para los usuarios. |

**Fuera del producto mínimo viable (al menos 2):**
- Un catálogo amplio de juegos y pruebas educativas adicionales.
- Funciones sociales, como visitar refugios de otros usuarios, valorarlos o enviar regalos.
- Valoraciones de juegos y minijuegos.
- Logros por rangos (bronce, plata, oro y diamante), como posible ampliación del sistema básico de logros.

La selección de juegos concretos y las reglas de las recompensas podrán definirse más adelante. Las capacidades de perfil y administración se concretaron durante la fase 02; quedan recogidas aquí para mantener la coherencia entre las fichas.

## 5. Boceto
🧭 Haz una foto de un dibujo a mano de la pantalla principal y guárdala en `docs/01-boceto.jpg`. No se evalúa la estética.

> 💡 **Ejemplo ReservAula:** Foto de un folio con la semana del aula dibujada como una tabla: días en columnas y horas en filas.

La pantalla principal tendrá un menú desde el que se puede acceder a Jugar, Mi refugio y Mi perfil. Dentro de Jugar se podrá elegir entre minijuegos y pruebas educativas. El boceto a mano debe guardarse como `docs/01-boceto.jpg`.

<!-- Pendiente de incorporar la foto del boceto a mano. Descomentar la imagen al añadir el archivo:
![Boceto](01-boceto.jpg)
-->

## 6. Supuestos y dudas para el cliente

> 💡 **Ejemplo ReservAula:** «¿Se puede reservar con más de un mes de antelación?»

- **Estoy suponiendo que…** Los niños estarán más motivados si pueden aprender mediante retos variados y ver cómo evoluciona su refugio. Los padres o tutores valorarán que la aplicación combine ocio y aprendizaje.
- **Necesito preguntar al cliente…** Qué asignaturas y contenidos conviene priorizar y qué formatos de pruebas educativas serían adecuados para la edad de los usuarios.

### Pitch (60-90 segundos)

DinoReto surge porque creo que faltan juegos educativos que de verdad motiven a los niños a aprender. Muchas aplicaciones educativas terminan pareciendo ejercicios de clase, mientras que los videojuegos suelen centrarse únicamente en entretener.

Mi propuesta está dirigida a niños de entre 8 y 12 años. La idea es combinar minijuegos y pruebas educativas de distintas asignaturas con un refugio de dinosaurios que puedan construir y mejorar. Al jugar, los niños conseguirán monedas y las podrán utilizar en su refugio, de manera que vean cómo van progresando.

En la primera versión podrán registrarse, acceder a las actividades, consultar su perfil y conservar el progreso. También habrá una administración sencilla para probar juegos y decidir cuáles están disponibles. Así puedo ampliar los contenidos más adelante sin cambiar la idea principal.

De momento dejo fuera las funciones sociales, las valoraciones de juegos y un catálogo demasiado grande, para centrarme en que la primera versión funcione bien.

## ✅ Hecho cuando
- [x] Explico el problema sin hablar de tecnología.
- [x] Cada capacidad del producto mínimo viable resuelve una necesidad de un usuario de la tabla.
- [x] He dejado fuera al menos 2 cosas, a propósito.
- [x] He preparado un pitch de 60-90 segundos: problema → usuarios → propuesta → producto mínimo viable → qué queda fuera.

## 🗣 Compruébalo
Si has hecho bien esta fase, puedes explicarle a alguien que no conoce tu idea, en un minuto: **qué problema resuelves, para quién, y por qué tu producto mínimo viable tiene esas funciones y no otras.**

---
**Revisión del cliente/profesor:** ☐ Validada · ☐ Validada con cambios · ☐ Replantear
Cambios pedidos:
