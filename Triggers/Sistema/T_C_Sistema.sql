-- Archivo: Creación de triggers.
-- Se crean triggers de sistema
	-- Registro de categorias
	-- Registro de productos
	-- Registro de clientes

-- Crear categoria
create trigger TR_C_Categoria
on Categorias after insert 
as
begin
	insert into Historial (tabla, movimiento, id_registro, detalles, usuario)
	select 'Categorias', 'INSERT', i.id, CONCAT('Se insertó la categoría: ', i.nombre), USER_NAME() 
	from inserted i
end
go

-- Crear productos
create trigger TR_C_Productos 
on Productos after insert 
as
begin 
	insert into Historial (tabla, movimiento, id_registro, detalles, usuario)
	select 'Productos', 'INSERT', i.id, CONCAT('Se insertó el producto: ', i.nombre), USER_NAME()
	from inserted i
end
go

-- Crear clientes
create trigger TR_C_Cliente
on Clientes after insert 
as
begin 
	insert into Historial (tabla, movimiento, id_registro, detalles, usuario)
	select 'Clientes', 'INSERT', i.id, CONCAT('Se insertó el cliente: ', i.nombre), USER_NAME()  
	from inserted i
end 
go
