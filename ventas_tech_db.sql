CREATE DATABASE VENTAS_TECH_DB;
-- === SECCIÓN 2: CREATE ===
CREATE TABLE Categorias (IDCategoria INT PRIMARY KEY,
 Nombre_Categoria VARCHAR(50) NOT NULL, 
 Descripcion VARCHAR(200));
 CREATE TABLE Clientes (IDCliente INT PRIMARY KEY, Nombre VARCHAR(100) NOT NULL, Email VARCHAR(100) UNIQUE );
 CREATE TABLE Productos (IDProducto INT PRIMARY KEY, 
 Nombre_Producto VARCHAR(100) NOT NULL,
 IDCategoria INT NOT NULL, 
 Precio DECIMAL (10,2) NOT NULL, 
 Stock INT DEFAULT 0, Activo TINYINT (1), FOREIGN KEY (IDCategoria) REFERENCES categorias (IDCategoria));
 CREATE TABLE Ventas (IDVenta INT PRIMARY KEY,IDCliente int NOT NULL, IDProducto int not NULl, FOREIGN KEY (IDCliente) REFERENCES clientes (IDCliente), FOREIGN KEY (IDProducto) REFERENCES Productos (IDProducto));
 
-- === SECCIÓN 3:INSERT  ===

INSERT INTO categorias (IDCategoria, Nombre_Categoria, Descripcion)
VALUES
(1, 'Computacion', 'Laptops, PCs y monitores'),
(2, 'Accesorios', 'Perifericos y complementos'),
(3, 'Audio', 'Audio y parlantes'),
(4, 'Almacenamiento', 'Discos y memorias');
ALTER TABLE Clientes
ADD COLUMN Ciudad VARCHAR(100);
INSERT INTO clientes (IDCliente, nombre, email, ciudad, fecha_registro) VALUES
 (1, 'María López',  'maria@mail.com',  'Buenos Aires', '2024-01-05'),
 (2, 'Carlos Ruiz',  'carlos@mail.com', 'Córdoba',      '2024-01-10'),
 (3, 'Ana Gómez',    'ana@mail.com',    'Rosario',      '2024-02-01'),
 (4, 'Pedro Sanz',   'pedro@mail.com',  'Mendoza',      '2024-02-15'),
 (5, 'Laura Torres', 'laura@mail.com',  'Tucumán',      '2024-03-01');
ALTER TABLE clientes
ADD COLUMN Fecha_Registro DATE NOT NULL;
INSERT INTO productos (IDProducto, nombre_producto, IDCategoria, precio, stock, activo) VALUES
 (1, 'Laptop Pro 15',      1, 1200.00, 15, 1),
 (2, 'Mouse Inalámbrico',  2,   28.00, 80, 1),
 (3, 'Monitor 4K 27',      1,  450.00, 12, 1),
 (4, 'Auriculares BT Pro', 3,  120.00, 35, 1),
 (5, 'SSD Externo 1TB',    4,  130.00, 18, 1),
 (6, 'Teclado Mecánico',   2,   95.00, 40, 1);
INSERT INTO ventas (IDVentas, IDCliente, IDProducto, cantidad, precio_unitario, fecha_venta) VALUES
 ( 1, 1, 1, 2, 1200.00, '2024-03-05'),
 ( 2, 2, 2, 5,   28.00, '2024-03-06'),
 ( 3, 3, 3, 1,  450.00, '2024-03-07'),
 ( 4, 1, 4, 2,  120.00, '2024-03-08'),
 ( 5, 4, 5, 3,  130.00, '2024-03-10'),
 ( 6, 2, 6, 4,   95.00, '2024-03-11'),
 ( 7, 5, 1, 1, 1200.00, '2024-03-12'),
 ( 8, 3, 2, 8,   28.00, '2024-03-13'),
 ( 9, 4, 4, 1,  120.00, '2024-03-14'),
 (10, 5, 3, 2,  450.00, '2024-03-15');
 -- === SECCIÓN 4: VALIDACION === 
SELECT*from categorias;
SELECT*FROM clientes;
SELECT* FROM Productos;
Select * from Ventas;
