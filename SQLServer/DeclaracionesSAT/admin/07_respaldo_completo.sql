/*
Hacer y verificar respaldos es un tema importante.
Un respaldo que no se verifica no sirve como garantía.
Usaremos la carpeta de respaldos por defecto de nuestra instancia
(InstanceDefaultBackupPath), para que el sercvicio de SQL Server
ya tenga permiso de escritura y no tengamos un problema de rutas.
*/

USE master;
GO

-- Todo en un solo lote; la variable @ruta solo existe dentro de este lote
DECLARE @ruta NVARCHAR(400) =
	CAST(SERVERPROPERTY('InstanceDefaultBackupPath') AS NVARCHAR(300))
	+ N'\DeclaracionesSAT_completo.bak';

--1. Ver dónde se guardará el respaldo
SELECT @ruta AS ruta_respaldo;

--2. Respaldo completo
-- CHECKSUM: detecta páginas dañadas al respaldar
-- INIT: sobrescribe el archivo si ya existe, para poder repetir el script
BACKUP DATABASE DeclaracionesSAT
TO DISK = @ruta
WITH CHECKSUM, INIT, STATS = 25,
	NAME = N'DeclaracionesSAT - respaldo completo';

--3. Verificar que el archivo es legible y está integro (no restaura nada)
RESTORE VERIFYONLY
FROM DISK = @ruta
WITH CHECKSUM;
GO

--4. Historial de respaldos que SQL Server guarda en msdb
SELECT TOP 3
	database_name,
	type AS tipo,		-- D = completo, L = log, I = diferencial
	backup_start_date,
	backup_finish_date,
	CAST(backup_size / 1048576.0 AS DECIMAL(10, 2)) AS tamano_db,
	has_backup_checksums,
	recovery_model
FROM msdb.dbo.backupset
WHERE database_name = 'DeclaracionesSAT'
ORDER BY backup_finish_date DESC;
GO


/* Resultados del bloque 7.
- Respaldo exitoso: se procesarón 618 páginas (616 de datos y 2 de log) en 0.033
segundos. La base es pequeña, unos 4.9 MB.
- Respaldó íntegro: el mensaje "The backup set on file 1 is valid" confirma que
"RESTORE VERIFYONLY" lo leyó sin problemas, y el CHECKSUM (has_backup_checksums = 1)
agrega validación por página.
- Dos filas en el historial: en mi caso (puede que no te pase a ti),
hay un respaldo a las 23:39:29 y otro a las 23:39:47, porque el
script se ejecutó dos veces (con un error de por medio en la primera ejecución).
Como usamos INIT, el archivo .back solo conserva el último, pero msdb guarda el registro de ambos.
- Recovery model FULL: ya existe un respaldo completo, así que la cadena de respaldos
está iniciada. A partir de ahora, el log de transacciones solo se libera cuando se respalda
el log. Lo veremos mas adelante.
- Pendiente de comprobar: que el respaldo no solo sea legible, sino que realmente se
pueda restaurar. Eso es lo que sigue.
*/