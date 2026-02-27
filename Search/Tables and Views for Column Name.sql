

--EXECUTE sp_msforeachdb 'USE [?]; 
--BEGIN
 
--	--Search Tables
--	SELECT      DB_NAME() as DatabaseName
--				,c.name  AS ''ColumnName''
--				,t.name AS ''TableName''
--	FROM        sys.columns c
--	JOIN        sys.tables  t   ON c.object_id = t.object_id
--	WHERE       c.name LIKE ''%flag%''
--	ORDER BY    TableName
--				,ColumnName;

-- END'

 --Search Tables
	SELECT      DB_NAME() as DatabaseName
				,c.name  AS 'ColumnName'
				,t.name AS 'TableName'
	FROM        sys.columns c
	JOIN        sys.tables  t   ON c.object_id = t.object_id
	WHERE       c.name LIKE '%occupation%'
	ORDER BY    TableName
				,ColumnName;


----Search Views
--SELECT      COLUMN_NAME AS 'ColumnName'
--            ,TABLE_NAME AS  'TableName'
--FROM        INFORMATION_SCHEMA.COLUMNS
--WHERE       COLUMN_NAME LIKE '%MyName%'
--ORDER BY    TableName
--            ,ColumnName;