-- Archivo: Creación de procedures de dominio.
-- Se crea un procedure para CRUD por cada tabla.
	-- CRUP de ventas
	-- CRUD de detalle de ventas

-- ## Ventas
-- Obtener ventas
create procedure sp_obtenerventas
as
begin
    select 
        t1.id,
        t1.fecha,
        t2.nombre as cliente,
        t2.apellidos as apellidos,
        t2.correo as correo
    from ventas t1
    inner join clientes t2 on t1.fk_cliente = t2.id;
end;
go


-- Obtener detalles de venta de cliente
create procedure sp_obtenerdetalleventa
    @id_venta int = null
as
begin
    select 
        t1.id,
        t1.cantidad,
        t2.nombre as producto,
        t2.precio
    from detalleventa t1
    inner join productos t2 on t1.fk_producto = t2.id
    where @id_venta is null 
       or t1.fk_venta = @id_venta;
end;
go


-- Insertar detalle de venta
CREATE PROCEDURE sp_InsertarDetalleVenta
    @fk_venta INT,
    @fk_producto INT,
    @cantidad INT
AS
BEGIN
    INSERT INTO DetalleVenta (fk_venta, fk_producto, cantidad)
    VALUES (@fk_venta, @fk_producto, @cantidad);
END;
GO

-- Eliminar detalle de venta
CREATE PROCEDURE sp_EliminarDetalleVenta
    @id INT
AS
BEGIN
    DELETE FROM DetalleVenta
    WHERE id = @id;
END;
GO


-- Eliminar venta completa 
CREATE PROCEDURE sp_EliminarVenta
    @id INT
AS
BEGIN
    -- Eliminar detalles
    DELETE FROM DetalleVenta
    WHERE fk_venta = @id;

    -- Eliminar venta
    DELETE FROM Ventas
    WHERE id = @id;
END;
GO

-- Crear venta completa 
CREATE PROCEDURE sp_RegistrarVentaCompleta
    @fk_cliente INT,
    @fk_producto INT,
    @cantidad INT
AS
BEGIN
    BEGIN TRY
        BEGIN TRAN;

        -- Insertar venta
        INSERT INTO Ventas (fk_cliente)
        VALUES (@fk_cliente);

        DECLARE @id_venta INT = SCOPE_IDENTITY();

        -- Insertar detalle
        INSERT INTO DetalleVenta (fk_venta, fk_producto, cantidad)
        VALUES (@id_venta, @fk_producto, @cantidad);

        COMMIT TRAN;

        SELECT @id_venta AS id_venta;
    END TRY
    BEGIN CATCH
        ROLLBACK TRAN;
        THROW;
    END CATCH
END;
GO

-- Mostrar detalles de venta completa
CREATE PROCEDURE sp_ReporteComprasClientes
    @nombreCliente VARCHAR(50) = NULL,
    @categoria VARCHAR(50) = NULL,
    @precioMin DECIMAL(10,2) = NULL,
    @precioMax DECIMAL(10,2) = NULL
AS
BEGIN
    SELECT 
        c.id AS id_cliente,
        CONCAT(c.nombre, ' ', c.apellidos) AS cliente,
        v.id AS id_venta,
        v.fecha,
        p.nombre AS producto,
        cat.nombre AS categoria,
        dv.cantidad,
        p.precio,
        (dv.cantidad * p.precio) AS total_producto,
    FROM Clientes c
    INNER JOIN Ventas v ON v.fk_cliente = c.id
    INNER JOIN DetalleVenta dv ON dv.fk_venta = v.id
    INNER JOIN Productos p ON p.id = dv.fk_producto
    INNER JOIN Categorias cat ON cat.id = p.fk_categoria
    WHERE 
        (@nombreCliente IS NULL OR CONCAT(c.nombre, ' ', c.apellidos) = @nombreCliente)
        AND (@categoria IS NULL OR cat.nombre = @categoria)
        AND (@precioMin IS NULL OR p.precio >= @precioMin)
        AND (@precioMax IS NULL OR p.precio <= @precioMax)
    ORDER BY total_gastado_cliente DESC, cliente, v.fecha;
END;
GO