	
-- Base de datos: inventario_distribuido

-- Elimino la base de datos si ya existe para empezar limpio
DROP DATABASE IF EXISTS inventario_distribuido;

-- Creo la base de datos
CREATE DATABASE inventario_distribuido;

-- Seleccionare la base de datos para usar
USE inventario_distribuido;

-- Realizo la Tabla para almacenar información de las sucursales
CREATE TABLE Sucursales (
    id_sucursal INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(255),
    telefono VARCHAR(20)
);

-- Realizo la Tabla para almacenar información de los productos
CREATE TABLE Productos (
    id_producto INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255),
    precio DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL DEFAULT 0 -- Cantidad de productos en inventario
);

-- Realizo la Tabla para registrar todas las transacciones (histórico)
CREATE TABLE Transacciones (
    id_transaccion INT PRIMARY KEY AUTO_INCREMENT,
    tipo_transaccion ENUM('COMPRA', 'VENTA') NOT NULL,
    id_sucursal INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10, 2) NOT NULL,
    fecha_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_sucursal) REFERENCES Sucursales(id_sucursal),
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto)
);

-- Realizo la Inserción de datos de ejemplo para Sucursales
INSERT INTO Sucursales (nombre, direccion, telefono) VALUES
('Sucursal Central', 'Calle 10 # 5-20, Bogotá', '6011234567'),
('Sucursal Norte', 'Avenida 15 # 120-30, Medellín', '6047654321'),
('Sucursal Sur', 'Carrera 50 # 20-10, Cali', '6029876543');

-- Realizo la Inserción de datos de ejemplo para Productos
INSERT INTO Productos (nombre, descripcion, precio, stock) VALUES
('Leche Entera Litro', 'Leche pasteurizada de vaca', 3500.00, 1000),
('Pan Integral 500g', 'Pan de trigo integral', 4200.00, 500),
('Huevos Carton x30', 'Huevos frescos de gallina', 15000.00, 300),
('Manzanas Rojas Kg', 'Manzanas frescas por kilogramo', 6000.00, 200),
('Arroz Blanco 5Kg', 'Arroz de grano largo', 18000.00, 400);
