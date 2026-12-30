# DeclaracionesSAT

Proyecto de práctica con SQL Server para preparar y analizar declaraciones mensuales de personas físicas y morales entre 2010 y 2026. El flujo carga los datos desde un CSV, valida su contenido, crea una tabla final, realiza consultas descriptivas básicas y practica la creación y verificación de respaldos.

---

## Objetivo

Practicar tareas de preparación y análisis de datos en SQL Server:

* Crear una base de datos y tablas de staging y finales.
* Importar y validar datos desde un archivo CSV.
* Analizar los totales anuales y el comportamiento mensual de las declaraciones.
* Comparar la evolución y participación de personas físicas y morales.
* Crear y verificar un respaldo completo de la base de datos.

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
* Comparación del crecimiento anual usando periodos equivalentes de enero a octubre.
* Cálculo de la proporción anual concentrada en abril para personas físicas y en marzo para personas morales.
* Respaldo completo de `DeclaracionesSAT`, verificación de legibilidad con `RESTORE VERIFYONLY` y consulta del historial registrado en `msdb`.

---

## Scripts

Ejecutar los scripts de la carpeta `sql` en orden numérico:

| Archivo | Qué hace |
|---|---|
| `sql/01_crear_db_y_staging.sql` | Consulta la instancia, crea `DeclaracionesSAT` y define `dbo.stg_declaraciones`. |
| `sql/02_importar_csv.sql` | Importa el CSV a staging y revisa el conteo, algunas filas y los años inválidos. |
| `sql/03_validar_staging.sql` | Revisa la cobertura mensual y anual, duplicados y valores numéricos no enteros o inválidos. |
| `sql/04_crear_tabla_final.sql` | Crea `dbo.declaraciones`, convierte los datos de staging y compara filas y totales entre ambas tablas. Si la tabla final ya existe, la elimina y la vuelve a crear. |
| `sql/05_analisis_basico.sql` | Consulta totales por año, promedios por mes, los cinco meses con más declaraciones de personas físicas y el porcentaje anual correspondiente a personas morales. |
| `sql/06_tendencias.sql` | Compara los cambios porcentuales entre años usando enero-octubre y calcula qué porcentaje del total anual corresponde a abril (personas físicas) y marzo (personas morales). |
| `admin/07_respaldo_completo.sql` | Crea un respaldo completo en la carpeta predeterminada de respaldos de la instancia, lo verifica con `RESTORE VERIFYONLY` y consulta el historial en `msdb`. `INIT` sobrescribe el archivo de respaldo existente con el mismo nombre. |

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
* **Crecimiento comparable:** al comparar enero-octubre de cada año, las declaraciones de personas físicas crecieron casi todos los años; los aumentos superaron el 20% en 2017, 2021, 2023 y 2024. En 2026 disminuyeron 11.25% respecto al mismo periodo de 2025.
* La caída de personas físicas en enero-octubre de 2026 no se explica principalmente por abril: ese mes bajó cerca de 3% frente a abril de 2025 (12.08 frente a 12.49 millones), mientras que el total del periodo disminuyó alrededor de 1.9 millones.
* **Personas morales:** el crecimiento enero-octubre es irregular; se observan caídas de 8.97% en 2020, 5.69% en 2023 y 1.34% en 2026. Estos datos no permiten determinar las causas.
* **Concentración mensual:** la proporción anual de declaraciones de personas físicas registrada en abril pasó de aproximadamente 45–55% entre 2010 y 2018 a 63–76% entre 2019 y 2025. El cambio entre 2018 (43.8%) y 2019 (67%) es marcado y podría reflejar cambios en el proceso o registro, pero los datos no lo confirman.
* Para personas morales, marzo representa generalmente entre 38% y 56% del total anual; en 2026 concentra 60.69% del total de los diez meses disponibles.
* **Respaldo:** el script de administración genera el archivo `.bak` con checksum y `RESTORE VERIFYONLY` confirma que SQL Server puede leer el conjunto de respaldo. Esta verificación no sustituye una prueba de restauración.

