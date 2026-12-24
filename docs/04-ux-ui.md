# Fase 04 · Experiencia de usuario y prototipo

> 🔤 **Códigos que verás:** **HU-01** = historia de usuario 1 (y así sucesivamente)

**🎭 Hoy eres** **Diseñador/a de experiencia de usuario**: diseña cómo usará la persona el producto para conseguir su objetivo sin esfuerzo.  
**📦 Al terminar tendrás:** Flujos, wireframes y un prototipo navegable probado con una persona real · **⏱** 1-2 sesiones

`DESCUBRIR 01·02·03·[04] │ DISEÑAR 05·06 │ PLANIFICAR 07·08 │ CONSTRUIR 09·10·11·12·13 │ CALIDAD 14·15 │ ENTREGAR 16·17·18`

**Partes de:** las historias de la [fase 03](03-historias.md). Cada pantalla existe porque ayuda a cumplir una historia.

## 1. Recorridos esenciales
🧭 Elige las 2-3 historias más importantes y escribe los pasos que sigue el usuario. *Ejemplo:* `Entrar → Elegir aula → Ver semana → Pulsar franja libre → Confirmar → Ver «Reserva hecha»`

| Historia | Recorrido (pasos) |
|---|---|
| HU-01, HU-02 | Acceder → Registrar cuenta o iniciar sesión → Si los datos son correctos, entrar al menú principal → Mi perfil → Consultar el progreso. Si las credenciales son incorrectas, mostrar un error y permitir reintentar. |
| HU-03, HU-04, HU-07 | Inicio → Jugar → Elegir Minijuegos o Pruebas educativas → Seleccionar actividad disponible → Jugar → Finalizar → Recibir las monedas que correspondan y guardar el progreso. |
| HU-05, HU-06, HU-07 | Inicio → Mi refugio → Consultar monedas y mejoras → Seleccionar una mejora → Confirmar → Comprobar saldo → Si hay monedas suficientes, realizar la mejora, actualizar el saldo y guardar los cambios; si no, mostrar un aviso. |

**Recorrido adicional (administrador, HU-08):** Iniciar sesión con permisos de administrador → Administración → Seleccionar un juego → Probarlo → Mostrarlo u ocultarlo.

![Flujo principal de DinoReto](04-flujo.png)

## 2. Inventario de pantallas

> 💡 **Ejemplo ReservAula:** Semana del aula · Ver franjas libres y ocupadas, y reservar · HU-01, HU-02

| Pantalla | Para qué sirve | Historias |
|---|---|---|
| Registro | Crear una cuenta con usuario, correo y contraseña. | HU-01 |
| Inicio de sesión | Acceder con usuario y contraseña. | HU-01 |
| Inicio / menú principal | Acceder a Jugar, Mi refugio y Mi perfil. | HU-02, HU-03, HU-06 |
| Actividades | Elegir entre minijuegos y pruebas educativas. | HU-03 |
| Jugar / catálogo | Consultar las actividades disponibles e iniciar una. | HU-03 |
| Juego / prueba educativa | Realizar la actividad, ver su resultado, recibir monedas cuando corresponda y guardar el avance. | HU-03, HU-04, HU-07 |
| Mi refugio | Ver el refugio, consultar el saldo y realizar construcciones o mejoras. | HU-05, HU-06, HU-07 |
| Mi perfil | Consultar nivel, experiencia, pruebas, monedas, logros y estadísticas. | HU-02, HU-05 |
| Administración | Probar juegos y controlar su visibilidad. | HU-08 |

## 3. Wireframes
🧭 En papel, Penpot o Figma. Estructura y contenido, sin colores. Guárdalos en `docs/04-*.png`.

> 💡 **Ejemplo ReservAula:** Wireframe de «Semana del aula»: nombre del aula arriba, tabla de días y franjas, botón «Reservar».

He realizado cuatro wireframes en Figma. Muestran la estructura de las pantallas, sin definir todavía el aspecto definitivo.

### Inicio
![Wireframe de Inicio](04-inicio.png)

### Actividades
![Wireframe de Actividades](04-actividades.png)

### Jugar
![Wireframe del catálogo de juegos](04-jugar.png)

### Mi refugio
![Wireframe de Mi refugio](04-refugio.png)

El menú principal tiene tres accesos: Jugar, Mi refugio y Mi perfil. Desde Jugar se abre la selección de categorías y después el catálogo. En el refugio, la mayor parte de la pantalla se utiliza para la representación visual y el panel lateral muestra las mejoras disponibles.

## 4. Los estados que siempre se olvidan
🧭 Para cada pantalla importante, piensa qué ve el usuario cuando: **no hay datos** · **algo falla** · **está cargando** · **ha salido bien** · **no tiene permiso**.

