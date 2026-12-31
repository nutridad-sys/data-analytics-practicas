USE ventas_tech_db;
SELECT
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta);
SELECT
    IDProducto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY IDProducto
ORDER BY total_facturado DESC
LIMIT 5;
SELECT
    IDCliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY IDCliente
HAVING COUNT(*) > 1;
WITH facturacion_productos AS (
    SELECT
        IDProducto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY IDProducto
)

SELECT
    IDProducto,
    total_facturado,
    CASE
        WHEN total_facturado > (
            SELECT AVG(total_facturado)
            FROM facturacion_productos
        )
        THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM facturacion_productos;
---hallazgo 1---  Durante marzo de 2024 se registraron 10 pedidos,
-- con una facturación total de $6.444 y un ticket
-- promedio de $644,40 por compra.
--hallazgo 2--El producto 1 lideró el ranking de facturación,
-- generando $3.600, equivalente al 55,9% del total
-- facturado durante marzo.
--hallazgo 3-- El IDCliente 1 lideró el ranking de facturación represeentando un total del 40,9% del total de ventas facturadas