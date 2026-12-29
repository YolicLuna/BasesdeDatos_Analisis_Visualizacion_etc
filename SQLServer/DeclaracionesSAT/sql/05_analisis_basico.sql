/*
Ahora ya cin los datos limpios y bien tipados, toca hacer ejercicios simples,
preguntas simples: cuánto hay por año, si hay meses con comportamiento especial
y cómo se reparten personas físicas y morares. Son consultas de agregación (GROUP BY),
la base de casi cualquier análisis en SQL.
*/

USE DeclaracionesSAT;
GO

--1. Totales por año
-- meses_con_datos permite recordar que 2026 está incompleto (10 meses) al comparar

SELECT
    ejercicio,
    COUNT(*) AS meses_con_datos,
    SUM(personas_fisicas) AS total_fisicas,
    SUM(personas_morales) AS total_morales,
    SUM(personas_fisicas + personas_morales) AS total_general
FROM dbo.declaraciones
GROUP BY ejercicio
ORDER BY ejercicio;
GO

--2. Promedio por mes del año (2010-2026): ¿hay meses que destacan?
-- Multiplicar por 1.0 evita que AVG redondee a entero
SELECT
    mes_num,
    mes,
    AVG(personas_fisicas * 1.0) AS prom_fisicas,
    AVG(personas_morales * 1.0)AS prom_morales
FROM dbo.declaraciones
GROUP BY mes_num, mes
ORDER BY mes_num;
GO

--3. Los 5 meses con más declaraciones de personas físicas en toda la serie
SELECT TOP 5 ejercicio, mes, personas_fisicas
FROM dbo.declaraciones
ORDER BY personas_fisicas DESC;
GO

--4. Porcentaje que representan las personas morales del total de cada año
SELECT
    ejercicio,
    CAST(100.0 * SUM(personas_morales)
        / SUM(personas_fisicas + personas_morales) AS DECIMAL(5,2)) AS pct_morales
FROM dbo.declaraciones
GROUP BY ejercicio
ORDER BY ejercicio;
GO

/* Resultados del bloque 5.
- Personas físicas: pasaron de 3.1 millones en 2010 a 17.2 millones en 2025, unas 5.5 veces más.
- Personas morales: casi no se movieron: de 0.70 a 1.30 millones, menos del doble. En
2020 bajaron frente a 2019 (de 1,195,093 a 1,092,837), un dato para revisar más adelante.
- Estacionalidad fuerte: abril domina en personas físicas, con un promedio de 5.57
millones contra menos de 1.1 millones en cualquier otro mes. En personas morales el
pico está en marzo (503 mil). Esto parece coincidir con los plazos de la declaración anual
en México (marzo para morales, abril para físicas), pero es una hipótesis que conviene
confirmar con la fuente del dataset.
- El pico de abril 2026 no es un error: los 5 meses con más declaraciones con todos los abriles
(2022 a 2026), y abril 2025 es el máximo con 12.5 millones. Es un patrón que se repite cada año.
- Peso de las personas morales: bajó de 18.3% (2010) a 7.05% (2025). No se debe a que
declaren menos, sino a que las personas físicas crecieron mucho más. El 7.68% de 2026
no es comparable, porque ese año solo tiene 10 meses.
- Cuidado con 2026: sus totales (14.99 millones en físicas) no se pueden comparar
directamente con los años completos.
*/