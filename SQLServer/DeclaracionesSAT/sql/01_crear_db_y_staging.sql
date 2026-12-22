/* Primero crearemos el contenedor y revisaremos su configuración,
y luego importaremos los datos La tabla de paso (staging) guardará todo
como texto, porque el csv trae números como 30454.0 y el BOM puede ensuciar
la primera columna. Es más seguro cargar en bruto y convertir después.*/


-- 1. Conocer la instancia con la que trabajamos (versión, edición, collation del servidor)
SELECT
    @@VERSION                          AS version_sql,
    SERVERPROPERTY('Edition')          AS edicion,
    SERVERPROPERTY('Collation')        AS collation_servidor;
GO

-- 2. Crear la base de datos (usa los valores por defecto de model)
CREATE DATABASE DeclaracionesSAT;
GO

-- 3. Revisar su configuración básica
SELECT
    name,
    recovery_model_desc,    -- FULL/SIMPLE: define cómo se respalda y recupera
    collation_name,         -- reglas de ordenamiento y comparación de texto
    compatibility_level,    -- nivel de compatibilidad con versiones de SQL
    state_desc              -- debe decir ONLINE
FROM sys.databases
WHERE name = 'DeclaracionesSAT';
GO

-- 4. Cambiar a la base nueva y crear la tabla de paso
USE DeclaracionesSAT;
GO

CREATE TABLE dbo.stg_declaraciones (
    ejercicio         VARCHAR(10),   -- todo como texto; convertimos después
    mes               VARCHAR(20),
    personas_fisicas  VARCHAR(30),
    personas_morales  VARCHAR(30)
);
GO

-- 5. Confirmar que la tabla existe y sus columnas
SELECT COLUMN_NAME, DATA_TYPE, CHARACTER_MAXIMUM_LENGTH
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'stg_declaraciones';
GO

/* Resultados del bloque 1.
- Instancia: SQL Server 2025 Developer Edition. El niviel de compatibilidad 170
corresponde a esa versión, así que la base usa todas sus funciones.
- Collation Modern_Spanish_CI_AS: no distingue mayúsculas de minúsculas (CI)
pero sí acentos (AS). Para nosotros, 'Febrero' y 'febrero' serán iguales.
- Recovery model FULL: es el valor heredado de model. Implca que el log de
transacciones crece hasta que se hagan respaldos de log.
- Tabla de paso: las 4 columnas están creadas como varchar, como esperábamos.