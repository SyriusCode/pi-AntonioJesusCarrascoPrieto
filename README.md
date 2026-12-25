# DinoReto

> Aprende y diviértete superando retos y construyendo tu propio refugio de dinosaurios.

**🌐 Demo:** Pendiente de publicación · **Versión:** Sin publicar · **Estado:** En desarrollo

## Qué problema resuelve

DinoReto busca motivar el aprendizaje de los niños de entre 8 y 12 años mediante minijuegos y pruebas educativas, utilizando las recompensas para construir y mejorar un refugio de dinosaurios.

## Funcionalidades

- [x] Esqueleto funcional conectado a la base de datos.
- [ ] Registro e inicio de sesión.
- [ ] Perfil y guardado del progreso.
- [ ] Minijuegos y pruebas educativas.
- [ ] Sistema de monedas y recompensas.
- [ ] Construcción y mejoras del refugio.
- [ ] Administración de actividades.

## Tecnologías

| Parte | Tecnología |
|---|---|
| Cliente | HTML, CSS y JavaScript |
| Servidor / API | Node.js y Express |
| Base de datos | MariaDB |
| Despliegue | Pendiente |

## Instalación en local

1. Tener instalado Node.js, npm y MariaDB.
2. Clonar el repositorio:

   ```bash
   git clone https://github.com/SyriusCode/pi-AntonioJesusCarrascoPrieto.git
   cd pi-AntonioJesusCarrascoPrieto
   ```

3. Copiar `.env.example` como `.env` y configurar los valores.
4. Ejecutar `database/schema.sql` y `database/seed.sql` sobre una base de datos vacía.
5. Instalar las dependencias:

   ```bash
   npm ci
   ```

6. Iniciar el servidor:

   ```bash
   npm start
   ```

7. Acceder a http://localhost:3000.

## Variables de entorno

| Variable | Para qué sirve | Ejemplo |
|---|---|---|
| PORT | Puerto del servidor | 3000 |
| DB_HOST | Dirección de la base de datos | 127.0.0.1 |
| DB_PORT | Puerto de MariaDB | 3306 |
| DB_USER | Usuario de la base de datos | tu_usuario |
| DB_PASSWORD | Contraseña de la base de datos | |
| DB_NAME | Nombre de la base de datos | dinoreto |

## Estructura del proyecto

```text
database/  # Scripts SQL
docs/      # Documentación del proyecto
public/    # Frontend
src/       # Backend
```

## Documentación

- [Proceso del proyecto](docs/00-como-funciona.md)
- [Guía de usuario](docs/guia-usuario.md)
- [Trazabilidad](docs/TRAZABILIDAD.md)
- Tablero: pendiente.

## Problemas conocidos

- La aplicación se encuentra en una fase inicial.
- El diseño definitivo y la autenticación están pendientes.
- El despliegue todavía no se ha realizado.

## Autoría

Antonio Jesús Carrasco Prieto · 2.º DAW · Proyecto Intermodular · CIFP La Laboral · Curso 2026/27