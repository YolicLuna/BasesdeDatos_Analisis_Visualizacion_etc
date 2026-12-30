/*
El bloque anterior dejo dos preguntas. ¿Cuánto crece cada año si comparamos
periodos iguales (enero a octubre, para incluir a 2026)? ¿Qué parte de todo el año se
concentra en abril y marzo? Usaremos una CTE, que es una consulta con nombre dentro de
otra, y la función LAG, que trae el valor de la fila anterior para calcular el cambio contra el año
previo.
*/

USE DeclaracionesSAT;
GO

--1. Crecimiento anual comparando solo enero-octubre de cada año
-- (así 2026 es comparable con los demás)
WITH anual AS (
	SELECT 
		ejercicio,
		SUM(personas_fisicas) AS fisicas,
		SUM(personas_morales) AS morales
	FROM dbo.declaraciones
	WHERE mes_num <= 10		-- Solo los meses que 2026 ya tiene
	GROUP BY ejercicio
)
SELECT
	ejercicio,
	fisicas,
	-- LAG(fisicas) = valor del año anterior; el % es el cambio contra ese año
	CAST(100.0 * (fisicas - LAG(fisicas) OVER (ORDER BY ejercicio))
		/ LAG(fisicas) OVER (ORDER BY ejercicio) AS DECIMAL(6,2)) AS crec_fisicas_pct,
	morales,
	CAST(100.0 * (morales - LAG(morales) OVER (ORDER BY ejercicio))
		/ LAG(morales) OVER (ORDER BY ejercicio) AS DECIMAL(6,2)) AS crec_morales_pct
FROM anual
ORDER BY ejercicio;
GO

--2. ¿Qué porcentaje del año car en abril (fisicas) y en marzo (morales)?
-- En 2026 el porcentaje se calcula cobre 10 meses, no sobre el año completo
SELECT
	ejercicio,
	CAST(100.0 * SUM(CASE WHEN mes_num = 4 THEN personas_fisicas END)
		/ SUM(personas_fisicas) AS DECIMAL(5,2)) AS pct_abril_fisicas,
	CAST(100.0 * SUM(CASE WHEN mes_num = 3 THEN personas_morales END)
		/ SUM(personas_morales) AS DECIMAL(5,2)) AS pct_marzo_morales
FROM dbo.declaraciones
GROUP BY ejercicio
ORDER BY ejercicio;
GO

/* Resultados del bloque 6.
- Personas físicas, con enero a octubre comparable: el cercimiento fue casi siempre
positivo, con picos de más de 20% en 2017, 2021, 2023 y 2024. El único año con caída es
2026 (-11.25%) frente a 2025.
- De dónde viene la caída de 2026: abril 2026 fue solo 3% menor que abril 2025 (12.08 vs
12.49 millones), pero el total de enero a octubre cayó casi 1.9 millones. Es decir, la
diferencia está sobre todo en los demás meses, y esa podrías ser una pista para otro análisis.
- Personas morales: el crecimiento es irregular. Hay caídas en 2020 (-8.97%) y 2023
(-5.69%), y 2026  baja ligeramente (-1.34%). Las causas no se pueden saber solo
con estos datos.
- Concentración en abril: pasó de ~45-55% (2010 a 2018) a 63-76% (2019 a 2025). El salto
de 2018 a 2019 (43.8% a 67%) es brusco, y conviene investigar si hubo un cambio en el
proceso o en cómo se registran los datos. Es una hipótesis, los datos no lo confirman.
- Marzo en personas morales se mantienen entre 38% y 56%, con un valor alto en 2026
(60.69%).
- El 80.56% de abril 2026 se calcula sobre 10 meses y los demás años cobre 12, así que no es
una comparación exacta.


El análisis básico ya cumple con cierto nivel de proposito.
El siguiente paso es administración, no más análisis. Y recuerdaque en el
bloque 1 la base quedó en recovery model FULL, algo que podemos parovechar.
*/