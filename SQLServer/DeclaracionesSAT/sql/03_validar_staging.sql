/*
Ahora vamos a validar la tabla de paso.
Para definir bien los tipos y la llave primaria necesitamo saber
cómo están escritos lod 12 meses, si hay duplicados de añis y meses,
y si todos los números son enteros. Si no revisamos esto ahora, la 
conversión podría fallar o guardar datos mal.
*/


USE DeclaracionesSAT;
GO

--1. ¿Cómo están los meses y cuántas filas tiene cada uno?
-- Esperamos 12 meses distintos, sin variantes de escritura
SELECT mes, COUNT(*) AS filas
FROM dbo.stg_declaraciones
GROUP BY mes
ORDER BY mes;
GO

--2. Filas por año (esperamos 12 por año, y menos en 2026 por ser el año en curso)
SELECT ejercicio, COUNT(*) AS filas
FROM dbo.stg_declaraciones
GROUP BY ejercicio
ORDER BY ejercicio;
GO

--3. Duplicados de año + mes (esperamos 0 filas)
-- Si no hay, podremos usar (ejercicio, mes) como llave primaria
SELECT ejercicio, mes, COUNT (*) AS veces
FROM dbo.stg_declaraciones
GROUP BY ejercicio, mes
HAVING COUNT (*) > 1;
GO

--4. Valores que no sean numpericos o que traigan decimales distintos de .0 (esperamos 0 filas)
-- Si hay, no podemos convertirlos a entero sin perder información
SELECT *
FROM dbo.stg_declaraciones
WHERE TRY_CAST(personas_fisicas AS DECIMAL(18,2)) IS NULL
	OR TRY_CAST(personas_morales AS DECIMAL(18,2)) IS NULL
	OR TRY_CAST(personas_fisicas AS DECIMAL(18,2)) % 1 <> 0
	OR TRY_CAST(personas_morales AS DECIMAL(18,2)) % 1 <> 0;
GO


/*Resultados del bloque 3.
- Meses limpios: hay 12 meses distintos y bien escritos, sin variantes.
Podemos convertirlos a número con un CASE sin riesgo.
- Filas por mes y por año: Noviembre y Diciembre tienen 16 filas y el resto 17.
Es consistente con que 2026 solo llega a octubre (10 meses), mientras que
cada año anterior tiene sus 12 meses.
- Sin duplicados: (ejercicio, mes) es único, así que puede ser la llave primaria.
- Números limpios: todos son enteros con .0, por lo que convertirlos a INT
no pierde información.
*/