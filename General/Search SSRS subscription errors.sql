
use ReportServer$SQL2012;


SELECT C.Name, S.LastRunTime, S.LastStatus, S.Description,
C.Path, s.*
FROM Subscriptions AS S
LEFT OUTER JOIN [Catalog] AS C
ON C.ItemID = S.Report_OID
WHERE LEFT (S.LastStatus, 12) != 'Mail sent to'
AND LEFT (S.LastStatus, 12) != 'New Subscrip'


