-- Archivo: Creación de procedures de sistema.
-- Se crea un procedure para CRUD por cada tabla.
	-- CRUP de categorias
	-- CRUD de productos
	-- CRUD de clientes

-- ## Categorias
-- Mostrar categorias
create procedure sp_ObtenerCategorias
as begin
	select * from Categorias
end
go

-- Insertar categoria
create procedure sp_InsertarCategoria
	@nombre varchar(20)
as begin
	insert into Categorias (nombre) 
	values (@nombre)
end
go


-- Actualizar categoria
create procedure sp_ActualizarCategoria 
	@id int,
	@nombre varchar(20)
as begin
	update Categorias
	set nombre = @nombre
	where id = @id
end 
go

-- Eliminar categoería
create procedure sp_EliminarCategoria 
	@id int,
	@estatus bit
as begin
	update Categorias 
	set estatus = @estatus
	where id = @id
end
go

-- ## Productos
-- Crear procedimiento
create procedure sp_ObtenerProductos
as 
begin 
    select p.id, p.nombre, p.precio, c.nombre as categoria
    from Productos p
    inner join Categorias c ON p.fk_categoria = c.id;
end;
go

-- Insertar procedure
create procedure sp_InsertarProducto
    @nombre VARCHAR(20),
    @precio DECIMAL(10,2),
    @fk_categoria INT
as
begin
    insert into Productos (nombre, precio, fk_categoria)
    values (@nombre, @precio, @fk_categoria);
end;
go

-- Actualizar
create procedure sp_ActualizarProducto
    @id int,
    @nombre varchar(20),
    @precio decimal(10,2),
    @fk_categoria int
as
begin
    UPDATE Productos
    SET nombre = @nombre,
        precio = @precio,
        fk_categoria = @fk_categoria
    WHERE id = @id;
end;
go

-- Eliminar producto
create procedure sp_EliminarProducto
    @id int
as
begin
    delete from Productos
    where id = @id;
end;
go

-- # Clientes
-- Obtener clientes
create procedure sp_ObtenerClientes
as begin
    select * from Clientes
end;
go

-- Insertar clientes
CREATE PROCEDURE sp_InsertarCliente
    @nombre VARCHAR(20),
    @apellidos VARCHAR(20),
    @correo VARCHAR(50),
    @passwd VARCHAR(200)
AS
BEGIN
    INSERT INTO Clientes (nombre, apellidos, correo, passwd)
    VALUES (@nombre, @apellidos, @correo, @passwd);
END;
GO


-- Actualizar cliente
CREATE PROCEDURE sp_ActualizarCliente
    @id INT,
    @nombre VARCHAR(20),
    @apellidos VARCHAR(20),
    @correo VARCHAR(50),
    @passwd VARCHAR(200)
AS
BEGIN
    UPDATE Clientes
    SET nombre = @nombre,
        apellidos = @apellidos,
        correo = @correo,
        passwd = @passwd
    WHERE id = @id;
END;
GO

-- Eliminar cliente
CREATE PROCEDURE sp_EliminarCliente
    @id INT
AS
BEGIN
    DELETE FROM Clientes
    WHERE id = @id;
END;
GO