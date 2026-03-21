EXEC sp_InsertarCliente 'Luis', 'Pérez Torres', 'luis@gmail.com', 'pass2024';
EXEC sp_InsertarCliente 'Ana', 'Gómez Díaz', 'ana@gmail.com', 'qwerty';
EXEC sp_InsertarCliente 'Jorge', 'Santos Vega', 'jorge@gmail.com', 'admin123';

EXEC sp_InsertarCategoria 'Electrónica';
EXEC sp_InsertarCategoria 'Hogar';
EXEC sp_InsertarCategoria 'Ropa';
EXEC sp_InsertarCategoria 'Juguetes';

EXEC sp_InsertarProducto 'Laptop Lenovo', 14500.00, 1;
EXEC sp_InsertarProducto 'Audífonos Sony', 1200.00, 1;
EXEC sp_InsertarProducto 'Cafetera Oster', 850.00, 2;
EXEC sp_InsertarProducto 'Playera Nike', 450.00, 3;
EXEC sp_InsertarProducto 'Muñeca Barbie', 750.00, 4;

-- Usuario Luis compra una laptop
EXEC sp_RegistrarVentaCompleta 
    @fk_cliente = 1,
    @fk_producto = 1,
    @cantidad = 1;

-- Usuario Ana compra dos muñecas
EXEC sp_RegistrarVentaCompleta 
    @fk_cliente = 2,
    @fk_producto = 5,
    @cantidad = 2;

-- Usuario Jorge compra una cafetera
EXEC sp_RegistrarVentaCompleta 
    @fk_cliente = 3,
    @fk_producto = 3,
    @cantidad = 1;

EXEC sp_ActualizarCliente 1, 'Luis', 'Pérez Torres', 'luis_actualizado@gmail.com', 'pass2024';

EXEC sp_ActualizarCategoria 3, 'Ropa y Accesorios';

EXEC sp_ObtenerCategorias;

EXEC sp_ObtenerProductos;

EXEC sp_ObtenerClientes;

EXEC sp_ObtenerVentas;

EXEC sp_ObtenerDetalleVenta @id_venta = 1;

EXEC sp_ReporteComprasClientes @nombreCliente = 'Luis Pérez Torres';

EXEC sp_ReporteComprasClientes @categoria = 'Electrónica';

EXEC sp_ReporteComprasClientes @precioMin = 500, @precioMax = 2000;

EXEC sp_ReporteComprasClientes 
    @nombreCliente = 'Ana Gómez Díaz',
    @categoria = 'Juguetes',
    @precioMin = 500;

EXEC sp_ReporteComprasClientes;
