
------------------------------------------------------------------------------------------------------------------------------

--Include DataSource information

------------------------------------------------------------------------------------------------------------------------------

drop table IF EXISTS #datasources

;WITH XMLNAMESPACES  -- XML namespace def must be the first in with clause.
    (DEFAULT 'http://schemas.microsoft.com/sqlserver/reporting/2006/03/reportdatasource'
            ,'http://schemas.microsoft.com/SQLServer/reporting/reportdesigner'
     AS rd)

,SDS AS
    (SELECT SDS.name AS SharedDsName
           ,SDS.[Path]
           ,CONVERT(xml, CONVERT(varbinary(max), content)) AS DEF
     FROM dbo.[Catalog] AS SDS
     WHERE SDS.Type = 5)     -- 5 = Shared Datasource
SELECT CON.[Path]
      ,CON.SharedDsName
      ,CON.ConnString
into #datasources
FROM
    (SELECT SDS.[Path]
           ,SDS.SharedDsName
           ,DSN.value('ConnectString[1]', 'varchar(150)') AS ConnString
     FROM SDS
          CROSS APPLY 
          SDS.DEF.nodes('/DataSourceDefinition') AS R(DSN)
     ) AS CON
-- Optional filter:
-- WHERE CON.ConnString LIKE '%Initial Catalog%=%TFS%'
--ORDER BY CON.[Path]
--        ,CON.SharedDsName;



;WITH XMLNAMESPACES 
( DEFAULT 
  'http://schemas.microsoft.com/sqlserver/reporting/2010/01/reportdefinition'
, 'http://schemas.microsoft.com/SQLServer/reporting/reportdesigner' AS ReportDefinition )
, CTE_Reports
AS
(
	SELECT  
	CATDATA.Name AS ReportName
	,CATDATA.Path AS ReportPathLocation
	,xmlcolumn.value('(@Name)[1]', 'VARCHAR(250)') AS DataSetName  
	,xmlcolumn.value('(Query/DataSourceName)[1]','VARCHAR(250)') AS DataSourceName 
	,xmlcolumn.value('(Query/CommandText)[1]','VARCHAR(2500)') AS CommandText
	FROM (  
		SELECT C.Name
		,c.Path
		,CONVERT(XML,CONVERT(VARBINARY(MAX),C.Content)) AS reportXML
		FROM  --ReportServer.
			dbo.Catalog C
		WHERE  C.Content is not null
		AND  C.Type = 2
		) CATDATA
	CROSS APPLY reportXML.nodes('/Report/DataSets/DataSet') xmltable ( xmlcolumn )
), CTE_DataSources
AS(SELECT
    C2.Name AS Data_Source_Name,
	C2.Path AS Data_Source_Path,
    C.Name AS Dependent_Item_Name,
    C.Path AS Dependent_Item_Path
FROM
    dbo.DataSource AS DS
        INNER JOIN
    dbo.Catalog AS C
        ON
            DS.ItemID = C.ItemID
                AND
            DS.Link IN (SELECT ItemID FROM dbo.Catalog
                        WHERE Type = 5) --Type 5 identifies data sources
        FULL OUTER JOIN
    dbo.Catalog C2
        ON
            DS.Link = C2.ItemID
WHERE
    C2.Type = 5 
	)

SELECT-- r.*, cds.*, ds.*
r.ReportName, r.ReportPathLocation, r.DataSetName, r.DataSourceName, ds.Path, ds.ConnString,r.CommandText
FROM CTE_Reports r
left join CTE_DataSources cds on r.DataSourceName = cds.data_source_name AND r.ReportName = cds.dependent_item_name
left join #datasources ds on cds.Data_Source_Name = ds.SharedDsName AND cds.Data_Source_Path = ds.Path
WHERE CommandText like '%UnderwritingMetrics%'







------------------------------------------------------------------------------------------------------------------------------

--Excludes DataSource information

------------------------------------------------------------------------------------------------------------------------------



--use ReportServer$SQL2012;

--WITH XMLNAMESPACES 
--( DEFAULT 
--  'http://schemas.microsoft.com/sqlserver/reporting/2010/01/reportdefinition'
--, 'http://schemas.microsoft.com/SQLServer/reporting/reportdesigner' AS ReportDefinition )
--, CTE_Reports
--AS
--(
--	SELECT  
--	CATDATA.Name AS ReportName
--	,CATDATA.Path AS ReportPathLocation
--	,xmlcolumn.value('(@Name)[1]', 'VARCHAR(250)') AS DataSetName  
--	,xmlcolumn.value('(Query/DataSourceName)[1]','VARCHAR(250)') AS DataSourceName 
--	,xmlcolumn.value('(Query/CommandText)[1]','VARCHAR(2500)') AS CommandText
--	FROM (  
--		SELECT C.Name
--		,c.Path
--		,CONVERT(XML,CONVERT(VARBINARY(MAX),C.Content)) AS reportXML
--		FROM  --ReportServer.
--			dbo.Catalog C
--		WHERE  C.Content is not null
--		AND  C.Type = 2
--		) CATDATA
--	CROSS APPLY reportXML.nodes('/Report/DataSets/DataSet') xmltable ( xmlcolumn )
--)
--SELECT * FROM CTE_Reports
--WHERE ReportName like '%NRMA%'
--CommandText like '%l400%'




