
--DC1PRD455
EXEC msdb.dbo.sp_update_job @job_name='TDBI: GREENFIELDS - Load Data Warehouse',@enabled = 1
EXEC msdb.dbo.sp_update_job @job_name='TDBI: GREENFIELDS - Update LastLoadDateTime',@enabled = 1
EXEC msdb.dbo.sp_update_job @job_name='TDBI GREENFIELDS - High Frequency',@enabled = 1
EXEC msdb.dbo.sp_update_job @job_name='Load MarketingDM',@enabled = 1


