# Fase 06 · Arquitectura y esqueleto online

> 🔤 **Códigos que verás:** **HU-01** = historia de usuario 1 (y así sucesivamente)

**🎭 Hoy eres** **Arquitecto/a de software + DevOps**: decide las piezas, las tecnologías y cómo llega la app a internet.  
**📦 Al terminar tendrás:** Tu arquitectura **y un esqueleto de la app funcionando en una URL pública** · **⏱** 2 sesiones

`DESCUBRIR 01·02·03·04 │ DISEÑAR 05·[06] │ PLANIFICAR 07·08 │ CONSTRUIR 09·10·11·12·13 │ CALIDAD 14·15 │ ENTREGAR 16·17·18`

**Partes de:** [requisitos no funcionales (02)](02-requisitos.md),
[pantallas (04)](04-ux-ui.md) y
[modelo de datos (05)](05-datos.md).

## 1. Piezas y responsabilidades

> 💡 **Ejemplo ReservAula:** Servidor / API · Aplica las reglas de negocio y responde en JSON · PHP con Laravel

| Componente | De qué se encarga | Tecnología |
|---|---|---|
| Cliente (navegador) | Mostrar las pantallas, permitir jugar e interactuar con el refugio y consultar el progreso. | HTML, CSS y JavaScript |
| Servidor / API | Gestionar las cuentas, comprobar los permisos, aplicar las reglas de negocio y guardar el progreso. | Node.js y Express |
| Base de datos | Almacenar los usuarios, las actividades, las partidas, las monedas, los refugios y los logros. | MariaDB |
| Despliegue / hosting | Alojar la aplicación y la base de datos para permitir el acceso desde internet. | Pendiente de elegir proveedor |

## 2. Decisiones técnicas (con motivo)
🧭 Una decisión sin motivo no se puede defender ante el tribunal. Usa tus requisitos no funcionales y lo que sabes hacer.

> 💡 **Ejemplo ReservAula:** Base de datos MySQL · Las reservas son datos muy relacionados entre sí · MongoDB: no encaja con tantas relaciones

| Decisión | Por qué | Alternativa descartada y por qué |
|---|---|---|
| HTML, CSS y JavaScript | Son tecnologías que conozco y me permiten desarrollar una interfaz adaptable a diferentes dispositivos y crear minijuegos interactivos. | React: añadiría una dificultad de aprendizaje que no considero necesaria para esta primera versión. |
| Node.js y Express | Me permiten utilizar JavaScript tanto en el frontend como en el backend y desarrollar una API para comunicar ambas partes. | Java con Spring Boot: prefiero trabajar con un mismo lenguaje de programación en ambas partes. |
| MariaDB | Los datos del proyecto están relacionados entre sí y necesito controlar su integridad mediante claves y restricciones. | MongoDB: considero que una base de datos relacional encaja mejor con el modelo definido. |
| Arquitectura cliente-servidor con una API REST | Permite separar la interfaz de la lógica del servidor y centralizar las reglas de negocio y los permisos. | Microservicios: añadirían una complejidad innecesaria para un proyecto individual de este tamaño. |

## 3. Cómo se comunican: endpoints principales

> 💡 **Ejemplo ReservAula:** POST · `/api/reservas` · Crear una reserva · HU-02

| Método | Ruta | Para qué | Historia |
|---|---|---|---|
| POST | `/api/auth/registro` | Registrar una nueva cuenta. | HU-01 |
| POST | `/api/auth/login` | Iniciar sesión. | HU-01 |
| GET | `/api/perfil` | Consultar el perfil y las estadísticas del usuario. | HU-02 |
| GET | `/api/actividades` | Consultar los minijuegos y pruebas educativas disponibles. | HU-03 |
| GET | `/api/actividades/:id` | Consultar y acceder a una actividad concreta. | HU-03, HU-08 |
| POST | `/api/partidas` | Registrar el resultado de una partida, calcular las recompensas y guardar el progreso. | HU-04, HU-07 |
| GET | `/api/monedas` | Consultar el saldo de monedas del usuario. | HU-05 |
| GET | `/api/refugio` | Consultar el refugio, sus construcciones y las mejoras disponibles. | HU-06 |
| POST | `/api/refugio/mejoras` | Construir o mejorar un elemento del refugio y actualizar el saldo. | HU-06, HU-07 |
| GET | `/api/admin/actividades` | Consultar todas las actividades, incluidas las ocultas. | HU-08 |
| PATCH | `/api/admin/actividades/:id/visibilidad` | Mostrar u ocultar una actividad. | HU-08 |

## 4. Diagrama
🧭 Cajas y flechas: navegador → API → base de datos, y dónde se despliega cada pieza. Guárdalo en `docs/06-arquitectura.png`.

> 💡 **Ejemplo ReservAula:** Navegador → API en el hosting → base de datos MySQL en el mismo hosting.

![Arquitectura](06-arquitectura.png)

DinoReto utilizará una arquitectura cliente-servidor. El navegador se comunicará con el servidor mediante una API REST. El servidor aplicará las reglas de negocio y realizará las consultas necesarias a MariaDB.
La base de datos no será accesible directamente desde el navegador. El proveedor de alojamiento queda pendiente de conectar

## 5. Esqueleto andante (walking skeleton) 🚀
🧭 Es lo más importante de la fase: **la versión más fina posible que atraviesa todas las piezas y está online**. Por ejemplo, una página que llama a `GET /api/...` y muestra datos reales de tu base de datos.

Para comprobar el funcionamiento de la aquitectura, crearé una página básica que consulte las actividades disponibles mediante el endpoint `GET /api/actividades`.

El servidor recuperará los datos de MariaDB y los devolverá al navegador en formato JSON para mostrarlos en pantalla.

- [ ] Estructura de carpetas creada y subida a Git.
- [x] El cliente llama a un endpoint y el endpoint lee de la base de datos.
- [ ] Publicado en internet. **URL:**
- [x] `.env.example` con los nombres de las variables. **Ninguna contraseña real en el repositorio.**
- [x] El README explica cómo arrancarlo en local (mínimo).

## ✅ Hecho cuando
- [ ] Cada componente tiene una responsabilidad clara.
- [ ] Cada tecnología elegida tiene un motivo.
- [ ] Hay una URL pública donde se ven datos de la base de datos.
- [ ] No he añadido piezas que el producto mínimo viable no necesita (microservicios, colas, etc.).

## 🗣 Compruébalo
Abre tu URL y explica **por dónde viaja la petición** desde que se carga la página hasta que aparecen los datos.

---
**Revisión del profesor:** ☐ Validada · ☐ Validada con cambios · ☐ Replantear
Cambios pedidos:
