

--CREATE TABLE #dbs
--(
--	id int identity(1,1),
--	[Name] varchar(50)
--)

--INSERT INTO #dbs
--VALUES ('BusinessIntelligence'),
--	('Ethil'),
--	('iLParty'),
--	('Analysis'),
--	('AIL_Current'),
--	('I3_BI_Staging')

select * from #dbs

DECLARE @i int = 1, @j INT = (SELECT MAX(id) FROM #dbs), @DB nvarchar(50), @sql nvarchar(max)


WHILE @i <= @j
BEGIN
	SET @DB = (SELECT [Name] FROM #dbs WHERE id = @i)

	select @sql = N'USE ' + @DB + N'

	SELECT      c.name  AS ''ColumnName''
				,t.name AS ''TableName''
	FROM        sys.columns c
	JOIN        sys.tables  t   ON c.object_id = t.object_id
	WHERE       t.name LIKE ''%GetCampaignLead%''
	ORDER BY    TableName
				,ColumnName;
				'

	EXEC sp_sqlexec @sql

	SET @i += 1

END;

