CREATE TABLE `libros`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `titulo` VARCHAR(100) NOT NULL,
    `fecha_publicacion` DATETIME NOT NULL,
    `isbn` VARCHAR(20) NOT NULL,
    `precio` DECIMAL(10, 2) NOT NULL,
    `cantidades_stock` INT NOT NULL,
    `id_editorial_fk` INT NOT NULL,
    `id_categoria_fk` INT NOT NULL
);
ALTER TABLE
    `libros` ADD UNIQUE `libros_isbn_unique`(`isbn`);
CREATE TABLE `autores`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre` VARCHAR(100) NOT NULL,
    `fecha_nacimiento` DATETIME NOT NULL,
    `id_nacionalidad_fk` INT NOT NULL
);
CREATE TABLE `clientes`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre_completo` VARCHAR(100) NOT NULL,
    `email` VARCHAR(50) NOT NULL,
    `telefono` VARCHAR(15) NOT NULL,
    `direccion` VARCHAR(50) NOT NULL
);
ALTER TABLE
    `clientes` ADD UNIQUE `clientes_email_unique`(`email`);
CREATE TABLE `pedidos`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `cantidad` INT NOT NULL,
    `fecha_compra` DATETIME NOT NULL,
    `estado` ENUM(
        'pendiente',
        'procesado',
        'completado'
    ) NOT NULL DEFAULT 'pendiente',
    `id_cliente_fk` INT NOT NULL
);
CREATE TABLE `transacciones`(
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `fecha_transaccion` INT NOT NULL,
    `metodo_de_pago` ENUM(
        'tarjeta de crédito',
        'PayPal',
        'efectivo'
    ) NOT NULL DEFAULT 'efectivo',
    `estado_transaccion` ENUM('aprobada', 'fallida', 'pendiente') NOT NULL DEFAULT 'pendiente',
    `total` DECIMAL(8, 2) NOT NULL,
    `id_pedido_fk` INT NOT NULL
);
CREATE TABLE `autores_libros`(
    `id_libro_fk` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `id_autor_fk` INT NOT NULL,
    PRIMARY KEY(`id_autor_fk`)
);
CREATE TABLE `pedidos_libros`(
    `id_pedido_fk` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `id_libro_fk` INT NOT NULL,
    PRIMARY KEY(`id_libro_fk`)
);
CREATE TABLE `nacionalidades`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nacionalidad` VARCHAR(100) NOT NULL
);
CREATE TABLE `editoriales`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre_editorial` VARCHAR(100) NOT NULL
);
CREATE TABLE `categorias`(
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    `nombre_categoria` VARCHAR(100) NOT NULL
);
ALTER TABLE
    `pedidos` ADD CONSTRAINT `pedidos_id_cliente_fk_foreign` FOREIGN KEY(`id_cliente_fk`) REFERENCES `clientes`(`id`);
ALTER TABLE
    `libros` ADD CONSTRAINT `libros_id_editorial_fk_foreign` FOREIGN KEY(`id_editorial_fk`) REFERENCES `editoriales`(`id`);
ALTER TABLE
    `autores_libros` ADD CONSTRAINT `autores_libros_id_libro_fk_foreign` FOREIGN KEY(`id_libro_fk`) REFERENCES `autores`(`id`);
ALTER TABLE
    `transacciones` ADD CONSTRAINT `transacciones_id_pedido_fk_foreign` FOREIGN KEY(`id_pedido_fk`) REFERENCES `pedidos`(`id`);
ALTER TABLE
    `autores` ADD CONSTRAINT `autores_id_nacionalidad_fk_foreign` FOREIGN KEY(`id_nacionalidad_fk`) REFERENCES `nacionalidades`(`id`);
ALTER TABLE
    `pedidos_libros` ADD CONSTRAINT `pedidos_libros_id_pedido_fk_foreign` FOREIGN KEY(`id_pedido_fk`) REFERENCES `libros`(`id`);
ALTER TABLE
    `autores_libros` ADD CONSTRAINT `autores_libros_id_autor_fk_foreign` FOREIGN KEY(`id_autor_fk`) REFERENCES `libros`(`id`);
ALTER TABLE
    `pedidos_libros` ADD CONSTRAINT `pedidos_libros_id_libro_fk_foreign` FOREIGN KEY(`id_libro_fk`) REFERENCES `pedidos`(`id`);
ALTER TABLE
    `libros` ADD CONSTRAINT `libros_id_categoria_fk_foreign` FOREIGN KEY(`id_categoria_fk`) REFERENCES `categorias`(`id`);