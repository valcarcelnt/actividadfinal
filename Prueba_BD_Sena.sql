CREATE DATABASE tienda_mascotas;
USE tienda_mascotas;

CREATE TABLE direccion (
    direccion_id INT NOT NULL PRIMARY KEY,
    calle VARCHAR(100) NOT NULL,
    ciudad VARCHAR(50) NOT NULL,
    departamento VARCHAR(50) NOT NULL,
    pais VARCHAR(50) NOT NULL
);

CREATE TABLE cliente (
    cliente_id INT NOT NULL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    direccion_id INT,
    FOREIGN KEY (direccion_id) REFERENCES direccion (direccion_id)
);

CREATE TABLE categoria (
    categoria_id INT NOT NULL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    descripcion TEXT
);

CREATE TABLE marca (
    marca_id INT NOT NULL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    descripcion TEXT
);

CREATE TABLE proveedor (
    proveedor_id INT NOT NULL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    direccion VARCHAR(200) NOT NULL
);

CREATE TABLE producto (
    producto_id INT NOT NULL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    categoria_id INT NOT NULL,
    marca_id INT NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES categoria (categoria_id),
    FOREIGN KEY (marca_id) REFERENCES marca (marca_id)
);

CREATE TABLE pedido (
    pedido_id INT NOT NULL PRIMARY KEY,
    cliente_id INT NOT NULL,
    fecha_pedido DATETIME NOT NULL,
    estado VARCHAR(20) NOT NULL,
    total DECIMAL(10, 2) NOT NULL,
    direccion_envio_id INT NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES cliente (cliente_id),
    FOREIGN KEY (direccion_envio_id) REFERENCES direccion (direccion_id)
);

CREATE TABLE detalle_pedido (
    detalle_id INT NOT NULL PRIMARY KEY,
    pedido_id INT NOT NULL,
    producto_id INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10, 2) NOT NULL,
    descuento DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    FOREIGN KEY (pedido_id) REFERENCES pedido (pedido_id),
    FOREIGN KEY (producto_id) REFERENCES producto (producto_id)
);

CREATE TABLE producto_proveedor (
    producto_id INT NOT NULL,
    proveedor_id INT NOT NULL,
    precio_compra DECIMAL(10, 2) NOT NULL,
    fecha_suministro DATE NOT NULL,
    PRIMARY KEY (producto_id, proveedor_id),
    FOREIGN KEY (producto_id) REFERENCES producto (producto_id),
    FOREIGN KEY (proveedor_id) REFERENCES proveedor (proveedor_id)
);

CREATE TABLE inventario (
    inventario_id INT NOT NULL PRIMARY KEY,
    producto_id INT NOT NULL,
    cantidad_disponible INT NOT NULL,
    ubicacion VARCHAR(50) NOT NULL,
    fecha_actualizacion DATETIME NOT NULL,
    UNIQUE (producto_id),
    FOREIGN KEY (producto_id) REFERENCES producto (producto_id)
);
