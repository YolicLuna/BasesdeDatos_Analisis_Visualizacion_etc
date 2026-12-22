# DeclaracionesSAT

Proyecto de práctica para el examen DP-300 (Microsoft) con SQL Server local.
Datos: declaraciones mensuales de personas físicas y morales (2010–2026),
archivo `datos/decanuatipcon_oct26.csv`.

## Requisitos
- SQL Server (probado en SQL Server 2025 Developer Edition)
- SQL Server Management Studio (SSMS)

## Cómo ejecutarlo
1. Clona o descarga este repositorio.
2. Abre cada script de la carpeta `sql/` en SSMS y ejecútalos **en orden numérico**.
3. En `02_importar_csv.sql`, cambia la ruta del CSV por la de tu equipo.
   El servicio de SQL Server debe tener permiso de lectura sobre esa carpeta.

## Scripts
| Archivo | Qué hace |
|---|---|
| 01_crear_bd_y_staging.sql | Crea la base `DeclaracionesSAT` y la tabla de paso |
| 02_importar_csv.sql | Carga el CSV a la tabla de paso y verifica la carga |