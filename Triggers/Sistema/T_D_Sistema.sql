-- Archivo: Creación de triggers de sistema.
-- Se crean triggers para los métodos de eliminar.

-- Categoria
create trigger TR_D_Categoria
on Categorias after delete
as 
begin 
	insert into Historial(tabla, movimiento, id_registro, detalles, usuario)
	select 'Categorias', 'DELETE', i.id, CONCAT('Se eliminó la categoría: ', i.nombre), USER_NAME()
	from inserted i
END 
go

-- Producto
create trigger TR_D_Producto
on Productos after delete
as 
begin 
	insert into Historial(tabla, movimiento, id_registro, detalles, usuario)
	select 'Productos', 'DELETE', i.id, CONCAT('Se eliminó el producto: ', i.nombre), USER_NAME()
	from inserted i
END 
go

-- Cliente
create trigger TR_D_Cliente
on Clientes after delete
as 
begin 
	insert into Historial(tabla, movimiento, id_registro, detalles, usuario)
	select 'Clientes', 'DELETE', i.id, CONCAT('Se eliminó el cliente: ', i.nombre), USER_NAME()
	from inserted i
END 
go

