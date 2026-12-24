# Fase 03 · Historias de usuario

> 🔤 **Códigos que verás:** **RF-01** = requisito funcional 1 · **RN-01** = regla de negocio 1 · **HU-01** = historia de usuario 1 · **CA1** = criterio de aceptación 1 (y así sucesivamente)

**🎭 Hoy eres** **Product Owner**: representa al cliente ante el equipo y decide qué aporta más valor.  
**📦 Al terminar tendrás:** Las historias del producto mínimo viable con criterios de aceptación: la base de tu backlog · **⏱** 1-2 sesiones

`DESCUBRIR 01·02·[03]·04 │ DISEÑAR 05·06 │ PLANIFICAR 07·08 │ CONSTRUIR 09·10·11·12·13 │ CALIDAD 14·15 │ ENTREGAR 16·17·18`

**Partes de:** los requisitos funcionales y las reglas de negocio de la [fase 02](02-requisitos.md).

## 1. Escribe las historias
🧭 Formato: **Como** [usuario] **quiero** [acción] **para** [beneficio]. Una historia = algo que el usuario puede hacer y notar. Agrupa los requisitos funcionales que hablan de la misma necesidad.

## 2. Añade los criterios de aceptación
🧭 Formato: **Dado** [situación] **cuando** [acción] **entonces** [resultado observable]. Incluye **al menos un caso negativo** (qué pasa cuando algo no se permite). Son los que usarás para comprobar si la historia está terminada.

### HU-01 · Registro e inicio de sesión
**Como** usuario **quiero** registrarme e iniciar sesión **para** acceder a mi cuenta y conservar mi progreso.  
**Viene de:** RF-01 · RN-01 · **Depende de:** ninguna.

- [ ] **CA1** · Dado que no tengo cuenta, cuando introduzco un nombre de usuario, correo electrónico y contraseña válidos y confirmo el registro, entonces se crea mi cuenta.
- [ ] **CA2** · Dado que tengo una cuenta, cuando introduzco mi usuario y mi contraseña correctos, entonces accedo a ella.
- [ ] **CA3 (caso negativo)** · Dado que introduzco credenciales incorrectas, cuando intento iniciar sesión, entonces aparece un mensaje de error y no accedo a la cuenta.
- [ ] **CA4 (caso negativo)** · Dado un formulario de registro con algún dato obligatorio vacío, cuando intento registrarme, entonces no se crea la cuenta y se indica qué falta.

### HU-02 · Mi perfil
**Como** usuario **quiero** consultar mi perfil **para** conocer mi nivel, experiencia, juegos y pruebas realizados, monedas, logros y estadísticas.  
**Viene de:** RF-02, RF-03 · RN-01 · **Depende de:** HU-01.

- [ ] **CA1** · Dado que he iniciado sesión, cuando accedo a Mi perfil, entonces veo mi información personal de progreso.
- [ ] **CA2** · Dado que tengo progreso guardado, cuando consulto mi perfil, entonces veo mi nivel, experiencia, juegos y pruebas realizados, monedas disponibles, logros y estadísticas.
- [ ] **CA3 (caso negativo)** · Dado que he iniciado sesión con mi cuenta, cuando intento consultar el perfil privado de otra cuenta, entonces el acceso se deniega.

### HU-03 · Acceder a minijuegos y pruebas educativas
**Como** usuario **quiero** acceder a diferentes minijuegos y pruebas educativas **para** divertirme, aprender y progresar.  
**Viene de:** RF-04 · RN-04 · **Depende de:** HU-01.

- [ ] **CA1** · Dado que he iniciado sesión, cuando entro en Jugar, entonces puedo elegir entre Minijuegos y Pruebas educativas.
- [ ] **CA2** · Dado que hay actividades disponibles en una categoría, cuando selecciono una, entonces puedo iniciar esa actividad.
- [ ] **CA3 (caso negativo)** · Dado que un juego está oculto, cuando consulto el catálogo como jugador o intento acceder a dicho juego, entonces no aparece en el catálogo ni puedo iniciarlo.
- [ ] **CA4 (caso vacío)** · Dado que no hay actividades disponibles en una categoría, cuando accedo a ella, entonces se muestra un mensaje en lugar de una lista vacía sin explicación.

### HU-04 · Conseguir monedas
**Como** usuario **quiero** conseguir monedas al completar juegos y pruebas **para** mejorar mi refugio.  
**Viene de:** RF-05, RF-08 · RN-03 · **Depende de:** HU-03.

- [ ] **CA1** · Dado un juego o prueba que concede recompensas, cuando lo completo cumpliendo sus condiciones, entonces recibo las monedas correspondientes.
- [ ] **CA2** · Dado que obtengo monedas al jugar, cuando consulto mi saldo, entonces veo el saldo anterior más las monedas obtenidas.
- [ ] **CA3** · Dado que he recibido monedas y vuelvo a iniciar sesión, cuando consulto el saldo, entonces la recompensa sigue reflejada.
- [ ] **CA4 (caso negativo)** · Dado que una actividad no cumple las condiciones definidas para obtener recompensa, cuando termina, entonces no se añaden monedas que no correspondan.

### HU-05 · Consultar monedas
**Como** usuario **quiero** consultar mis monedas disponibles **para** saber cuánto puedo gastar.  
**Viene de:** RF-06 · RN-01, RN-03 · **Depende de:** HU-01.

