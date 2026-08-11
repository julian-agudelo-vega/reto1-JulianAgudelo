-- Nombre : Julian Andres Agudelo Vega

CREATE DATABASE IF NOT EXISTS reto_tienda;
USE reto_tienda;

-- Creación de tablas (independientes, sin FOREIGN KEY)


CREATE TABLE Clientes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    email VARCHAR(100),
    telefono VARCHAR(20)
);

CREATE TABLE Productos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    precio DECIMAL(10,2),
    stock INT
);

CREATE TABLE Pedidos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    cliente VARCHAR(100),
    fecha DATE,
    total DECIMAL(10,2)
);


-- Inserción de datos de ejemplo


-- 5 clientes
INSERT INTO Clientes (nombre, email, telefono) VALUES
('Ana Gómez', 'ana.gomez@correo.com', '3001234567'),
('Carlos Ramírez', 'carlos.ramirez@correo.com', '3007654321'),
('Laura Torres', 'laura.torres@correo.com', '3011122334'),
('Diego Fernández', 'diego.fernandez@correo.com', '3024455667'),
('María López', 'maria.lopez@correo.com', '3038899001');

-- 8 productos (algunos con stock menor a 5)
INSERT INTO Productos (nombre, precio, stock) VALUES
('Laptop HP 15', 2500000.00, 8),
('Mouse Inalámbrico', 45000.00, 3),
('Teclado Mecánico', 150000.00, 12),
('Monitor 24 pulgadas', 700000.00, 4),
('Audífonos Bluetooth', 120000.00, 2),
('Disco Duro Externo 1TB', 180000.00, 15),
('Webcam HD', 90000.00, 1),
('Silla Ergonómica', 550000.00, 6);

-- 10 pedidos con diferentes clientes, fechas y montos
INSERT INTO Pedidos (cliente, fecha, total) VALUES
('Ana Gómez', '2025-01-10', 2545000.00),
('Carlos Ramírez', '2025-02-05', 150000.00),
('Laura Torres', '2025-02-20', 700000.00),
('Diego Fernández', '2025-03-01', 120000.00),
('María López', '2025-03-15', 180000.00),
('Ana Gómez', '2025-04-02', 90000.00),
('Carlos Ramírez', '2025-04-18', 550000.00),
('Laura Torres', '2025-05-10', 195000.00),
('Diego Fernández', '2025-05-25', 700000.00),
('María López', '2025-06-01', 2650000.00);


-- Consultas solicitadas


-- Mostrar todos los clientes registrados.
SELECT * FROM Clientes;

-- Listar los productos disponibles ordenados por precio de mayor a menor.
SELECT * FROM Productos ORDER BY precio DESC;

-- Obtener los pedidos más recientes ordenados por fecha descendente.
SELECT * FROM Pedidos ORDER BY fecha DESC;

-- Calcular el total de ingresos sumando el campo total de todos los pedidos.
SELECT SUM(total) AS total_ingresos FROM Pedidos;

-- Encontrar los productos con stock menor a 5 unidades.
SELECT * FROM Productos WHERE stock < 5;