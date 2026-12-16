CREATE database if not exists sample_superstore_arg;
use sample_superstore;

cREATE TABLE clientes (
id_cliente varchar(20) primary key NOT NULL,
nombre_cliente VARCHAR (70) NOT NULL,
segmento VARCHAR (50)
);

CREATE TABLE pedidos (
id_pedido varchar(20) primary key NOT NULL,
fecha_pedido date NOT NULL,
fecha_envio	date not null,
tipo_envio  varchar (40) not null,
provincia varchar(40),
id_cliente varchar(20),
FOREIGN KEY (id_cliente) references clientes(id_cliente) on update cascade on delete cascade
);

CREATE TABLE productos(
id_producto	varchar(20) primary key NOT NULL,
nombre_producto	varchar(250) not null,
categoria varchar(70) not null,
subcategoria varchar(70) not null
);

CREATE TABLE detalle_pedidos (
id_detalle_pedido int primary key auto_increment,
cantidad INT NOT NULL,
importe_venta DECIMAL(8,2) not null,
id_pedido varchar(20),
id_producto	varchar(20),
FOREIGN KEY (id_pedido) references pedidos(id_pedido) on update cascade on delete cascade,
FOREIGN KEY (id_producto) references productos(id_producto) on update cascade on delete cascade
);

ALTER TABLE detalle_pedidos
modify COLUMN importe_venta DECIMAL(12,4) NOT NULL;

TRUNCATE TABLE superstore_final;

LOAD DATA LOCAL INFILE
'C:/Users/anita/OneDrive/Desktop/SQL/Superstore_final_validado.csv'
INTO TABLE superstore_final
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ';'
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) AS total_registros
FROM superstore_final;

INSERT INTO clientes (id_cliente, nombre_cliente, segmento)
SELECT DISTINCT id_cliente, nombre_cliente, segmento
FROM superstore_final;

INSERT INTO productos (id_producto, nombre_producto, categoria, subcategoria)
SELECT DISTINCT id_producto, nombre_producto, categoria, subcategoria
FROM superstore_final;

INSERT INTO pedidos (id_pedido, fecha_pedido, fecha_envio, tipo_envio, provincia, id_cliente)
SELECT DISTINCT id_pedido, fecha_pedido, fecha_envio, tipo_envio, provincia, id_cliente
FROM superstore_final;

INSERT INTO detalle_pedidos (cantidad, importe_venta, id_pedido, id_producto)
SELECT cantidad, importe_venta, id_pedido, id_producto
FROM superstore_final;
-- -----------------------------------------------------------------------------
