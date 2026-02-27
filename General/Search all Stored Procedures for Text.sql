
--to search all DB's on active connection
EXECUTE sp_msforeachdb 'USE [?]; 
BEGIN
 
SELECT DISTINCT
       DB_NAME() as DatabaseName,
       s.name AS Schema_Name,
       o.name AS Object_Name,
       o.type_desc,
	   m.definition
FROM sys.sql_modules m
    INNER JOIN sys.objects o ON m.object_id = o.object_id
    LEFT JOIN sys.schemas s on o.schema_id = s.schema_id
 WHERE m.definition Like ''%UnderwritingMetrics%''
 and s.name in (''dbo'', ''dev'') --dbo for MarketingDM, datavault. dev for Ethil, AIL_Current
 END'
 

 ---------------------------------------------------------------------------
 --Search Current Connection Database

-- USE BusinessIntelligence --I3_BI_Staging --Ethil AILCurrent ILParty
-- GO

-- SELECT DISTINCT
--       DB_NAME() as DatabaseName,
--       s.name AS Schema_Name,
--       o.name AS Object_Name,
--       o.type_desc,
--	   m.definition
--FROM sys.sql_modules m
--    INNER JOIN sys.objects o ON m.object_id = o.object_id
--    LEFT JOIN sys.schemas s on o.schema_id = s.schema_id
-- WHERE m.definition Like '%HubPolicyEndorsement%'




