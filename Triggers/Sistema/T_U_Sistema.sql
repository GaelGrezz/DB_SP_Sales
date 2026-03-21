-- Archivo: Creación de triggers de sistema.
-- Se crean triggers para los métodos de actualizar.

-- Categoria
create trigger TR_U_Categoria
on Categorias after update 
as 
begin 
	insert into Historial(tabla, movimiento, id_registro, detalles, usuario)
	select 'Categorias', 'UPDATE', i.id, CONCAT('Se actualizó la categoría: ', i.nombre), USER_NAME()
	from inserted i
END 
go

-- Producto
create trigger TR_U_Producto
on Productos after update 
as 
begin 
	insert into Historial(tabla, movimiento, id_registro, detalles, usuario)
	select 'Productos', 'UPDATE', i.id, CONCAT('Se actualizó el producto: ', i.nombre), USER_NAME()
	from inserted i
END 
go

-- Cliente
create trigger TR_U_Cliente
on Clientes after update 
as 
begin 
	insert into Historial(tabla, movimiento, id_registro, detalles, usuario)
	select 'Clientes', 'UPDATE', i.id, CONCAT('Se actualizó el cliente: ', i.nombre), USER_NAME()
	from inserted i
END 
go

