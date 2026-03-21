-- Archivo: Creación de relaciones
-- Se crean tablas.
-- Se definen relaciones

create table Categorias(
	id int primary key identity(1,1),
	nombre varchar(50) not null,
	estatus bit default 1,
) 
go

create table Productos(
	id int primary key identity(1,1),
	nombre varchar(20) not null,
	precio decimal(10,2) not null,
	fk_categoria int not null,
	constraint fk_categoria foreign key (fk_categoria) references Categorias(id)
)
go

create table Clientes(
	id int primary key identity(1,1),
	nombre varchar(20) not null,
	apellidos varchar(20) not null,
	correo varchar(50) not null,
	passwd varchar(200) not null,
)
go

create table Ventas(
	id int primary key identity (1,1),
	fecha datetime not null default getdate(),
	fk_cliente int not null,
	constraint fk_cliente foreign key (fk_cliente) references Clientes(id),
)
go

create table DetalleVenta(
	id int primary key identity(1,1),
	fk_venta int not null,
	fk_producto int not null, 
	cantidad int not null, 
	constraint fk_venta foreign key (fk_venta) references Ventas(id),
	constraint fk_producto foreign key (fk_producto) references Productos(id)
)
go

-- ### Crear tabla de historial ### --
create table Historial(
	id int primary key identity (1,1),
	tabla varchar(20) not null, 
	movimiento varchar(20) not null,
	id_registro int null,
	detalles varchar(255) null,
	fecha datetime not null default getdate(),
	usuario varchar(50) null,
)
go

create table HistorialVentas(
	id int primary key identity(1,1),
	id_venta int not null,
	movimiento varchar(50),
	detalles varchar(255) null,
	fecha datetime not null default getdate(),
	usuario varchar(50) null
)
go
