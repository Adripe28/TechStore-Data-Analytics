# Módulo 5 - Consultas con JOINs para el proyecto

## Proyecto TechStore - Data Analytics

### Objetivo

Cruzar diferentes tablas de la base de datos Ventas_Tech_DB
para enriquecer el análisis de negocio y preparar la fuente
de datos principal para el futuro dashboard en Power BI.

### Consultas desarrolladas

1. Vista base del proyecto (INNER JOIN).
   - Integración de ventas, clientes, productos y dimensiones.
   - Cálculo del total de venta.

2. Clientes sin ventas (LEFT JOIN).
   - Identificación de clientes registrados que aún no
     realizaron ninguna compra.
   - Información de apoyo para el área de CRM.

3. Productos sin ventas (LEFT JOIN).
   - Identificación de productos del catálogo sin
     movimientos de ventas.
   - Información de apoyo para el área de producto.

4. Consolidado por canal (UNION ALL).
   - Consolidación de ventas según su origen.
   - Comparación de la facturación por canal.

### Conceptos SQL aplicados

- INNER JOIN.
- LEFT JOIN.
- UNION ALL.
- Relaciones entre tablas mediante PK y FK.
- Identificación de valores NULL mediante IS NULL.
- Funciones de agregación.
- Agrupación de datos mediante GROUP BY.
- Subconsultas.
- Alias de tablas y columnas.
- Columnas calculadas y valores literales.

### Análisis de negocio

Cada consulta incluye su propósito y un hallazgo de
negocio basado en los resultados obtenidos.

El análisis está orientado a:

- Integración de información comercial.
- Identificación de oportunidades de activación de clientes.
- Detección de productos sin movimiento.
- Comparación de facturación por origen.
- Preparación de datos para Business Intelligence.

### Herramientas utilizadas

- Microsoft SQL Server.
- SQL Server Management Studio (SSMS).
- GitHub.

### Archivo del entregable

- m5_consultas_joins.sql
