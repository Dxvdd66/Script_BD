create database tienda;
use tienda;

create table clientes (
id_cliente INT Primary key auto_increment,
nombre varchar(20),
correo varchar(255)
);

create table administradores (
id_admin INT primary key auto_increment,
nombre varchar(20)
);

create table categorias (
id_categoria INT primary key auto_increment,
nombre varchar(20)
);

create table subcategorias (
id_subcategoria INT primary key auto_increment,
nombre varchar(20),
id_categoria INT,
foreign key (id_categoria) references categorias(id_categoria)
);

create table proveedores (
id_proveedor INT primary key auto_increment,
nombre varchar(20),
nit int
);

create table productos (
id_producto INT primary key auto_increment,
nombre varchar(20),
precio decimal (10,2),
fecha_i date,
id_subcategoria int,
id_proveedor int,
foreign key (id_subcategoria) references subcategorias(id_subcategoria),
foreign key (id_proveedor) references proveedores(id_proveedor)
);

create table ventas (
id_venta int primary key auto_increment,
fecha date,
total decimal(10,2),
id_cliente int,
id_admin int,
foreign key (id_cliente) references clientes(id_cliente),
foreign key (id_admin) references administradores(id_admin)
);

create table detalle_ventas (
id_detVentas int primary key auto_increment,
cantidad int,
precio_unidad decimal(10,2),
subtotaL decimal(10,2),
id_venta int,
id_producto int,
foreign key (id_venta) references ventas(id_venta),
foreign key (id_producto) references productos(id_producto)
);

insert into clientes(nombre, correo)
values('carlos', 'carlos@gmail.com'),
('juan', 'juan@gmail.com'),
('daniel', 'daniel@gmail.com');

insert into administradores(nombre)
values('maria'),
('martin'),
('amauri');

insert into categorias(nombre)
values('telefonos'),
('computadores'),
('televisores');

insert into subcategorias(nombre, id_categoria)
values('iphone', 1),
('lenovo', 2),
('sony', 3);

insert into proveedores(nombre, nit)
values('rene', 1234567890 ),
('valentina', 0987654321),
('manuel', 1029673946);

insert into productos(nombre, precio, fecha_i, id_subcategoria, id_proveedor)
values('chumbimba', 20000, '2012-01-02', 1, 2),
('televisor', 15000, '2012-01-02', 2, 1),
('iphone', 40000, '2012-01-02', 3, 3);

insert into ventas(fecha, total, id_cliente, id_admin)
values('2026-02-01', 20000, 1, 2),
('2026-02-01', 10000, 2, 1),
('2026-02-01', 3, 2, 3);

insert into detalle_ventas(cantidad, precio_unidad, subtotal, id_venta, id_producto)
values(3, 1000, 150000, 1, 2),
(7, 1500, 40000, 2, 1),
(9, 2000, 400000, 3, 3);


select * from productos;




select p.nombre as producto,
c.nombre as categoria,
s.nombre as subcategoria
from productos as p
inner join subcategorias as s
on p.id_subcategoria = s.id_subcategoria
inner join categorias as c
on s.id_categoria = c.id_categoria
order by p.fecha_i desc;



select cl.nombre as cliente,
a.nombre as administrador,
v.total as total,
v.fecha as fecha
from ventas as v
inner join clientes as cl
on v.id_cliente = cl.id_cliente 
inner join administradores as a
on v.id_admin = a.id_admin
order by v.fecha desc;

select p.nombre as producto,
dv.cantidad as cantidad,
dv.precio_unidad as precio_unitario,
dv.subtotal as subtotal
from detalle_ventas as dv
inner join productos as p
on dv.id_producto = p.id_producto
where dv.id_venta =1;

select p.nombre as producto,
pr.nombre as proveedor,
pr.nit as nit
from productos as p
inner join proveedores as pr
on p.id_proveedor = pr.id_proveedor;

select  c.nombre as categoria,
SUM(dv.subtotal) as total_vendido
from detalle_ventas as dv
inner join productos as p
on dv.id_producto = p.id_producto
inner join subcategorias as s
on p.id_subcategoria = s.id_subcategoria
inner join categorias as c
on s.id_categoria = c.id_categoria
group by c.nombre;

