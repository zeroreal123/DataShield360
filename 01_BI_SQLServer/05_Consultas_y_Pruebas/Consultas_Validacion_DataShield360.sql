-- DataShield 360
-- Consultas de validacion de la base de datos

USE DataShield360;
GO

-- 1. Verificar cantidad de registros por tabla
SELECT 'Clientes' AS Tabla, COUNT(*) AS Registros FROM Clientes
UNION ALL
SELECT 'Productos', COUNT(*) FROM Productos
UNION ALL
SELECT 'Sucursales', COUNT(*) FROM Sucursales
UNION ALL
SELECT 'Ventas', COUNT(*) FROM Ventas
UNION ALL
SELECT 'DetalleVentas', COUNT(*) FROM DetalleVentas
UNION ALL
SELECT 'Inventario', COUNT(*) FROM Inventario;
GO

-- 2. Verificar indicadores de la tabla de hechos
SELECT
    SUM(ImporteTotal) AS TotalVentas,
    SUM(Cantidad) AS TotalUnidades,
    COUNT(DISTINCT IdVentaOrigen) AS TotalOperaciones
FROM FactVentas;
GO

-- 3. Verificar registros del Data Warehouse
SELECT 'DimCliente' AS Tabla, COUNT(*) AS Registros FROM DimCliente
UNION ALL
SELECT 'DimProducto', COUNT(*) FROM DimProducto
UNION ALL
SELECT 'DimSucursal', COUNT(*) FROM DimSucursal
UNION ALL
SELECT 'DimTiempo', COUNT(*) FROM DimTiempo
UNION ALL
SELECT 'FactVentas', COUNT(*) FROM FactVentas;
GO