
--Search Current Database
	SELECT 
		DB_NAME() AS DatabaseName
		,t.name AS TableName
		,ind.name AS IndexName
		--,IndexId = ind.index_id
		--,ind.*
		--,ic.*
	FROM 
		 sys.indexes ind 
	INNER JOIN 
		 sys.index_columns ic ON  ind.object_id = ic.object_id and ind.index_id = ic.index_id 
	INNER JOIN 
		 sys.tables t ON ind.object_id = t.object_id 
	--WHERE 
		 --ind.is_primary_key = 0 
		 --AND ind.is_unique = 0 
		 --AND ind.is_unique_constraint = 0 
		 --AND t.is_ms_shipped = 0 
	ORDER BY 
		 t.name, ind.name, ind.index_id, ic.is_included_column, ic.key_ordinal;


--Search all databases on current connection
EXECUTE sp_msforeachdb 'USE [?]; 
BEGIN
 
	SELECT 
		DB_NAME() AS DatabaseName
		,t.name AS TableName
		,ind.name AS IndexName
		--,IndexId = ind.index_id
		--,ind.*
		--,ic.*
	FROM 
		 sys.indexes ind 
	INNER JOIN 
		 sys.index_columns ic ON  ind.object_id = ic.object_id and ind.index_id = ic.index_id 
	INNER JOIN 
		 sys.tables t ON ind.object_id = t.object_id 
	--WHERE 
		 --ind.is_primary_key = 0 
		 --AND ind.is_unique = 0 
		 --AND ind.is_unique_constraint = 0 
		 --AND t.is_ms_shipped = 0 
	ORDER BY 
		 t.name, ind.name, ind.index_id, ic.is_included_column, ic.key_ordinal;

 END'