CREATE   PROCEDURE sp_EjecutarETL
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @FechaInicio DATETIME = GETDATE();

    BEGIN TRY
        BEGIN TRANSACTION;

        -- 1. Cargar clientes
        INSERT INTO DimCliente (
            IdClienteOrigen, NombreCompleto, Correo
        )
        SELECT
            C.IdCliente,
            CONCAT(C.Nombre, ' ', C.Apellido),
            C.Correo
        FROM Clientes C
        WHERE NOT EXISTS (
            SELECT 1
            FROM DimCliente D
            WHERE D.IdClienteOrigen = C.IdCliente
        );

        -- 2. Cargar productos
        INSERT INTO DimProducto (
            IdProductoOrigen, NombreProducto, Categoria
        )
        SELECT
            P.IdProducto, P.NombreProducto, P.Categoria
        FROM Productos P
        WHERE NOT EXISTS (
            SELECT 1
            FROM DimProducto D
            WHERE D.IdProductoOrigen = P.IdProducto
        );

        -- 3. Cargar sucursales
        INSERT INTO DimSucursal (
            IdSucursalOrigen, Nombre, Ciudad
        )
        SELECT
            S.IdSucursal, S.Nombre, S.Ciudad
        FROM Sucursales S
        WHERE NOT EXISTS (
            SELECT 1
            FROM DimSucursal D
            WHERE D.IdSucursalOrigen = S.IdSucursal
        );

   
     -- 4. Cargar fechas
        INSERT INTO DimTiempo (
            IdTiempo, Fecha, Dia, Mes,
            NombreMes, Trimestre, Anio
        )
        SELECT DISTINCT
            CONVERT(INT, CONVERT(CHAR(8), V.FechaVenta, 112)),
            V.FechaVenta,
            DAY(V.FechaVenta),
            MONTH(V.FechaVenta),
            DATENAME(MONTH, V.FechaVenta),
            DATEPART(QUARTER, V.FechaVenta),
            YEAR(V.FechaVenta)
        FROM Ventas V
        WHERE NOT EXISTS (
            SELECT 1

            FROM DimTiempo D
            WHERE D.Fecha = V.FechaVenta
        );

        -- 5. Cargar hechos de ventas
        INSERT INTO FactVentas (
            IdClienteDW,
            IdProductoDW,
            IdSucursalDW,
            IdTiempo,
  
          IdVentaOrigen,
            Cantidad,
            PrecioUnitario,
            ImporteTotal
        )
        SELECT
            DC.IdClienteDW,
            DP.IdProductoDW,
            DS.IdSucursalDW,
            DT.IdTiempo,
            V.IdVenta,
            DV.Cantidad,
            DV.PrecioUnitario,
            DV.ImporteTotal
        FROM Ventas V
        INNER JOIN DetalleVentas DV
            ON V.IdVenta = DV.IdVenta
        INNER JOIN DimCliente DC
            ON V.IdCliente = DC.IdClienteOrigen
        INNER JOIN DimProducto DP
            ON DV.IdProducto = DP.IdProductoOrigen
        INNER JOIN DimSucursal DS
            ON V.IdSucursal = DS.IdSucursalOrigen
        INNER JOIN DimTiempo DT
            ON V.FechaVenta = DT.Fecha
     
   WHERE NOT EXISTS (
            SELECT 1
            FROM FactVentas F
            WHERE F.IdVentaOrigen = V.IdVenta
              AND F.IdProductoDW = DP.IdProductoDW
        );

        COMMIT TRANSACTION;

        -- Registrar ejecucion exitosa
     
   INSERT INTO ETL_LogEjecucion (
            FechaInicio, FechaFin, Estado, Mensaje
        )
        VALUES (
            @FechaInicio, GETDATE(),
            'EXITOSO',
            'Proceso ETL ejecutado correctamente.'
        );

    END TRY
    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        INSERT INTO ETL_LogEjecucion (
            FechaInicio, FechaFin, Estado, Mensaje
        )
        VALUES (
            @FechaInicio, GETDATE(),
            'ERROR', ERROR_MESSAGE()
        );

        THROW;
    END CATCH
END;

