# Prácticas de análisis de datos

Repositorio de prácticas y entregas de la carrera de Analista de Datos (módulo Data Analytics). Proyecto integrador: **RetailPro**.

## Contenido

| Archivo | Descripción |
|---|---|
| `ventas_tech_db.sql` | Script de ingeniería de datos de la base `Ventas_Tech_DB`: 4 tablas (`categorias`, `clientes`, `productos`, `ventas`), 25 registros y consultas de validación. Modelo relacional en 3NF. |
| `m4_consultas_negocio.sql` | 4 consultas de negocio sobre `ventas`: resumen mensual, ranking de productos, clientes recurrentes y productos por encima/por debajo del promedio, más 3 hallazgos. |
| `ddl_dml_bodega.sql` | Práctica DDL/DML de la base de inventario BodegaTech. |
| `modulo2_unidad1_diseno.sql` | Práctica de diseño de tablas `clientes` y `productos`. |

## Motor

SQL Server (SQL Server Express + SSMS).

## Cómo ejecutar `ventas_tech_db.sql` en SSMS

1. Conectarse a la instancia (por ejemplo `.\SQLEXPRESS`).
2. Abrir una consulta nueva y crear la base (una sola vez):
   ```sql
   CREATE DATABASE Ventas_Tech_DB;
   ```
3. Seleccionar `Ventas_Tech_DB` en el desplegable de bases de datos (o ejecutar `USE Ventas_Tech_DB;`).
4. Abrir `ventas_tech_db.sql` (File > Open > File) y ejecutarlo con **F5**.
5. Verificar en la sección de validación que los `SELECT` devuelven **4, 5, 6 y 10 filas** (`categorias`, `clientes`, `productos`, `ventas`).

El script es reejecutable: los `DROP TABLE IF EXISTS` eliminan las tablas en orden inverso a sus dependencias, por lo que se puede correr varias veces sin errores.

## Cómo ejecutar `m4_consultas_negocio.sql`

Con la base `Ventas_Tech_DB` ya cargada, abrir el archivo en SSMS y ejecutarlo con **F5**. Devuelve cuatro resultados, uno por consulta.

## Autor

Osvaldo Biazzi
