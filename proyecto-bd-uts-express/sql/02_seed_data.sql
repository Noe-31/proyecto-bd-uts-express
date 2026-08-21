-- ============================================================================
-- SCRIPT: 02_seed_data.sql
-- PROYECTO: UTS Express 
-- ============================================================================

USE UTS_Express_DB;
GO

-- 1. REGISTROS: Menu 
INSERT INTO Menu (Dia) VALUES ('Menú Semanal');
GO


-- 2. REGISTROS: Usuarios (Padrón de 5 cuentas fijas con tus credenciales de producción)
INSERT INTO Usuarios (Matricula, Contraseña, Rol) VALUES 
('20240001', 'alumno123', 'Cliente'),       
('ADMIN-UTS', 'admin123', 'Administrador'),  
('20240002', 'uts123', 'Cliente'),     
('20240003', 'estudiante3', 'Cliente'),    
('20240004', 'alumno456', 'Cliente');        
GO

-- 3. REGISTROS: Proveedor (Garantizando el mínimo de 5 empresas distribuidoras)
INSERT INTO Proveedor (Nombre_Empresa, Contacto, Telefono, Correo, Direccion) VALUES 
('Lala de México', 'Carlos Mendoza', '6441234567', 'lala@uts.edu.mx', 'Zona Industrial Obregón'),
('Sabritas S.A.', 'Ana Martínez', '6449876543', 'sabritas@uts.edu.mx', 'Av. Tecnológico 450'),
('Bimbo de Sonora', 'Jorge Luna', '6442468135', 'bimbo@uts.edu.mx', 'Parque Industrial Sur'),
('Coca Cola Femsa', 'Sofía Castro', '6447531942', 'femsa@uts.edu.mx', 'Blvd. Las Torres 1200'),
('Barcel Occidente', 'Miguel Peña', '6448624719', 'barcel@uts.edu.mx', 'Carretera Internacional Km 5');
GO

-- 4. REGISTROS: Categoria (Resguardamos únicamente tus 5 categorías principales)
SET IDENTITY_INSERT Categoria ON;
INSERT INTO Categoria (Id_Categoria, Nombre, Id_Menu, Id_CategoriaPadre) VALUES 
(1, 'Dulces', 1, NULL),
(2, 'Bebidas', 1, NULL),
(3, 'Galletas', 1, NULL),
(4, 'Snacks', 1, NULL),
(5, 'Lunes', 1, NULL); -- Vinculada al Id_Menu 1 (Menú de la Semana)
SET IDENTITY_INSERT Categoria OFF;
GO

-- 5. REGISTROS: Producto (Catálogo unificado e intacto de golosinas y platillos)
INSERT INTO Producto (Id_Categoria, Nombre, Descripción, Precio, Imagen) VALUES 
(1, 'M&M Chocolates', 'Bolsa de chocolates con leche confitados m&m medianos.', 18.500, 'https://imgur.com'),
(1, 'Paleta Payaso', 'Paleta de malvavisco con cobertura de chocolate y gomitas.', 15.000, 'https://imgur.com'),
(2, 'Coca Cola Regular', 'Refresco de cola en lata de 355ml bien fría.', 17.000, 'https://imgur.com'),
(2, 'Jugo Jumex Mango', 'Jugo de néctar de mango en lata de 473ml.', 16.500, 'https://imgur.com'),
(3, 'Galletas Emperador Chocolate', 'Paquete de galletas tipo sándwich sabor chocolate.', 19.000, 'https://imgur.com'),
(4, 'Papas Sabritas Sal', 'Papas fritas clásicas con sal bolsa de 42g.', 20.000, 'https://imgur.com'),
(4, 'Doritos Nacho', 'Totopos de maíz nixtamalizado sabor queso y chile.', 21.500, 'https://imgur.com'),
(5, 'Chilaquiles con Pollo', 'Chilaquiles rojos crujientes acompañados de pollo, crema y frijoles.', 35.000, 'https://imgur.com');
GO

-- 6. REGISTROS: Inventario (Existencias base vinculadas a tus 5 proveedores)
INSERT INTO Inventario (Id_Producto, Cantidad_Disponible, Id_Proveedor) VALUES 
(1, 50, 3), 
(2, 45, 3), 
(3, 80, 4), 
(4, 65, 4), 
(5, 40, 3), 
(6, 70, 2), 
(7, 55, 5), 
(8, 30, 1); 
GO

-- ============================================================================
-- 7. REGISTROS: Pedido (Fechas parametrizadas de corrido con comillas fijas)
-- ============================================================================
INSERT INTO Pedido (Id_Usuario, Fecha_Pedido, Total, Estado, Id_MetodoPago) VALUES 
(1, '2026-08-20 10:15:00', 54.000, 'Completado', 2), -- Pedido #1 (Tarjeta)
(3, '2026-08-20 11:20:30', 35.000, 'Completado', 1), -- Pedido #2 (Efectivo)
(4, '2026-08-20 12:05:14', 18.500, 'Completado', 1), -- Pedido #3 (Efectivo)
(5, '2026-08-20 13:40:00', 37.000, 'Completado', 2), -- Pedido #4 (Tarjeta)
(1, '2026-08-20 13:55:22', 20.000, 'Completado', 1); -- Pedido #5 (Efectivo)
GO



-- 8. REGISTROS: DetallePedido (Desglose de los 5 tickets)
INSERT INTO DetallePedido (Id_Pedido, Id_Producto, Cantidad, PrecioUnitario) VALUES 
(1, 3, 2, 17.000), 
(1, 6, 1, 20.000), 
(2, 8, 1, 35.000), 
(3, 1, 1, 18.500), 
(4, 3, 1, 17.000); 
GO

-- 9. REGISTROS: Reseña (Historial estricto de 5 opiniones)
INSERT INTO Reseña (Id_Producto, Comentario, Id_Usuario) VALUES 
(3, 'La Coca-Cola llegó helada, excelente.', 1),  
(8, 'Los chilaquiles del lunes están muy buenos.', 3), 
(6, 'Las papas crujientes y completas.', 4),       
(1, 'Los chocolates m&m son mis dulces favoritos.', 5), 
(5, 'Las galletas emperador nunca fallan.', 1);      
GO

-- 10. REGISTROS: Carrito (Historial de sesiones activas)
INSERT INTO Carrito (Id_Usuario) VALUES (1), (2), (3), (4), (5);
GO


