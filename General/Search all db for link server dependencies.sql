
sp_linkedservers  

SELECT *
FROM sys.Servers a
LEFT OUTER JOIN sys.linked_logins b ON b.server_id = a.server_id
LEFT OUTER JOIN sys.server_principals c ON c.principal_id = b.local_principal_id


EXECUTE sp_msforeachdb 'USE [?]; print DB_NAME()'


EXECUTE sp_msforeachdb 'USE [?]; 
IF (DB_NAME() <> ''tempdb'' AND DB_NAME() <> ''master'' AND DB_NAME() <> ''msdb'')
BEGIN
SELECT
    Distinct
	DB_NAME() as DatabaseName,
    referenced_Server_name As LinkedServerName,
    referenced_schema_name AS LinkedServerSchema,
    referenced_database_name AS LinkedServerDB,
    referenced_entity_name As LinkedServerTable,
    OBJECT_NAME (referencing_id) AS ObjectUsingLinkedServer
FROM sys.sql_expression_dependencies
WHERE referenced_database_name IS NOT NULL
And referenced_Server_name like ''%MIS%''

END'


