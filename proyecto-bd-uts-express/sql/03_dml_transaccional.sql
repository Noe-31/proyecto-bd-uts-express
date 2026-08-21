-- ============================================================================
-- SCRIPT: 03_dml_transaccional.sql
-- PROYECTO: UTS Express 
-- ============================================================================

USE UTS_Express_DB;
GO

-- ========================================================
-- 1. OPERACIONES DE INSERCIÓN (INSERT)
-- ========================================================

-- Inserción de un nuevo producto desde la pestaña 1 o 2 de FormAdmin.cs
INSERT INTO Producto (Id_Categoria, Nombre, Descripción, Precio, Imagen) 
VALUES (4, 'Papas Flaming Hot', 'Botana de maíz picante bolsa morada.', 22.000, 'https://i5.walmartimages.com.mx/mg/gm/3pp/asr/3888dac3-6b78-45ec-9bb7-13cb60cd51f8.9969803f2c6978b8f86c283a9facb6e9.jpeg?odnHeight=2000&odnWidth=2000&odnBg=ffffff');

-- Inserción automática de existencias iniciales en el inventario
INSERT INTO Inventario (Id_Producto, Cantidad_Disponible, Id_Proveedor) 
VALUES (SCOPE_IDENTITY(), 50, 2);

-- Inserción de una venta al confirmar pago en FormPago.cs
INSERT INTO Pedido (Id_Usuario, Fecha_Pedido, Total, Estado, Id_MetodoPago) 
VALUES (1, '2026-08-20 14:05:00', 35.000, 'Completado', 2);

-- Inserción del carrito en la tabla intermedia DetallePedido
INSERT INTO DetallePedido (Id_Pedido, Id_Producto, Cantidad, PrecioUnitario) 
VALUES (SCOPE_IDENTITY(), 8, 1, 35.000);

-- Inserción de una reseña desde el cuadro modal FormDetalle.cs
INSERT INTO Reseña (Id_Producto, Comentario, Id_Usuario) 
VALUES (8, 'Mis favoritos de los lunes en la UTS.', 1);


-- ========================================================
-- 2. OPERACIONES DE ACTUALIZACIÓN (UPDATE)
-- ========================================================

-- Actualización completa de un producto desde el panel CRUD de FormAdmin.cs
UPDATE Producto 
SET Id_Categoria = 2, Nombre = 'Coca Cola Sin Azúcar', Descripción = 'Refresco de cola de 355ml cero calorías.', Precio = 18.000, Imagen = 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQs6VNooQYiluLlq0cJP1d-iFJGEFJ1VXLe7j6GLJklEw&s=10'
WHERE Id_Producto = 3;

-- Descuento automático de existencias en almacén al concretar una venta
UPDATE Inventario 
SET Cantidad_Disponible = Cantidad_Disponible - 1, Ultima_Actualizacion = GETDATE()
WHERE Id_Producto = 8;

-- Actualización física de existencias y proveedor desde la pestaña de Inventario
UPDATE Inventario 
SET Cantidad_Disponible = 100, Id_Proveedor = 2, Ultima_Actualizacion = GETDATE()
WHERE Id_Producto = 1;


-- ========================================================
-- 3. OPERACIONES DE BÚSQUEDA PUNTUAL (SELECT WHERE)
-- ========================================================

-- Validación de credenciales de acceso y rol en el formulario LoginForm.cs
SELECT Id_Usuario, Matricula, Rol 
FROM Usuarios 
WHERE Matricula = '20240001' ;

-- Carga puntual de los productos filtrados por una categoría en el FormMenu.cs
SELECT Id_Producto, Id_Categoria, Nombre, Descripción, Precio, Imagen 
FROM Producto 
WHERE Id_Categoria = 2;

-- Carga puntual de los platillos asignados a un día específico en el FormSemana.cs
SELECT Id_Producto, Id_Categoria, Nombre, Descripción, Precio, Imagen 
FROM Producto 
WHERE Id_Categoria = 20; 


-- ========================================================
-- 4. OPERACIONES DE ELIMINACIÓN (DELETE)
-- ========================================================

-- Baja definitiva de un producto seleccionado por el Administrador desde FormAdmin.cs
DELETE FROM Producto 
WHERE Id_Producto = 2;

-- Cancelación o vaciado físico de un carrito de compras temporal
DELETE FROM DetallePedido 
WHERE Id_Pedido = 1;
GO
