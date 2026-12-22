/* 
Ya que existe el destino, toca cargar los datos en bruto.
Verificaremos la carga antes de convertir tipos, para detectar problemas (como el BOM)
mientras todo sigue siendo texto.
*/

USE DeclaracionesSAT;
GO

--1. Cargar el CSV a la tabla de paso
BULK INSERT dbo.stg_declaraciones
FROM 'C:\Datos\decanuatipcon_oct26.csv'
WITH (
    FORMAT = 'CSV',         -- Interpreta el archivo como CSV estándar
    FIRSTROW = 2,           -- Salta el encabezado (donde viene el BOM)
    FIELDTERMINATOR = ',',  -- Separador de coumnas
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',     -- El archivo es UFT-8
    TABLOCK                 -- Bloqueo de tabla: carga más rápida
);
GO

--2. ¿Cuántas filas entraron? (el CSV tiene 202 filas de datos)
SELECT COUNT(*) AS total_filas FROM dbo.stg_declaraciones;
GO

--3. Vistazo a las primeras y últimas filas
SELECT TOP 5 * FROM dbo.stg_declaraciones;
SELECT TOP 5 * FROM dbo.stg_declaraciones ORDER BY ejercicio DESC, mes;
GO

--4. Filas donde el año no sea un número válido (esperamos 0)
SELECT * FROM dbo.stg_declaraciones
WHERE TRY_CAST(ejercicio AS INT) IS NULL;
GO


/* Resultados del bloque 2.
- Carga correcta: entraron las 202 filas, que es justo lo que esperábamos.
- BOM sin problema: el primer valor se ve limpio (2010), y la consulta de años
inválidos devolvió 0 filas.
- Loa números traen .0 (30454.0), así que hay que convertirlos con cuidado al
pasar a tipos númericos.
- El mes es texto (Abri, Agosto, Enero...). Por eso el  "ORDER BY mes" salió alfabético
y no cronológico. Necesitaremos una columna con el número de mes.
- Abril 2026 tiene un pico (más de 12 millones en personas fisícas). Lo revisaremos
en el análisis y no lo daremos por error todavía.
*/