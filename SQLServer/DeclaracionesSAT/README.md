# DeclaracionesSAT

Proyecto de práctica con SQL Server para preparar y analizar declaraciones mensuales de personas físicas y morales entre 2010 y 2026. El flujo carga los datos desde un CSV, valida su contenido, crea una tabla final y realiza consultas descriptivas básicas.

---

## Objetivo

Practicar tareas de preparación y análisis de datos en SQL Server:

* Crear una base de datos y tablas de staging y finales.
* Importar y validar datos desde un archivo CSV.
* Analizar los totales anuales y el comportamiento mensual de las declaraciones.
* Comparar la evolución y participación de personas físicas y morales.

---

## Fuente de datos

* Datos abiertos de **Declaraciones y pagos**, publicados en el portal de Datos Abiertos de México:
  [https://www.datos.gob.mx/dataset/declaraciones_y_pagos/resource/fbf4d106-e5b2-4b7e-9524-1fdf3631154e](https://www.datos.gob.mx/dataset/declaraciones_y_pagos/resource/fbf4d106-e5b2-4b7e-9524-1fdf3631154e).
* Archivo `decanuatipcon_oct26.csv`, incluido en la carpeta `Datos`.
* Contiene declaraciones mensuales desde 2010 hasta octubre de 2026.
* Cada registro contiene el ejercicio, el mes y las cantidades de declaraciones de personas físicas y morales.
* El archivo tiene 202 filas de datos, sin contar el encabezado.

---

## Tecnologías utilizadas

* SQL Server 2025 Developer Edition.
* SQL Server Management Studio (SSMS).
* Transact-SQL (T-SQL).

---

## Análisis realizado

* Revisión de la configuración de la instancia y de la base de datos.
* Carga inicial del CSV en una tabla de staging, conservando los valores como texto.
* Validación de meses, cobertura por año, duplicados y valores numéricos.
* Conversión de los datos a tipos adecuados en `dbo.declaraciones`, con clave primaria y restricción para el número de mes.
* Comparación de filas y totales entre staging y la tabla final.
* Cálculo de totales por año, promedios por mes, máximos mensuales y porcentaje anual de personas morales.

---

## Scripts

Ejecutar los scripts de la carpeta `sql` en orden numérico:

| Archivo | Qué hace |
|---|---|
| `01_crear_db_y_staging.sql` | Consulta la instancia, crea `DeclaracionesSAT` y define `dbo.stg_declaraciones`. |
| `02_importar_csv.sql` | Importa el CSV a staging y revisa el conteo, algunas filas y los años inválidos. |
| `03_validar_staging.sql` | Revisa la cobertura mensual y anual, duplicados y valores numéricos no enteros o inválidos. |
| `04_crear_tabla_final.sql` | Crea `dbo.declaraciones`, convierte los datos de staging y compara filas y totales entre ambas tablas. Si la tabla final ya existe, la elimina y la vuelve a crear. |
| `05_analisis_basico.sql` | Consulta totales por año, promedios por mes, los cinco meses con más declaraciones de personas físicas y el porcentaje anual correspondiente a personas morales. |

---

## Insights

* **Cobertura:** se cargaron 202 filas, desde enero de 2010 hasta octubre de 2026. El año 2026 contiene diez meses, mientras que los años anteriores tienen doce.
* **Integridad:** no se encontraron duplicados de ejercicio y mes. La tabla final usa `(ejercicio, mes_num)` como clave primaria; sus 202 filas y sus totales coinciden con staging.
* **Totales de la serie:** se registran 145,086,135 declaraciones de personas físicas y 18,238,656 de personas morales.
* **Evolución anual:** las declaraciones de personas físicas pasaron de aproximadamente 3.1 millones en 2010 a 17.2 millones en 2025. Las de personas morales aumentaron de aproximadamente 0.70 a 1.30 millones.
* **Comportamiento mensual:** abril destaca para personas físicas, con un promedio aproximado de 5.57 millones; marzo presenta el promedio más alto para personas morales, con aproximadamente 503 mil.
* **Máximos de personas físicas:** los cinco meses con valores más altos corresponden a abriles de 2022 a 2026; abril de 2025 es el máximo, con alrededor de 12.5 millones. Esto sugiere un patrón recurrente, aunque debe contrastarse con la fuente.
* **Participación de personas morales:** disminuyó de 18.3% en 2010 a 7.05% en 2025. El 7.68% de 2026 no es directamente comparable porque ese año solo contiene diez meses.
* La posible relación entre los picos mensuales y los plazos de declaración es una hipótesis; no se confirma únicamente con estos datos.

---

## Conceptos aplicados

* Creación de bases de datos y tablas.
* Carga masiva con `BULK INSERT` y uso de tablas de staging.
* Validación de dominios, duplicados y conversiones con `TRY_CAST`.
* Tipos de datos, claves primarias y restricciones `CHECK`.
* Agregaciones con `GROUP BY`, `SUM` y `AVG`.
* Ordenamiento cronológico mediante el número de mes y consultas con `TOP`.

---

## Cómo ejecutar

1. Contar con SQL Server y SSMS. El proyecto se probó en SQL Server 2025 Developer Edition.
2. Abrir en SSMS los scripts de la carpeta `sql`.
3. En `02_importar_csv.sql`, cambiar la ruta de `BULK INSERT` (`C:\Datos\decanuatipcon_oct26.csv`) por la ubicación del CSV en el equipo.
4. Verificar que la cuenta del servicio de SQL Server tenga permiso de lectura sobre el archivo y su carpeta.
5. Ejecutar los scripts `01`, `02`, `03`, `04` y `05` en ese orden.

El script `04_crear_tabla_final.sql` elimina y recrea `dbo.declaraciones` si ya existe; al ejecutarlo nuevamente reemplaza el contenido de esa tabla y conserva `dbo.stg_declaraciones`. La ruta de `BULK INSERT` se resuelve desde el equipo donde se ejecuta el servicio de SQL Server, que puede ser distinto al equipo donde se abre SSMS.

---

## Enfoque del proyecto

Este proyecto se enfoca en practicar el flujo de carga, validación, transformación y análisis descriptivo de datos en SQL Server. Las consultas permiten observar tendencias y patrones mensuales, pero no establecen las causas de esos cambios.

---

## Limitaciones

* Los datos de 2026 llegan solo hasta octubre, por lo que sus totales y porcentajes no deben compararse directamente con años completos.
* El valor alto de abril se observa también en otros años, pero la interpretación del patrón y su relación con los plazos de declaración requieren verificarse con la fuente.
* Los resultados dependen de la cobertura y calidad del CSV; este análisis no aporta evidencia causal sobre los cambios observados.

---

## Nota de aprendizaje

Desarrollado como ejercicio de aprendizaje y práctica de SQL Server, T-SQL y análisis descriptivo de datos.
