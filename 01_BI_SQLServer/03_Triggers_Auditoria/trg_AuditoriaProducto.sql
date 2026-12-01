CREATE   TRIGGER trg_AuditoriaProducto
ON Productos
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO AuditoriaProducto (
        IdProducto,
        NombreProducto,
        PrecioAnterior,
        PrecioNuevo
    )
    SELECT
        I.IdProducto,
        I.NombreProducto,
        D.Precio,
        I.Precio
    FROM inserted I
    INNER JOIN deleted D
        ON I.IdProducto = D.IdProducto
    WHERE I.Precio <> D.Precio;
END;