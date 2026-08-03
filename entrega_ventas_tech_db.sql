/* ============================================================
   RetailPro / Ventas_Tech_DB — Script de entrega
   Curso de Data Analytics
   ============================================================ */

-- ============================================================
-- SECCIÓN 1: CREACIÓN DE LA BASE DE DATOS Y TABLAS (DDL)
-- ============================================================

CREATE DATABASE Ventas_Tech_DB
GO

USE Ventas_Tech_DB;
GO

CREATE TABLE Territorio (
    IDTerritorio int NOT NULL IDENTITY (1,1) PRIMARY KEY,
    Region varchar (50) NOT NULL,
    Pais varchar (50) NOT NULL,
    Zona varchar (20) NOT NULL
);

CREATE TABLE Clientes (
    IDCliente int NOT NULL IDENTITY (1,1) PRIMARY KEY,
    Nombre varchar (50) NOT NULL,
    Email varchar (50) NOT NULL,
    Ciudad varchar (70) NOT NULL,
    Segmento varchar (50) NOT NULL,
    FechaRegistro date NOT NULL,
    IDTerritorio int NOT NULL FOREIGN KEY REFERENCES Territorio (IDTerritorio)
);

CREATE TABLE Productos (
    IDProducto int NOT NULL IDENTITY (1,1) PRIMARY KEY,
    Nombre_Producto varchar (100) NOT NULL,
    Categoria varchar (60) NOT NULL,
    Subcategoria varchar (60) NOT NULL,
    Precio decimal (10,2) NOT NULL,
    Costo decimal (10,2) NOT NULL
);

CREATE TABLE Ventas (
    IDVentas int NOT NULL IDENTITY (1,1) PRIMARY KEY,
    FechaVenta date NOT NULL,
    IDCliente int NOT NULL FOREIGN KEY REFERENCES Clientes (IDCliente),
    IDProducto int NOT NULL FOREIGN KEY REFERENCES Productos (IDProducto),
    Cantidad int NOT NULL,
    PrecioUnitario decimal (10,2) NOT NULL,
    Descuento decimal (5,4) NOT NULL,
    TotalVenta decimal (12,2) NOT NULL,
    Canal varchar (50)
);
GO

-- ============================================================
-- SECCIÓN 2: CARGA DE DATOS (DML — INSERT)
-- ============================================================

-- Territorios
INSERT INTO Territorio (Region, Pais, Zona) VALUES ('Norte', 'Argentina', 'Buenos Aires');
INSERT INTO Territorio (Region, Pais, Zona) VALUES ('Centro', 'Argentina', 'Córdoba');
INSERT INTO Territorio (Region, Pais, Zona) VALUES ('Sur', 'Argentina', 'Neuquén');
INSERT INTO Territorio (Region, Pais, Zona) VALUES ('Norte', 'México', 'Monterrey');
INSERT INTO Territorio (Region, Pais, Zona) VALUES ('Este', 'España', 'Barcelona');

-- Clientes
INSERT INTO Clientes (Nombre, Email, Ciudad, Segmento, FechaRegistro, IDTerritorio)
VALUES ('María Gómez', 'maria.gomez@mail.com', 'Buenos Aires', 'Corporativo', '2025-03-15', 1);
INSERT INTO Clientes (Nombre, Email, Ciudad, Segmento, FechaRegistro, IDTerritorio)
VALUES ('Carlos Ruiz', 'carlos.ruiz@mail.com', 'Córdoba', 'Minorista', '2025-02-11', 2);
INSERT INTO Clientes (Nombre, Email, Ciudad, Segmento, FechaRegistro, IDTerritorio)
VALUES ('Lucía Fernandez', 'lucia.fernandez@mail.com', 'Neuquén', 'Mayorista', '2025-01-20', 3);
INSERT INTO Clientes (Nombre, Email, Ciudad, Segmento, FechaRegistro, IDTerritorio)
VALUES ('Roberto Díaz', 'roberto.diaz@mail.com', 'Monterrey', 'Corporativo', '2025-07-08', 4);
INSERT INTO Clientes (Nombre, Email, Ciudad, Segmento, FechaRegistro, IDTerritorio)
VALUES ('Sofía Martín', 'sofia.martin@mail.com', 'Barcelona', 'Minorista', '2025-05-30', 5);

-- Productos
INSERT INTO Productos (Nombre_Producto, Categoria, Subcategoria, Precio, Costo)
VALUES ('Placa de Video RTX 4060', 'Componentes de PC', 'Placas de video', 450.00, 320.00);
INSERT INTO Productos (Nombre_Producto, Categoria, Subcategoria, Precio, Costo)
VALUES ('Procesador Ryzen 5 5600', 'Componentes de PC', 'Procesadores', 180.00, 120.00);
INSERT INTO Productos (Nombre_Producto, Categoria, Subcategoria, Precio, Costo)
VALUES ('Teclado Mecánico RGB', 'Periféricos', 'Teclados', 65.00, 35.00);
INSERT INTO Productos (Nombre_Producto, Categoria, Subcategoria, Precio, Costo)
VALUES ('Mouse Inalámbrico', 'Periféricos', 'Mouses', 25.00, 12.00);
INSERT INTO Productos (Nombre_Producto, Categoria, Subcategoria, Precio, Costo)
VALUES ('Router WiFi 6', 'Redes', 'Routers', 90.00, 55.00);
INSERT INTO Productos (Nombre_Producto, Categoria, Subcategoria, Precio, Costo)
VALUES ('Switch 8 puertos', 'Redes', 'Switches', 40.00, 22.00);
INSERT INTO Productos (Nombre_Producto, Categoria, Subcategoria, Precio, Costo)
VALUES ('SSD 1TB NVMe', 'Almacenamiento', 'Discos sólidos', 95.00, 60.00);
INSERT INTO Productos (Nombre_Producto, Categoria, Subcategoria, Precio, Costo)
VALUES ('Disco Externo 2TB', 'Almacenamiento', 'Discos externos', 70.00, 45.00);

-- Ventas
-- Nota: ajustar IDCliente / IDProducto según los IDs reales generados en tu base
INSERT INTO Ventas (FechaVenta, IDCliente, IDProducto, Cantidad, PrecioUnitario, Descuento, TotalVenta, Canal)
VALUES ('2026-02-10', 2, 1, 2, 450.00, 0.10, 810.00, 'Distribuidor');

-- ============================================================
-- SECCIÓN 3: CONSULTAS DE VERIFICACIÓN (SELECT)
-- ============================================================

SELECT * FROM Territorio;
SELECT * FROM Clientes;
SELECT * FROM Productos;
SELECT * FROM Ventas;
