
--specific field is blank
SELECT *
FROM YourTable
WHERE XmlData.exist('/Root/SomeField[. != ""]') = 1


--whole column is blank
SELECT *
FROM YourTable
WHERE XmlColumn IS NOT NULL --- might need to remove this line as sometimes a blank column is '' so therefore isn't null 
   OR CAST(XmlColumn AS NVARCHAR(MAX)) != ''
   OR XmlColumn.exist('/*') != 0



SELECT *
FROM YourTable
WHERE XmlColumn IS NOT NULL --- might need to remove this line as sometimes a blank column is '' so therefore isn't null 
   OR CAST(XmlColumn AS NVARCHAR(MAX)) != ''
   OR XmlColumn.exist('/*') != 0

