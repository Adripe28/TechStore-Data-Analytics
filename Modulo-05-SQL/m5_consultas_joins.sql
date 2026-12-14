USE Ventas_Tech_DB;

-- CONSULTA 1 — VISTA BASE DEL PROYECTO (INNER JOIN) --

-- Proposito: Traer mediante el uso de INNER JOIN la informacion descriptiva de las tablas dimensionales a la 
-- tabla de hecho y asi consolidar toda la informacion de venta, clientes,productos y ubicacion geografica en 
-- una sola vista. Esa consulta servirá para los analisis de Power BI.

SELECT
	vta.id_venta,
	clt.nombre,
	clt.email,
	clt.ciudad,
	clt.fecha_registro,
	pdt.nombre_producto,
	ctg.nombre_categoria,
	ctg.descripcion,
	vta.cantidad,
	vta.precio_unitario,
	vta.fecha_venta
FROM ventas AS vta 
	INNER JOIN clientes AS clt ON vta.id_cliente = clt.id_cliente
	INNER JOIN productos AS pdt ON vta.id_producto = pdt.id_producto
	INNER JOIN categorias AS ctg on pdt.id_categoria = ctg.id_categoria
	;
-- Hallazgos:
-- 1- La categoria Computacion corresponde a un 76.8% del Total Facturado siendo que 55.87% del mismo total corresponde
-- a las ventas de Laptops pro 15.
-- 2- En terminos de cantidades la cantegoria que mas vende son los accesorios, un total 17 unidades sobre 29 unidades 
-- totales vendidas. Dentro de los Accesorios el mas vendido son los Mouses inalabricos, 13 unidades vendidas.
-- 3- Buenos Aires es la ciudad con mayor % de facturacion y Córdoba y Rosario son las que mas venden en unidades.



-- CONSULTA 2 - CLIENTES SIN VENTAS (LEFT JOIN) --

-- Proposito: realizar una consulta que identifique cuales clientes ya están registrados pero toadavía no 
-- realizaron ninguna compra. la finalidad es permitir que CRM defina acciones para incentivar la realizacion 
-- de su primera compra.

SELECT
	clt.id_cliente,
	clt.nombre,
	clt.email,
	clt.ciudad,
	clt.fecha_registro
FROM clientes AS clt 
	LEFT JOIN ventas as vta ON clt.id_cliente=vta.id_cliente
WHERE vta.id_venta IS NULL;	

-- Hallazgos: Todos los cliente registrados ya realizaron alguna compra, de hecho todos han realizados mas de una compra.



-- CONSULTA 3 - PRODUCTOS SIN VENTAS (LEFT JOIN) -- 

-- Proposito: realizar una consulta que identifique cuales productos todavia no se vendieron para que el departamento 
-- comercial o Markenting defina campañas estratégicas.

SELECT
	pdt.nombre_producto,
	ctg.nombre_categoria,
	pdt.precio
FROM productos AS pdt 
	INNER JOIN categorias AS ctg ON pdt.id_categoria = ctg.id_categoria
	LEFT JOIN ventas AS vta ON pdt.id_producto=vta.id_producto
WHERE vta.id_producto IS NULL;
	
-- Hallazgos: Todos los productos registrados tienen mas de una venta. Los mouses inalambricos son los mas vendidos.  



-- CONSULTA 4 - CONSOLIDADO POR CANAL (UNION ALL) --

-- Proposito: Definir canales de ventas y consolidar la facturación a 2 canales de venta (Buenos Aires y Córdoba),
-- revisando el desempeño comercial de ambos canales.

SELECT 
	canal, SUM(Total) AS Total_canal
FROM (
	SELECT 
	clt.ciudad AS canal,
	vta.cantidad*precio_unitario AS Total
	FROM ventas AS vta INNER JOIN clientes AS clt ON vta.id_cliente=clt.id_cliente
	WHERE clt.ciudad = 'Buenos Aires'
	
UNION ALL

	SELECT 
	clt.ciudad AS canal,
	vta.cantidad*precio_unitario AS Total
	FROM ventas AS vta INNER JOIN clientes AS clt ON vta.id_cliente=clt.id_cliente
	WHERE clt.ciudad = 'Córdoba'

) AS consolidado
GROUP BY canal;

-- Hallazgos: Consolidada la facturación de los canales de venta de Buenos Aires y Córdoba la consulta nos muestra que
-- Buenos Aires tiene una facturacion muy elevada comparada a de Córdoba.
		

