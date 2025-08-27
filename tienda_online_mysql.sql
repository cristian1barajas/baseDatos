-- Crear base de datos y tablas
CREATE DATABASE IF NOT EXISTS tienda_online;
USE tienda_online;

-- Tabla de clientes
CREATE TABLE IF NOT EXISTS clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    correo VARCHAR(100) UNIQUE,
    direccion TEXT,
    telefono VARCHAR(20)
);

-- Tabla de productos
CREATE TABLE IF NOT EXISTS productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    precio DECIMAL(10,2),
    stock INT,
    categoria VARCHAR(50)
);

-- Tabla de pedidos
CREATE TABLE IF NOT EXISTS pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT,
    fecha DATETIME DEFAULT CURRENT_TIMESTAMP,
    total DECIMAL(10,2),
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

-- Tabla de detalle del pedido
CREATE TABLE IF NOT EXISTS detalles_pedido (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT,
    producto_id INT,
    cantidad INT,
    precio_unitario DECIMAL(10,2),
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);

-- Insertar clientes
INSERT INTO clientes (nombre, correo, direccion, telefono) VALUES
('Laura Gómez', 'laura@gmail.com', 'Calle 123', '3001234567'),
('Carlos Ruiz', 'carlosr@gmail.com', 'Carrera 45', '3109876543'),
('Ana Torres', 'ana.torres@gmail.com', 'Calle 12', '3114567890'),
('Javier Peña', 'javier@gmail.com', 'Carrera 8', '3123456789'),
('Marta López', 'marta@gmail.com', 'Avenida 5', '3007654321');

-- Insertar productos
INSERT INTO productos (nombre, precio, stock, categoria) VALUES
('Camisa Polo', 45000, 100, 'ropa'),
('Zapatos Deportivos', 85000, 50, 'calzado'),
('Pantalón Jeans', 60000, 75, 'ropa'),
('Gorra', 25000, 120, 'accesorios'),
('Chaqueta Impermeable', 120000, 30, 'ropa');

-- Insertar pedidos
INSERT INTO pedidos (cliente_id, fecha, total) VALUES
(1, NOW(), 135000),
(2, NOW(), 175000),
(3, NOW(), 110000),
(4, NOW(), 85000),
(5, NOW(), 60000);

-- Insertar detalles de pedidos
INSERT INTO detalles_pedido (pedido_id, producto_id, cantidad, precio_unitario) VALUES
(1, 1, 2, 45000),
(1, 2, 1, 85000),
(2, 5, 1, 120000),
(2, 4, 2, 25000),
(3, 3, 1, 60000),
(3, 1, 1, 45000),
(4, 2, 1, 85000),
(5, 3, 1, 60000);