-- DinoReto - Fase 05. Modelo inicial para MariaDB / MySQL.
-- Ejecutar sobre una base vacía. No elimina tablas ni datos existentes.
CREATE DATABASE IF NOT EXISTS dinoreto
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
USE dinoreto;

CREATE TABLE usuario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_usuario VARCHAR(40) NOT NULL UNIQUE,
    correo VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    rol VARCHAR(10) NOT NULL DEFAULT 'USUARIO',
    monedas INT NOT NULL DEFAULT 0,
    creado_en DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT ck_usuario_rol CHECK (rol IN ('USUARIO', 'ADMIN')),
    CONSTRAINT ck_usuario_monedas CHECK (monedas >= 0)
) ENGINE=InnoDB;

CREATE TABLE actividad (
    id INT AUTO_INCREMENT PRIMARY KEY,
    codigo VARCHAR(60) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(300) NOT NULL,
    tipo VARCHAR(20) NOT NULL,
    asignatura VARCHAR(60),
    imagen VARCHAR(255),
    visible TINYINT NOT NULL DEFAULT 0,
    CONSTRAINT ck_actividad_tipo CHECK (tipo IN ('MINIJUEGO', 'PRUEBA_EDUCATIVA')),
    CONSTRAINT ck_actividad_visible CHECK (visible IN (0, 1))
) ENGINE=InnoDB;

-- Solo se registran partidas finalizadas. El código identifica una partida
-- concreta y se reutiliza en reintentos para no conceder dos recompensas.
CREATE TABLE partida (
    id INT AUTO_INCREMENT PRIMARY KEY,
    codigo_partida VARCHAR(36) NOT NULL UNIQUE,
    usuario_id INT NOT NULL,
    actividad_id INT NOT NULL,
    resultado VARCHAR(20) NOT NULL,
    monedas_obtenidas INT NOT NULL DEFAULT 0,
    experiencia_obtenida INT NOT NULL DEFAULT 0,
    finalizada_en DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_partida_usuario FOREIGN KEY (usuario_id) REFERENCES usuario(id),
    CONSTRAINT fk_partida_actividad FOREIGN KEY (actividad_id) REFERENCES actividad(id),
    CONSTRAINT ck_partida_resultado CHECK (resultado IN ('SUPERADA', 'NO_SUPERADA')),
    CONSTRAINT ck_partida_monedas CHECK (monedas_obtenidas >= 0),
    CONSTRAINT ck_partida_exp CHECK (experiencia_obtenida >= 0)
) ENGINE=InnoDB;

-- Catálogo de umbrales de experiencia: no se almacena el nivel del usuario
-- por duplicado, sino que se calcula a partir de su experiencia acumulada.
CREATE TABLE nivel_experiencia (
    nivel INT PRIMARY KEY,
    experiencia_minima INT NOT NULL UNIQUE,
    CONSTRAINT ck_nivel_exp_nivel CHECK (nivel >= 1),
    CONSTRAINT ck_nivel_exp_minima CHECK (experiencia_minima >= 0)
) ENGINE=InnoDB;

CREATE TABLE refugio (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL UNIQUE,
    CONSTRAINT fk_refugio_usuario FOREIGN KEY (usuario_id) REFERENCES usuario(id)
) ENGINE=InnoDB;

CREATE TABLE elemento_refugio (
    id INT AUTO_INCREMENT PRIMARY KEY,
    codigo VARCHAR(60) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(300) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE nivel_elemento (
    elemento_id INT NOT NULL,
    nivel INT NOT NULL,
    coste INT NOT NULL,
    imagen VARCHAR(255) NOT NULL,
    PRIMARY KEY (elemento_id, nivel),
    CONSTRAINT fk_nivel_elemento FOREIGN KEY (elemento_id) REFERENCES elemento_refugio(id),
    CONSTRAINT ck_nivel_elemento_nivel CHECK (nivel >= 1),
    CONSTRAINT ck_nivel_elemento_coste CHECK (coste >= 0)
) ENGINE=InnoDB;

-- Una construcción de cada tipo por refugio en este modelo inicial.
-- Si no existe fila, el elemento todavía no se ha construido.
CREATE TABLE refugio_elemento (
    refugio_id INT NOT NULL,
    elemento_id INT NOT NULL,
    nivel INT NOT NULL,
    PRIMARY KEY (refugio_id, elemento_id),
    CONSTRAINT fk_re_refugio FOREIGN KEY (refugio_id) REFERENCES refugio(id),
    CONSTRAINT fk_re_nivel FOREIGN KEY (elemento_id, nivel)
        REFERENCES nivel_elemento(elemento_id, nivel)
) ENGINE=InnoDB;

-- Historial de compras/mejoras: coste realmente pagado en ese momento.
-- Permite consultar las monedas gastadas sin depender del precio actual.
CREATE TABLE mejora_refugio (
    id INT AUTO_INCREMENT PRIMARY KEY,
    refugio_id INT NOT NULL,
    elemento_id INT NOT NULL,
    nivel INT NOT NULL,
    coste_pagado INT NOT NULL,
    realizada_en DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (refugio_id, elemento_id, nivel),
    CONSTRAINT fk_mejora_refugio FOREIGN KEY (refugio_id) REFERENCES refugio(id),
    CONSTRAINT fk_mejora_nivel FOREIGN KEY (elemento_id, nivel)
        REFERENCES nivel_elemento(elemento_id, nivel),
    CONSTRAINT ck_mejora_coste CHECK (coste_pagado >= 0)
) ENGINE=InnoDB;

CREATE TABLE logro (
    id INT AUTO_INCREMENT PRIMARY KEY,
    codigo VARCHAR(60) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(300) NOT NULL,
    imagen VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE usuario_logro (
    usuario_id INT NOT NULL,
    logro_id INT NOT NULL,
    conseguido_en DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (usuario_id, logro_id),
    CONSTRAINT fk_ul_usuario FOREIGN KEY (usuario_id) REFERENCES usuario(id),
    CONSTRAINT fk_ul_logro FOREIGN KEY (logro_id) REFERENCES logro(id)
) ENGINE=InnoDB;

-- IMPORTANTE: las operaciones de juego y construcción se implementarán
-- en el servidor dentro de transacciones. El CHECK de saldo es una barrera,
-- no sustituye la comprobación de permisos, propiedad y saldo.
