use sample_superstore_arg;
-- Top 5 clientes por gasto total (GROUP BY + SUM
SELECT c.id_cliente,
    c.nombre_cliente AS Nombre_Cliente,
    SUM(dp.importe_venta) AS Total_gastado
FROM clientes c
INNER JOIN pedidos p ON c.id_cliente = p.id_cliente
INNER JOIN detalle_pedidos dp ON dp.id_pedido = p.id_pedido
GROUP BY c.id_cliente, c.nombre_cliente
ORDER BY Total_gastado DESC
LIMIT 5;

-- Ventas totales por mes (funciones de fecha)
SELECT
    YEAR(p.fecha_pedido) AS anio,
    MONTH(p.fecha_pedido) AS mss,
    SUM(dp.importe_venta) AS total_ventas
FROM pedidos p
INNER JOIN detalle_pedidos dp
    ON p.id_pedido = dp.id_pedido
GROUP BY anio, mss
ORDER BY anio ASC, mss ASC;

-- 3 productos menos vendidos
SELECT
    pr.id_producto,
    pr.nombre_producto,
    SUM(dp.cantidad) AS total_vendido
FROM productos pr
INNER JOIN detalle_pedidos dp
    ON pr.id_producto = dp.id_producto
GROUP BY pr.id_producto, pr.nombre_producto
ORDER BY total_vendido ASC, pr.id_producto ASC
LIMIT 3;

-- Ranking de pedidos por categoría con RANK() (Window Function).
SELECT
    pr.categoria,
    COUNT(DISTINCT dp.id_pedido) AS total_pedidos,
    RANK() OVER (
        ORDER BY COUNT(DISTINCT dp.id_pedido) DESC
    ) AS ranking
FROM productos pr
INNER JOIN detalle_pedidos dp
    ON pr.id_producto = dp.id_producto
GROUP BY pr.categoria
ORDER BY ranking ASC;

-- ----------------------------------------------------------
select * from pedidos 
where fecha_pedido IS NULL OR fecha_envio IS NULL;
select * from detalle_pedidos 
where cantidad IS NULL OR importe_venta IS NULL;

SELECT
    id_detalle_pedido,
    COALESCE(importe_venta, 0) AS importe_venta,
    COALESCE(cantidad, 0) AS cantidad
FROM detalle_pedidos;

-- 