- [ ] **CA1** · Dado que he iniciado sesión, cuando consulto mi saldo, entonces veo las monedas disponibles de mi cuenta.
- [ ] **CA2** · Dado que he ganado o gastado monedas, cuando consulto el saldo, entonces veo el valor actualizado.
- [ ] **CA3 (caso negativo)** · Dado que no he iniciado sesión, cuando intento consultar el saldo privado de una cuenta, entonces no puedo acceder a él.
- [ ] **CA4 (caso vacío)** · Dado que no tengo monedas, cuando consulto el saldo, entonces aparece 0.

### HU-06 · Construir y mejorar el refugio
**Como** usuario **quiero** utilizar mis monedas para construir y mejorar mi refugio **para** ver cómo progresa.  
**Viene de:** RF-07, RF-08 · RN-02, RN-03 · **Depende de:** HU-05.

- [ ] **CA1** · Dado que accedo a Mi refugio, cuando consulto las construcciones y mejoras disponibles, entonces veo sus costes.
- [ ] **CA2** · Dado que tengo monedas suficientes, cuando confirmo una construcción o mejora disponible, entonces cambia el estado del refugio y se descuenta el coste de mi saldo.
- [ ] **CA3 (caso negativo)** · Dado que no tengo monedas suficientes, cuando intento confirmar una mejora, entonces no se realiza y mi saldo y refugio permanecen sin cambios.
- [ ] **CA4 (cancelación)** · Dado que he seleccionado una mejora, cuando cancelo la confirmación, entonces no se gasta ninguna moneda ni se modifica el refugio.

### HU-07 · Guardado automático
**Como** usuario **quiero** que mi progreso se guarde automáticamente **para** no perder mis avances al volver a jugar.  
**Viene de:** RF-08 · RN-01, RN-03 · **Depende de:** HU-01.

- [ ] **CA1** · Dado que he terminado una partida con mi cuenta, cuando vuelvo a acceder a ella, entonces veo el progreso de esa partida guardado.
- [ ] **CA2** · Dado que he conseguido monedas, cuando cierro sesión y vuelvo a entrar, entonces conservo el saldo actualizado.
- [ ] **CA3** · Dado que he realizado una mejora del refugio, cuando vuelvo a acceder a mi cuenta, entonces la mejora y su coste quedan reflejados.
- [ ] **CA4 (caso negativo)** · Dado que existen dos cuentas con progresos diferentes, cuando cambio de cuenta, entonces no se mezclan sus progresos.

Los guardados de partidas, recompensas y mejoras se comprobarán cuando estén disponibles las historias HU-03, HU-04 y HU-06.

### HU-08 · Administración de juegos
**Como** administrador **quiero** probar los juegos y controlar su visibilidad **para** decidir cuáles están disponibles para los jugadores.  
**Viene de:** RF-09, RF-10 · RN-04 · **Depende de:** HU-01, HU-03.

- [ ] **CA1** · Dado que he iniciado sesión como administrador, cuando accedo a la administración, entonces veo los juegos incorporados y su estado de visibilidad.
- [ ] **CA2** · Dado un juego incorporado, visible u oculto, cuando lo selecciono para probarlo como administrador, entonces puedo iniciarlo.
- [ ] **CA3** · Dado un juego oculto, cuando lo marco como visible, entonces aparece disponible para los jugadores.
- [ ] **CA4** · Dado un juego visible, cuando lo marco como oculto, entonces deja de aparecer y de estar accesible para los jugadores.
- [ ] **CA5 (caso negativo)** · Dado que he iniciado sesión como jugador, cuando intento acceder a la administración o cambiar la visibilidad de un juego, entonces se deniega la acción.

Los juegos se programarán e incorporarán desde fuera de la aplicación. La administración no incluye crearlos ni editarlos.

## 3. Revisa el tamaño
🧭 Si una historia no cabe en una semana de trabajo o tiene más de 5-6 criterios, divídela. Pregúntate: «¿puedo entregar una parte útil antes?».

> 💡 **Ejemplo ReservAula:** «Gestionar reservas» era demasiado grande. La dividimos en HU-02 Reservar y HU-03 Cancelar.

He agrupado la consulta del perfil con los datos que muestra y he separado la obtención de monedas, la consulta del saldo, las mejoras del refugio y el guardado. Así se pueden comprobar por separado. Mantengo ocho historias; revisaré su tamaño cuando se planifique el trabajo, sin estimar todavía horas ni sprints. Los criterios que dependen de cantidades de recompensa, experiencia o costes se concretarán cuando se definan esas reglas. Se añade una confirmación antes de realizar mejoras, como decisión UX de la fase 04 pendiente de validar, y se contemplan los mensajes ante catálogos vacíos.

## ✅ Hecho cuando
- [x] Todos los requisitos funcionales están cubiertos por alguna historia (anótalo en [`TRAZABILIDAD.md`](TRAZABILIDAD.md)).
- [x] Cada historia dice **para qué**, no solo qué.
- [x] Cada criterio se puede comprobar con un sí o un no.
- [x] Ninguna historia habla de tecnología («crear tabla», «hacer endpoint»).

## 🗣 Compruébalo
Elige una historia y explica **cómo sabrías, sin mirar el código, que está terminada.**

---
**Revisión del cliente/profesor:** ☐ Validada · ☐ Validada con cambios · ☐ Replantear
Cambios pedidos:
