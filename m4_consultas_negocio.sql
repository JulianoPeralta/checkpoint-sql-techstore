
---==========================================================
--- Consulta 1
---==========================================================

---- Resumen de ventas Mensual
SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos
FROM ventas
GROUP BY MONTH(fecha_venta);


---- Resumen Ticket Promedio
SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    CAST(
        SUM(cantidad * precio_unitario) / COUNT(*)
        AS DECIMAL(10,2)
    ) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta);

---==========================================================
--- Consulta 2
---==========================================================

SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;


---==========================================================
--- Consulta 3
---==========================================================
SELECT
    id_cliente,
    COUNT(*) AS cantidad_compras,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;

---==========================================================
--- Consulta 4
---==========================================================
WITH facturacion_producto AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
)
SELECT
    id_producto,
    total_facturado,
    CASE
        WHEN total_facturado > (
            SELECT AVG(total_facturado)
            FROM facturacion_producto
        )
        THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM facturacion_producto
ORDER BY total_facturado DESC;

---==========================================================
--- Bloque de Cierre
---==========================================================

-- Conclusion 1:
-- El producto 1 genero $3.600, representando aproximadamente el 55% de la facturacion total.

-- Conclusion 2:
-- El producto 3 genero $1.350, representando aproximadamente el 20% de la facturacion total.

-- Conclusion 3:
-- Los productos 1 y 3 superaron el promedio de facturacion por producto, que fue de $1.074.