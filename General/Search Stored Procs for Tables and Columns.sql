

/*

	Notes: 
		- You need to be connected to the database the stored procedure is on.
		- Not fullproof, must check stored procedures manually for any joins or crazy functions as those will not be returned

*/


SELECT object_id FROM sys.objects WHERE name = 'obc.usp_upgradesCampagin'

SELECT * 
FROM sys.dm_sql_referenced_entities ('usp_DirectMail_VMA', 'OBJECT')
where referenced_database_name = 'I3_BI_Staging'
