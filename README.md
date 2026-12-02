# DataShield 360

Sistema de análisis comercial mediante Business Intelligence y Big Data para Comercial Andina S.A.C.

## 1. Descripción del proyecto

DataShield 360 es un proyecto académico que integra tecnologías de bases de datos, procesamiento de grandes volúmenes de información y visualización de indicadores comerciales. Su finalidad es organizar y analizar información de ventas, clientes, productos, sucursales e inventario.

Los datos utilizados son ficticios y tienen fines académicos.

## 2. Tecnologías utilizadas

| Tecnología | Versión o entorno |
|---|---|
| SQL Server | 2025 |
| MongoDB Server | 8.2.5 |
| MongoDB Compass | 1.53.3 |
| Python | 3.13 |
| Apache Spark | 4.0.5 |
| PySpark | 4.0.5 |
| Google Colab | Entorno de ejecución |
| Power BI Desktop | 2.155.756.0 (64 bits) |
| Almacenamiento | JSON y Parquet con compresión Snappy |

## 3. Estructura del repositorio

- `01_BI_SQLServer/`: scripts SQL de la solución BI.
- `02_BigData_MongoDB_Spark/`: archivos JSON, notebook PySpark y resultados Parquet.
- `03_PowerBI/`: archivo del dashboard.
- `README.md`: documentación general del proyecto.

## 4. Requisitos previos

Para revisar y reproducir los componentes del proyecto se requiere:

- SQL Server 2025 o una versión compatible.
- MongoDB Server y MongoDB Compass.
- Una cuenta de Google para utilizar Google Colab.
- Un entorno compatible con Python, Apache Spark y PySpark.
- Power BI Desktop para abrir el dashboard.

Las versiones indicadas corresponden al entorno utilizado durante el desarrollo del proyecto.

## 5. Ejecución de la solución BI

1. Abrir SQL Server Management Studio y conectarse a una instancia de SQL Server.
2. Abrir y revisar el script `DataShield360_Portable.sql`, ubicado en `01_BI_SQLServer/01_Base_de_Datos_y_Tablas/`.
3. Ejecutar el script para crear la base de datos y sus objetos.
4. Revisar los procedimientos almacenados y el trigger de auditoría ubicados en sus respectivas carpetas.
5. Ejecutar el proceso ETL mediante el procedimiento almacenado `sp_EjecutarETL`, después de contar con los datos de origen necesarios.
6. Ejecutar `Consultas_Validacion_DataShield360.sql`, ubicado en `01_BI_SQLServer/05_Consultas_y_Pruebas/`, para revisar los registros y los indicadores del Data Warehouse.
7. Abrir el archivo `.pbix` de la carpeta `03_PowerBI/` con Power BI Desktop para consultar el dashboard.

**Nota:** El script de estructura crea los objetos de la base de datos, pero no incorpora los registros de datos de prueba. Para reproducir los resultados numéricos se necesitan también los datos de origen utilizados en el proyecto.

## 6. Ejecución de la solución Big Data

1. Abrir Google Colab.
2. Cargar el notebook `Procesamiento_BigData_DataShield360.ipynb`, ubicado en `02_BigData_MongoDB_Spark/03_Spark_PySpark/`.
3. Cargar el archivo `Ventas_DataShield360.json`, ubicado en `02_BigData_MongoDB_Spark/02_Exportacion_JSON/`.
4. Ejecutar las celdas del notebook en orden para leer los documentos JSON, transformar las fechas y generar las columnas de año y mes.
5. Ejecutar el proceso de escritura en formato Parquet, particionado por año y mes y utilizando compresión Snappy.
6. Verificar que se hayan procesado los 500 documentos.
7. Consultar los resultados almacenados en `02_BigData_MongoDB_Spark/04_Resultados_Parquet/`.

El procesamiento con PySpark se ejecutó en modo local mediante `local[*]`.

## 7. Reproducción del experimento de particiones

El experimento compara el tiempo promedio de procesamiento de 500 registros utilizando una configuración de una partición y otra de cuatro particiones.

Para reproducirlo:

1. Abrir el notebook de PySpark.
2. Ubicar las celdas correspondientes al experimento de comparación de particiones.
3. Ejecutar las pruebas con una y cuatro particiones, respetando las condiciones y repeticiones descritas en el informe.
4. Comparar los tiempos promedio obtenidos.

Los resultados registrados fueron:

| Configuración | Registros | Tiempo promedio |
|---|---:|---:|
| 1 partición | 500 | 0.318978 segundos |
| 4 particiones | 500 | 0.322579 segundos |

En el entorno de prueba utilizado, la configuración de cuatro particiones no produjo una mejora en el tiempo promedio de ejecución.

## 8. Resultados principales

- 500 documentos de ventas procesados en MongoDB y PySpark.
- 999 registros en la tabla de hechos `FactVentas`.
- 100 clientes, 30 productos y 5 sucursales en el modelo dimensional.
- Dashboard de Power BI con indicadores de ventas, unidades, operaciones y stock.

## 9. Consideraciones

- Los datos son ficticios y se utilizan exclusivamente con fines académicos.
- El procesamiento de Spark se realizó en modo local, no en un clúster multinodo.
- Los resultados de rendimiento corresponden al entorno de ejecución utilizado y pueden variar en otros equipos.
- La reproducción completa de los resultados requiere los archivos y datos de origen correspondientes.
