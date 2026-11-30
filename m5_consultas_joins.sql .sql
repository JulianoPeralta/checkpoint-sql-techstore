SELECT * FROM ventas;
SELECT * FROM clientes;
SELECT * FROM productos;
SELECT * FROM categorias;
------------------------------------------------------------------------------
--- Consulta 1 — Vista base del proyecto (INNER JOIN)
SELECT
    v.fecha_venta,
    v.id_cliente,
    c.nombre AS nombre_cliente,
    c.ciudad,
    p.nombre_producto AS producto,
    cat.nombre_categoria AS categoria,
    v.cantidad,
    v.precio_unitario,
    v.cantidad * v.precio_unitario AS total_venta
FROM ventas v
INNER JOIN clientes c
    ON v.id_cliente = c.id_cliente
INNER JOIN productos p
    ON v.id_producto = p.id_producto
INNER JOIN categorias cat
    ON p.id_categoria = cat.id_categoria
ORDER BY v.fecha_venta;

------------------------------------------------------------------------------
--- Consulta 2 — Clientes sin ventas (LEFT JOIN) 
SELECT
    c.nombre,
    c.email,
    c.fecha_registro
FROM clientes c
LEFT JOIN ventas v
    ON c.id_cliente = v.id_cliente
WHERE v.id_cliente IS NULL;

-- Hallazgo: No se identificaron clientes sin compras registradas.

------------------------------------------------------------------------------
--- Consulta 3 — Productos sin ventas (LEFT JOIN) 
SELECT
    p.id_producto,
    p.nombre_producto,
    cat.nombre_categoria AS categoria,
    p.precio
FROM productos p
INNER JOIN categorias cat
    ON p.id_categoria = cat.id_categoria
LEFT JOIN ventas v
    ON p.id_producto = v.id_producto
WHERE v.id_producto IS NULL;

-- Hallazgo: No se identificaron productos sin ventas.

------------------------------------------------------------------------------
--- Consulta 4 — Consolidado por canal (UNION ALL)
SELECT
    canal,
    SUM(total) AS total_canal,
    COUNT(*) AS cantidad_ventas
FROM (
    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Online' AS canal
    FROM ventas
    WHERE fecha_venta < '2024-03-10'

    UNION ALL

    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        'Presencial' AS canal
    FROM ventas
    WHERE fecha_venta >= '2024-03-10'
) AS consolidado
GROUP BY canal
ORDER BY total_canal DESC;
