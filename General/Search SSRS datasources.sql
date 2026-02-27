
--------------------------------------------------------------------------------------------------

--List of datasources

--------------------------------------------------------------------------------------------------
-- Connection strings of all SSRS Shared Datasources
;WITH XMLNAMESPACES  -- XML namespace def must be the first in with clause.
    (DEFAULT 'http://schemas.microsoft.com/sqlserver/reporting/2006/03/reportdatasource'
            ,'http://schemas.microsoft.com/SQLServer/reporting/reportdesigner'
     AS rd)
,SDS AS
    (SELECT SDS.name AS SharedDsName
           ,SDS.[Path]
           ,CONVERT(xml, CONVERT(varbinary(max), content)) AS DEF--,*
     FROM dbo.[Catalog] AS SDS
     WHERE SDS.Type = 5)     -- 5 = Shared Datasource

SELECT CON.[Path]
      ,CON.SharedDsName
      ,CON.ConnString
FROM
    (SELECT SDS.[Path]
           ,SDS.SharedDsName
           ,DSN.value('ConnectString[1]', 'varchar(150)') AS ConnString
     FROM SDS
          CROSS APPLY 
          SDS.DEF.nodes('/DataSourceDefinition') AS R(DSN)
     ) AS CON
WHERE Path like '/Data Sources/RawDW'
-- Optional filter:
-- WHERE CON.ConnString LIKE '%Initial Catalog%=%TFS%'
ORDER BY CON.[Path]
        ,CON.SharedDsName;

--------------------------------------------------------------------------------------------------

--Gets datasource dependencies

--------------------------------------------------------------------------------------------------

SELECT
    C2.Name AS Data_Source_Name,
	C2.Path AS Data_Source_Path,
    C.Name AS Dependent_Item_Name,
    C.Path AS Dependent_Item_Path,
	DS.ConnectionString,
    DS.CredentialRetrieval,
    DS.UserName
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
    C2.Type = 5 --and C2.Name = 'I3_BI_Staging'
ORDER BY
    C2.Name ASC,
    C.Name ASC;