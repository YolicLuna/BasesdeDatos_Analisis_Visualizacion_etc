/*
Ahora ya sabemos que los datos son consistentes, así que podemos crear la tabla
definitiva cin tipos correctos, un número de mes para ordenar cronológicamente y una llave
primaria. Es importante elegir tipos adecuados y definir restricciones, y por eso las
agregamos aquí. Conservamos la tabla de paso intacta, por si hay que repetir la carga.
*/

USE DeclaracionesSAT;
GO

--1. Si la tabla ya existe, se elimina para poder repetir el script sin errores
IF OBJECT_ID('dbo.declaraciones', 'U') IS NOT NULL
	DROP TABLE dbo.declaraciones;
GO

--2. Tabla final con tipos adecuados y restricciones
CREATE TABLE dbo.declaraciones (
	ejercicio SMALLINT NOT NULL,	-- año (2010-2026)
	mes_num TINYINT NOT NULL,		-- número de mes, para ordenar cronológicamente
	mes VARCHAR(10) NOT NULL,		-- nombre del mes, tal como viene en el CSV
	personas_fisicas INT NOT NULL,	-- cantidad de declaraciones
	personas_morales INT NOT NULL,
	CONSTRAINT PK_declaraciones PRIMARY KEY (ejercicio, mes_num),	-- un registro por año y mes
	CONSTRAINT PK_declaraciones_mes CHECK (mes_num BETWEEN 1 AND 12)
);
GO

--3. Pasar los datos de la tabla de paso a la tabla final
--	Los números traen ".0", por eso se convierten primero a DECIMAL y luego a INT
INSERT INTO dbo.declaraciones (ejercicio, mes_num, mes, personas_fisicas, personas_morales)
SELECT
	CAST(ejercicio AS SMALLINT),
	CASE mes
		WHEN 'Enero' THEN 1 WHEN 'Febrero' THEN 2
		WHEN 'Marzo' THEN 3 WHEN 'Abril' THEN 4
		WHEN 'Mayo' THEN 5 WHEN 'Junio' THEN 6
		WHEN 'Julio' THEN 7 WHEN 'Agosto' THEN 8
		WHEN 'SePtiembre' THEN 9 WHEN 'Octubre' THEN 10
		WHEN 'Noviembre' THEN 11 WHEN 'Diciembre' THEN 12
	END,
	mes,
	CAST(CAST(personas_fisicas AS DECIMAL(18,2)) AS INT),
	CAST(CAST(personas_morales AS DECIMAL(18,2)) AS INT)
FROM dbo.stg_declaraciones;
GO

--4. Verificación 1: filas en la tabla final vs. la tabla de paso (deben coincidir, 202)
SELECT
	(SELECT COUNT(*) FROM dbo.declaraciones) AS filas_final,
	(SELECT COUNT(*) FROM dbo.stg_declaraciones) AS filas_staging;
GO

--5. Verificación 2: los totales deben coincidir entre ambad tablas
SELECT
	(SELECT SUM(personas_fisicas) FROM dbo.declaraciones) AS fisicas_final,
	(SELECT SUM(CAST(CAST(personas_fisicas AS DECIMAL(18,2)) AS BIGINT))
		FROM dbo.stg_declaraciones) AS fisicas_staging,
	(SELECT SUM(personas_morales) FROM dbo.declaraciones) AS morales_final,
	(SELECT SUM(CAST(CAST(personas_morales AS DECIMAL(18,2)) AS BIGINT))
		FROM dbo.stg_declaraciones) AS morales_staging;
GO

--6. Verificación 3: ahora sí en orden cronológico (primeras y últimas filas)
SELECT TOP 3 * FROM dbo.declaraciones ORDER BY ejercicio, mes_num;
SELECT TOP 3 * FROM dbo.declaraciones ORDER BY ejercicio DESC, mes_num DESC;
GO

/* Resultados del bloque 4.
- Carga completa: la tabla final tiene 202 filas, igual que la de paso.
- Sin pérdida de datos: los totales de personas fisicas (145,086,135) y morales (18,238,656)
coinciden exactamente entre ambas tablas. La conversión a INT no alteró nada.
- Orden cronológico: ya funciona. La serie va de enero de 2010 a octubre de 2026, y
mes_num resolvió el problema del orden alfabético.
-- Restricciones activas: la llave primaria y el CHECK se crearon sin errores, así que la tabla
ya impide duplicados y meses fuera de rango.
*/

