-- blog_db.sql — versión corregida y funcional
-- Compatible con PHP 8.1+ y MariaDB 10.4+

--  Ventajas de esta versión:

--     ✅ Compatible con PHP 8.1+ (sin FILTER_SANITIZE_STRING, sin DATE DEFAULT CURRENT_TIMESTAMP() inválido).

--     ✅ Usa DATETIME con CURRENT_TIMESTAMP, que sí es válido.

--     ✅ Incluye los PRIMARY KEY y AUTO_INCREMENT.

--     ✅ Incluye los datos base para el admin (admin / password hash).

--     ✅ Lista para importar desde phpMyAdmin, Laragon, DBeaver o consola.

-- 💾 Cómo usarla:

--     Abre phpMyAdmin o Laragon.

--     Elimina la base de datos blog_db si ya está corrupta.

--     Crea una nueva base de datos vacía con el mismo nombre blog_db.

--     Ejecuta este script completo.

--     Tu app debe funcionar directamente

DROP DATABASE IF EXISTS blog_db;

CREATE DATABASE blog_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

USE blog_db;

-- Tabla: admin
CREATE TABLE `admin` (
    `id` INT(100) NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(20) NOT NULL,
    `password` VARCHAR(255) NOT NULL,
    PRIMARY KEY (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

INSERT INTO
    `admin` (`id`, `name`, `password`)
VALUES (
        1,
        'admin',
        '6216f8a75fd5bb3d5f22b6f9958cdede3fc086c2'
    );

-- Tabla: users
CREATE TABLE `users` (
    `id` INT(100) NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(20) NOT NULL,
    `email` VARCHAR(50) NOT NULL,
    `password` VARCHAR(255) NOT NULL,
    PRIMARY KEY (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

-- Tabla: posts
CREATE TABLE `posts` (
    `id` INT(100) NOT NULL AUTO_INCREMENT,
    `admin_id` INT(100) NOT NULL,
    `name` VARCHAR(100) NOT NULL,
    `title` VARCHAR(100) NOT NULL,
    `content` VARCHAR(10000) NOT NULL,
    `category` VARCHAR(50) NOT NULL,
    `image` VARCHAR(100) NOT NULL,
    `date` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    `status` VARCHAR(10) NOT NULL,
    PRIMARY KEY (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

-- Tabla: comments
CREATE TABLE `comments` (
    `id` INT(100) NOT NULL AUTO_INCREMENT,
    `post_id` INT(100) NOT NULL,
    `admin_id` INT(100) NOT NULL,
    `user_id` INT(100) NOT NULL,
    `user_name` VARCHAR(50) NOT NULL,
    `comment` VARCHAR(1000) NOT NULL,
    `date` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;

-- Tabla: likes
CREATE TABLE `likes` (
    `id` INT(100) NOT NULL AUTO_INCREMENT,
    `user_id` INT(100) NOT NULL,
    `admin_id` INT(100) NOT NULL,
    `post_id` INT(100) NOT NULL,
    PRIMARY KEY (`id`),
    KEY `user_id` (`user_id`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4;