---

## Conceptos aplicados

* Creación de bases de datos y tablas.
* Carga masiva con `BULK INSERT` y uso de tablas de staging.
* Validación de dominios, duplicados y conversiones con `TRY_CAST`.
* Tipos de datos, claves primarias y restricciones `CHECK`.
* Agregaciones con `GROUP BY`, `SUM` y `AVG`.
* Ordenamiento cronológico mediante el número de mes y consultas con `TOP`.
* Expresiones de tabla comunes (CTE), funciones de ventana `LAG` y cálculo de variaciones porcentuales entre periodos equivalentes.
* Respaldos completos, checksums, validación con `RESTORE VERIFYONLY` e historial de respaldos en `msdb`.

---

## Cómo ejecutar

1. Contar con SQL Server y SSMS. El proyecto se probó en SQL Server 2025 Developer Edition.
2. Abrir en SSMS los scripts de la carpeta `sql`.
3. En `02_importar_csv.sql`, cambiar la ruta de `BULK INSERT` (`C:\Datos\decanuatipcon_oct26.csv`) por la ubicación del CSV en el equipo.
4. Verificar que la cuenta del servicio de SQL Server tenga permiso de lectura sobre el archivo y su carpeta.
5. Ejecutar los scripts `01` a `06` de `sql` en ese orden.
6. Cuando la base esté creada y cargada, ejecutar `admin/07_respaldo_completo.sql` para generar y verificar el respaldo.

En `07_respaldo_completo.sql`, la variable `@ruta` se declara y se utiliza dentro del mismo lote. Ejecuta el script completo o, si ejecutas una selección, incluye desde el `DECLARE` hasta el `RESTORE VERIFYONLY` sin un `GO` intermedio. Si ejecutas solo el bloque de respaldo o restauración, o separas la declaración de la variable con `GO`, SQL Server devuelve el error 137 porque `@ruta` ya no existe en ese lote.

El script `04_crear_tabla_final.sql` elimina y recrea `dbo.declaraciones` si ya existe; al ejecutarlo nuevamente reemplaza el contenido de esa tabla y conserva `dbo.stg_declaraciones`. La ruta de `BULK INSERT` se resuelve desde el equipo donde se ejecuta el servicio de SQL Server, que puede ser distinto al equipo donde se abre SSMS.

---

## Enfoque del proyecto

Este proyecto se enfoca en practicar el flujo de carga, validación, transformación y análisis descriptivo de datos en SQL Server, además de tareas iniciales de administración como crear y verificar un respaldo. Las consultas permiten observar tendencias y patrones mensuales, pero no establecen las causas de esos cambios.

---

## Limitaciones

* Los datos de 2026 llegan solo hasta octubre. Sus totales no deben compararse directamente con años completos; el script de tendencias usa enero-octubre para comparar el crecimiento con periodos equivalentes. La proporción de abril de 2026 (80.56%) se calcula sobre los diez meses disponibles, no sobre el año completo.
* El valor alto de abril se observa también en otros años, pero la interpretación del patrón y su relación con los plazos de declaración requieren verificarse con la fuente.
* El cambio en la proporción de abril entre 2018 y 2019 amerita investigar posibles cambios en el proceso o en el registro; el conjunto de datos por sí solo no permite confirmarlos.
* Los resultados dependen de la cobertura y calidad del CSV; este análisis no aporta evidencia causal sobre los cambios observados.
* `RESTORE VERIFYONLY` comprueba que el respaldo se pueda leer, pero no confirma que la base pueda restaurarse correctamente; queda pendiente probar una restauración.
* La base usa el modelo de recuperación `FULL`; para administrar el crecimiento del log y permitir recuperación a un punto en el tiempo, también se deben planificar respaldos del log y probar el proceso de restauración.

---

## Nota de aprendizaje

Desarrollado como ejercicio de aprendizaje y práctica de SQL Server, T-SQL y análisis descriptivo de datos.
