-- Archivo: Creación de triggers.
-- Se crean triggers de dominio
	-- Registro de ventas
	-- Registro de detalle de ventas

-- Crear venta
create trigger TR_C_Venta
on Ventas after insert
as
begin 
	insert into HistorialVentas (id_venta, movimiento, detalles)
	select i.id, 'INSERTED', CONCAT('Se registró la venta para el cliente: ', i.fk_cliente) 
	from inserted i
end
go

create trigger TR_C_DetalleVenta
on DetalleVenta after insert
as
begin
	insert into HistorialVentas (id_venta, movimiento, detalles)
	select i.fk_venta, 'INSERT', CONCAT('Se agregó el producto: ', i.fk_producto, ' cantidad: ', i.cantidad)
	from inserted i
end
go
