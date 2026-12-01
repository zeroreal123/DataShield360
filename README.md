# DataShield 360

## Descripción del proyecto

DataShield 360 es una solución de análisis de información comercial desarrollada para Comercial Andina S.A.C. Integra herramientas de Business Intelligence (BI) y Big Data para procesar, transformar y analizar información de ventas, clientes, productos e inventario.

## Tecnologías utilizadas

- SQL Server 2025: gestión de la base de datos relacional.
- MongoDB 8.2.5: almacenamiento de documentos de ventas.
- Apache Spark 4.0.5 y PySpark 4.0.5: procesamiento de datos.
- Google Colab: ejecución de los procesos de Big Data.
- Power BI Desktop: elaboración del dashboard de análisis comercial.
- Formato Parquet con compresión Snappy: almacenamiento de los datos procesados.

## Estructura del repositorio

- `01_BI_SQLServer`: scripts de base de datos, procedimientos, desencadenadores, ETL y consultas.
- `02_BigData_MongoDB_Spark`: archivos y procesos de MongoDB y Spark.
- `03_PowerBI`: archivo del dashboard de Power BI.
- `04_Evidencias`: capturas de pantalla y resultados de las pruebas.
- `05_Documentacion`: documentación técnica y del proyecto.

## Componentes implementados

### Business Intelligence

- Base de datos relacional DataShield360.
- Modelo dimensional con dimensiones y tabla de hechos.
- Proceso ETL para cargar información al Data Warehouse.
- Consultas SQL para el análisis de ventas.
- Dashboard desarrollado en Power BI.

### Big Data

- Almacenamiento de 500 documentos de ventas en MongoDB.
- Lectura y transformación de datos mediante PySpark.
- Particionamiento de datos por año y mes.
- Exportación de resultados en formato Parquet con compresión Snappy.

## Datos del proyecto

Los datos utilizados en el proyecto son ficticios y se emplean únicamente con fines académicos.

## Consideraciones

Los scripts deben ejecutarse considerando las dependencias y el orden de creación de los objetos de la base de datos. Las rutas físicas de almacenamiento de SQL Server pueden requerir ajustes según el equipo donde se ejecute el proyecto.