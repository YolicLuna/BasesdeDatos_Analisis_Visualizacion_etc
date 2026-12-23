# DeclaracionesSAT

Proyecto de práctica con SQL Server local. Se prepara la carga y exploración de declaraciones mensuales de personas físicas y morales entre 2010 y 2026. El trabajo realizado hasta ahora crea una base de datos, importa el CSV a una tabla de paso y valida su estructura y contenido antes de convertir los datos.

---

## Objetivo

Practicar tareas de administración y preparación de datos en SQL Server:

* Consultar la configuración de una instancia y de una base de datos.
* Crear una base de datos y una tabla de staging.
* Importar un archivo CSV con `BULK INSERT`.
* Validar la calidad de los datos antes de definir tipos y claves para una tabla final.

---

## Fuente de datos

* Archivo CSV `decanuatipcon_oct26.csv`, incluido en la carpeta `Datos`.
* Contiene declaraciones mensuales desde 2010 hasta octubre de 2026.
* Cada registro contiene el ejercicio, el mes y los valores de declaraciones de personas físicas y morales.
* El archivo tiene 202 filas de datos, sin contar el encabezado.

---

## Tecnologías utilizadas

* SQL Server 2025 Developer Edition.
* SQL Server Management Studio (SSMS).
* Transact-SQL (T-SQL).

---

## Trabajo realizado

* Revisión de la versión, edición y collation de la instancia.
* Creación de la base de datos `DeclaracionesSAT` y consulta de su configuración.
* Creación de `dbo.stg_declaraciones` con las cuatro columnas almacenadas inicialmente como texto.
* Carga del CSV en la tabla de staging y comprobación del total de filas.
* Validación de los años, los meses, la unicidad de la combinación ejercicio-mes y los valores numéricos.

La tabla de staging conserva los datos como texto para detectar problemas de formato antes de convertirlos. La creación de una tabla final y la transformación de los valores aún no forman parte de los scripts actuales.

---

## Scripts

Ejecutar los scripts de la carpeta `sql` en orden numérico:

| Archivo | Qué hace |
|---|---|
| `01_crear_db_y_staging.sql` | Consulta la instancia, crea `DeclaracionesSAT` y define `dbo.stg_declaraciones`. |
| `02_importar_csv.sql` | Importa el CSV a staging y revisa el conteo, algunas filas y los años inválidos. |
| `03_validar_staging.sql` | Revisa la cobertura mensual y anual, duplicados y valores numéricos no enteros o inválidos. |

---

## Resultados de la validación

* Se cargaron las 202 filas esperadas y el primer año se leyó correctamente, sin problemas visibles por el BOM del archivo.
* Los meses aparecen en las doce formas esperadas, sin variantes de escritura.
* Noviembre y diciembre tienen 16 registros; los demás meses tienen 17. Esto concuerda con que 2026 solo incluye datos hasta octubre.
* No se encontraron duplicados de ejercicio y mes, por lo que esa combinación puede considerarse como candidata a clave primaria de una futura tabla final.
* Los valores de personas físicas y morales son enteros representados con `.0`; pueden convertirse a enteros sin perder información.
* El ordenamiento alfabético del nombre del mes no es cronológico. Para análisis posteriores hará falta asociar cada mes con su número.
* Abril de 2026 presenta un valor elevado en personas físicas. Se identificó para revisión posterior, pero no se ha clasificado como error.

---

## Cómo ejecutar

1. Asegúrate de contar con SQL Server y SSMS. El proyecto se probó en SQL Server 2025 Developer Edition.
2. Descarga o clona el repositorio y abre los scripts de `sql` en SSMS.
3. En `02_importar_csv.sql`, cambia la ruta de `BULK INSERT` (`C:\Datos\decanuatipcon_oct26.csv`) por la ubicación del CSV en tu equipo.
4. Verifica que la cuenta del servicio de SQL Server tenga permiso de lectura sobre el archivo y su carpeta.
5. Ejecuta los scripts `01`, `02` y `03` en ese orden.

La ruta del `BULK INSERT` se resuelve desde el equipo donde se ejecuta el servicio de SQL Server, que puede ser distinto al equipo donde se abre SSMS.

---

## Conceptos aplicados

* Creación y configuración básica de bases de datos.
* Tablas de staging y carga masiva con `BULK INSERT`.
* Validación de filas, dominios y duplicados.
* Conversión segura de tipos con `TRY_CAST`.
* Identificación de una posible clave primaria y de necesidades de transformación.

---

## Enfoque y limitaciones

Este proyecto documenta la etapa inicial de preparación de datos para practicar SQL Server y T-SQL. La carga se realiza en una tabla de paso y las comprobaciones se ejecutan mediante consultas; los scripts todavía no crean una tabla final ni realizan análisis posteriores.

El archivo cubre 2010–2025 con los meses registrados y llega hasta octubre de 2026. El valor elevado de abril de 2026 requiere una revisión adicional antes de sacar conclusiones sobre los datos.
