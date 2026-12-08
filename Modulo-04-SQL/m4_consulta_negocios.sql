USE Ventas_Tech_DB

-- Consulta 1 — Resumen ejecutivo mensual --

SELECT 
	MONTH(fecha_venta) AS MES,
	SUM(cantidad*precio_unitario) AS TT_FACT,
	COUNT(id_venta) as Cant_Vta,
	AVG(cantidad*precio_unitario) AS TKT_PROM
	FROM ventas
	GROUP BY MONTH(fecha_venta);



-- Consulta 2 — Ranking de productos --

SELECT TOP 5
	id_producto,
	SUM(cantidad) AS Unidades_Vendidas,
	SUM(cantidad*precio_unitario) AS Total_Facturado
FROM ventas
GROUP BY id_producto
ORDER BY Total_Facturado DESC;



-- Consulta 3 — Clientes recurrentes -- 

SELECT
    id_cliente,
    COUNT(*) AS CANT_PEDIDOS,
    SUM(cantidad * precio_unitario) AS TOTAL_GASTADO
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1;



-- Consulta 4 — Productos por encima/por debajo del promedio --

WITH FACTURACION_PRODUCTOS AS
(
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS TOTAL_FACTURADO
    FROM ventas
    GROUP BY id_producto
)

SELECT
    id_producto,
    TOTAL_FACTURADO,
    CASE WHEN TOTAL_FACTURADO >
            (SELECT AVG(TOTAL_FACTURADO)
             FROM FACTURACION_PRODUCTOS)
        THEN 'Por encima'
        ELSE 'Por debajo'
    END AS CLASIFICACION
FROM FACTURACION_PRODUCTOS
ORDER BY TOTAL_FACTURADO DESC;



-- BLOQUE DE CIERRE - HALLAZGOS --

-- HALLAZGO 1:
-- Dos productos (1 y 3) superan el promedio de factuacion y representan aproximandamente
-- un 77% del Total Facturado, siendo el producto 1 el producto mas vendido del portafolio
-- con mas de 50% del total facturado (55,8%).

-- HALLAZGO 2:
-- El producto 2 el producto mas vendido en cuanto a unidades con un total de 13 unidades
-- vendidas, pero solo representa un 5,65% del total facturado.

-- HALLAZGO 3:
-- El total de clientes registrados durante el mes realizaron mas de un pedido,
-- siendo que las compras de 2 clientes (cliente 1 y 5) representan mas de 73% del 
-- total facturado en el mes.

-- FIN --
