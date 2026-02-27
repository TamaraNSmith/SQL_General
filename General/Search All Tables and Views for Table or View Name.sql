

EXECUTE sp_msforeachdb 'USE [?]; 
BEGIN
 
	--Search Tables
	SELECT      DB_NAME() as DatabaseName
				,t.name AS ''TableName''
	FROM        sys.tables  t   ON c.object_id = t.object_id
	WHERE       t.name LIKE ''%[_]2%''
	OR t.name LIKE ''%[_]CHG%''
	ORDER BY    TableName

 END'



----Search Views
--SELECT      TABLE_NAME AS  'TableName'
--FROM        INFORMATION_SCHEMA.COLUMNS
--WHERE       TABLE_NAME LIKE '%MyName%'
--ORDER BY    TableName