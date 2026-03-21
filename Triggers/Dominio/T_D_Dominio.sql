-- Archivo: Creación de triggers de dominio.
-- Se crean triggers para los métodos de eliminar.

-- Ventas
create trigger TR_D_Venta
on Ventas after delete
as 
begin
	insert into HistorialVentas (id_venta, movimiento, detalles)
	select d.id, 'DELETE', CONCAT('Se eliminó la venta del cliente: ', d.fk_cliente) 
	from deleted d
end
go

-- Detalle de ventas
create trigger TR_D_DetalleVenta
on DetalleVenta after delete 
as
begin
	INSERT INTO HistorialVentas (id_venta, movimiento, detalles, usuario)
    SELECT 
        d.fk_venta,
        'DELETE',
        CONCAT('Se eliminó el producto ', d.fk_producto, ' de la venta'),
        USER_NAME()
    FROM deleted d;
end
go