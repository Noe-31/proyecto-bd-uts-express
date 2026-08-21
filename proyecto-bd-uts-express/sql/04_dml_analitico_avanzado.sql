-- ============================================================================
-- SCRIPT: 04_dml_analitico_avanzado.sql
-- PROYECTO: UTS Express 
-- ============================================================================

USE UTS_Express_DB;
GO

-- ============================================================================
-- SECCIÓN A: COMBINACIONES RELACIONALES AVANZADAS (MÍNIMO 3 INNER JOIN)
-- ============================================================================

-- ¿Pregunta de Negocio 1: ¿Qué alumno compró, qué alimento específico consumió?
SELECT p.Id_Pedido AS [Folio], 
       p.Fecha_Pedido AS [Fecha y Hora], 
       u.Matricula AS [Matrícula Alumno], 
       prod.Nombre AS [Alimento], 
       dp.Cantidad AS [Piezas]
FROM Pedido p
INNER JOIN Usuarios u ON p.Id_Usuario = u.Id_Usuario
INNER JOIN DetallePedido dp ON p.Id_Pedido = dp.Id_Pedido
INNER JOIN Producto prod ON dp.Id_Producto = prod.Id_Producto;

-- ¿Pregunta de Negocio 2: ¿Qué proveedor surte cada artículo de la cafetería y cuál es su stock real disponible?
SELECT prod.Nombre AS [Producto], 
       inv.Cantidad_Disponible AS [Existencias], 
       prov.Nombre_Empresa AS [Proveedor]
FROM Inventario inv
INNER JOIN Producto prod ON inv.Id_Producto = prod.Id_Producto
INNER JOIN Proveedor prov ON inv.Id_Proveedor = prov.Id_Proveedor;

-- ¿Pregunta de Negocio 3: ¿Qué matrículas de estudiantes han dejado opiniones y sobre qué Productos?
SELECT r.Id_Reseña AS [ID], 
       u.Matricula AS [Matrícula Alumno], 
       prod.Nombre AS [Producto Evaluado], 
       r.Comentario AS [Opinión Registrada]
FROM Reseña r
INNER JOIN Usuarios u ON r.Id_Usuario = u.Id_Usuario
INNER JOIN Producto prod ON r.Id_Producto = prod.Id_Producto;


-- ============================================================================
-- SECCIÓN B: AGRUPACIONES Y ESTADÍSTICAS (GROUP BY)
-- ============================================================================

-- ¿Pregunta de Negocio 4: ¿Cuántos pedidos ha realizado cada matrícula en total y cuál ha sido su ticket promedio de compra?
SELECT u.Matricula AS [Matrícula Alumno], 
       COUNT(p.Id_Pedido) AS [Total Pedidos Realizados], 
       AVG(p.Total) AS [Ticket Promedio de Gasto],
       SUM(p.Total) AS [Monto Total Consumido]
FROM Pedido p
INNER JOIN Usuarios u ON p.Id_Usuario = u.Id_Usuario
GROUP BY u.Matricula;

-- ¿Pregunta de Negocio 5: ¿Cuáles son las unidades totales vendidas de cada artículo y qué ingresos acumulan?
SELECT prod.Nombre AS [Alimento Cafetería], 
       SUM(dp.Cantidad) AS [Unidades Vendidas], 
       SUM(dp.Cantidad * dp.PrecioUnitario) AS [Ingreso Generado]
FROM DetallePedido dp
INNER JOIN Producto prod ON dp.Id_Producto = prod.Id_Producto
GROUP BY prod.Nombre;

-- ¿Pregunta de Negocio 6: ¿Cuál es el costo promedio, máximo y mínimo de los platillos del Menú Semanal?
SELECT cat.Nombre AS [Día de la Semana], 
       AVG(prod.Precio) AS [Costo Promedio], 
       MAX(prod.Precio) AS [Costo Máximo], 
       MIN(prod.Precio) AS [Costo Mínimo]
FROM Producto prod
INNER JOIN Categoria cat ON prod.Id_Categoria = cat.Id_Categoria
WHERE cat.Id_Menu = 1 
GROUP BY cat.Nombre;


-- ============================================================================
-- SECCIÓN C: FILTRADO DE GRUPOS CONSOLIDADOS (HAVING)
-- ============================================================================

-- ¿Pregunta de Negocio 7: ¿Qué alumnos específicos han registrado gastos acumulados históricos mayores a $40.000?
SELECT u.Matricula, 
       SUM(p.Total) AS [Inversión Histórica]
FROM Pedido p
INNER JOIN Usuarios u ON p.Id_Usuario = u.Id_Usuario
GROUP BY u.Matricula
HAVING SUM(p.Total) > 40.000;

-- ¿Pregunta de Negocio 8: ¿Qué proveedores le surten a la escuela 2 o más productos diferentes en el inventario?
SELECT prov.Nombre_Empresa, 
       COUNT(inv.Id_Producto) AS [Variedad de Productos]
FROM Inventario inv
INNER JOIN Proveedor prov ON inv.Id_Proveedor = prov.Id_Proveedor
GROUP BY prov.Nombre_Empresa
HAVING COUNT(inv.Id_Producto) >= 2;
GO