> 💡 **Ejemplo ReservAula:** Mis reservas · No hay datos · «Todavía no tienes reservas. Ve a Aulas para hacer la primera.»

| Pantalla | Estado | Qué ve el usuario |
|---|---|---|
| Registro / Inicio de sesión | Error | Mensaje al introducir datos incorrectos o dejar campos obligatorios vacíos, con posibilidad de corregirlos. |
| Inicio de sesión | Éxito | Acceso al menú principal. |
| Actividades / Jugar | Sin datos | «No hay actividades disponibles» y opción de volver a las categorías. |
| Actividades / Jugar | Cargando | Indicador mientras se carga el catálogo o la actividad. |
| Juego / prueba | Éxito | Resultado y monedas obtenidas, si se cumplen las condiciones de recompensa. |
| Juego / prueba | Error | Aviso si no se puede finalizar o guardar la actividad, con opción de reintentar. |
| Mi refugio | Confirmación | Mostrar el coste y pedir confirmación antes de gastar monedas. |
| Mi refugio | Saldo insuficiente | Avisar de que no hay monedas suficientes y no realizar la mejora. |
| Mi refugio | Éxito | Mostrar el cambio en el refugio y actualizar las monedas disponibles. |
| Mi perfil | Sin datos | Mostrar los valores iniciales y avisar si todavía no hay logros o partidas. |
| Mi perfil | Cargando | Indicador mientras se recupera el progreso guardado. |
| Administración | Sin permisos | Denegar el acceso al usuario normal. |
| Administración | Éxito o error | Mostrar el estado actualizado de visibilidad o avisar si no se ha podido modificar. |

## 5. Prototipo navegable
🧭 Une las pantallas para que se pueda **hacer clic** en los recorridos del paso 1.

> 💡 **Ejemplo ReservAula:** Al pulsar una franja libre se abre la pantalla «Confirmar reserva».

**Herramienta:** Lovable. El prototipo se basa en los wireframes realizados en Figma. Permite navegar por las pantallas principales y simular algunas acciones para revisar el diseño antes del desarrollo definitivo. Los datos y recompensas que aparecen son de demostración.

**Enlace al prototipo:** [DinoReto](https://screenshot-to-pixel-playground-380.lovable.app)

## 6. Prueba con una persona (10 min)
🧭 Dale una tarea («reserva el aula 204 el jueves a 3.ª hora») y **observa sin ayudar**. Anota dónde duda.

> 💡 **Ejemplo ReservAula:** Le pedí reservar el 204 el jueves · Buscaba la fecha y no la encontraba · Pongo un selector de fecha visible.

| Qué le pedí | Dónde dudó o se equivocó | Qué cambio |
|---|---|---|
| Acceder al catálogo y seleccionar un juego. | En la revisión preliminar se pudo recorrer el catálogo; los nombres y descripciones eran demasiado genéricos. | Dar a los juegos nombres y descripciones que los identifiquen cuando estén definidos. |
| Acceder al refugio y localizar una mejora. | Se localizó el panel de mejoras; no se comprobó la compra ni el cambio del refugio. | Comprobar la confirmación de compra, el coste y la actualización visual. |
| Consultar las monedas disponibles. | El saldo se localizó en la cabecera de las pantallas revisadas. | Mantener el saldo visible y comprobar que se actualiza al conseguir o gastar monedas. |
| Acceder al perfil y consultar el progreso. | La información se localizó en la pantalla del perfil. | Comprobar que los datos de progreso y los logros se entienden. |

La tabla recoge la revisión preliminar realizada anteriormente sobre la navegación del prototipo. No consta una prueba documentada con una persona real ni que se haya aplicado una mejora después de observarla; quedan pendientes de confirmar. Tampoco se verificaron las compras, el guardado real del progreso ni todas las interacciones dinámicas.

### Cambios detectados durante el diseño

He separado la selección del tipo de actividad del catálogo de juegos y pruebas educativas para facilitar la navegación. No se modifica la funcionalidad de las historias, solo la distribución de las pantallas. La confirmación de mejoras del refugio es una decisión de diseño para evitar compras accidentales, incluida en los criterios de aceptación de HU-06; queda pendiente la validación del cambio.

## ✅ Hecho cuando
- [x] Cada pantalla está ligada a una historia, y cada historia importante tiene su recorrido.
- [x] Los estados de error y vacío están pensados.
- [ ] Una persona ha completado los recorridos y he aplicado al menos una mejora.
- [ ] Imágenes y enlace subidos al repositorio.

## 🗣 Compruébalo
Deberías poder explicar **la diferencia entre experiencia de usuario e interfaz de usuario** y **qué cambiaste después de ver a alguien usar tu prototipo.**

---
**Revisión del cliente/profesor:** ☐ Validada · ☐ Validada con cambios · ☐ Replantear
Cambios pedidos:
