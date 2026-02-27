


USE ReportServer$SQL2012;
GO
	SELECT TOP 1000
		el2.username, 
		el2.TimeStart, 
		el2.TimeEnd, 
		el2.InstanceName, 
		el2.ReportPath, 
		el2.[Status],
		isnull(el2.Parameters, 'N/A') as Parameters
	FROM ExecutionLog2 el2
	WHERE ReportPath = '/BIS/Customer Care Call Detailed Report'
	ORDER BY el2.TimeStart desc
GO