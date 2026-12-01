CREATE   PROCEDURE sp_RegistrarVenta
    @IdCliente INT,
    @IdSucursal INT,
    @IdProducto INT,
    @Cantidad INT,
    @PrecioUnitario DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        IF @Cantidad <= 0
            THROW 50001, 'La cantidad debe ser mayor que cero.', 1;

        IF @PrecioUnitario <= 0
            THROW 50002, 'El precio debe ser mayor que cero.', 1;

        IF NOT EXISTS (
            SELECT 1 FROM Clientes
            WHERE IdCliente = @IdCliente
        )
            THROW 50003, 'El cliente no existe.', 1;

        IF NOT EXISTS (
            SELECT 1 FROM Sucursales
            WHERE IdSucursal = @IdSucursal
        )
            THROW 50004, 'La sucursal no existe.', 1;

        IF NOT EXISTS (
            SELECT 1 FROM Productos
            WHERE IdProducto = @IdProducto
        )
            THROW 50005, 'El producto no existe.', 1;

        UPDATE Inventario
        SET Stock = Stock - @Cantidad
        WHERE IdProducto = @IdProducto
          AND IdSucursal = @IdSucursal
          AND Stock >= @Cantidad;

        IF @@ROWCOUNT = 0
            THROW 50006, 'Stock insuficiente o inventario no registrado.', 1;

        INSERT INTO Ventas (
            IdCliente, IdSucursal, FechaVenta
        )
        VALUES (
            @IdCliente, @IdSucursal, CAST(GETDATE() AS DATE)
        );

        DECLARE @IdVenta INT = SCOPE_IDENTITY();

        INSERT INTO DetalleVentas (
            IdVenta, IdProducto, Cantidad, PrecioUnitario
        )
        VALUES (
            @IdVenta, @IdProducto, @Cantidad, @PrecioUnitario
        );

        COMMIT TRANSACTION;

        SELECT
            'VENTA REGISTRADA CORRECTAMENTE' AS Resultado,
            @IdVenta AS IdVenta,
            @Cantidad AS CantidadVendida;

    END TRY
    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;

    END CATCH
END;

