
--Check a particular process package
SELECT e.execution_id, e.package_name, epv.parameter_data_type, epv.parameter_name, epv.parameter_value 
, e.start_time, e.end_time
FROM ssisdb.catalog.execution_parameter_values epv
	inner join SSISDB.catalog.executions e on epv.execution_id = e.execution_id
	and e.execution_id in 	
	(select e.execution_id
	from ssisdb.catalog.execution_parameter_values epv
		inner join SSISDB.catalog.executions e on epv.execution_id = e.execution_id
	where package_name = 'StagingToRaw.dtsx'
		--and (parameter_name = 'EndDate' or parameter_name = 'StartDate' or parameter_name = 'ProcedureName')
		and CONVERT(varchar(500),parameter_value) like '%lsatcampaignpersondetail%'
		--and epv.execution_id = 90185
	--order by e.execution_id desc
	)
where package_name = 'StagingToRaw.dtsx'
and (parameter_name = 'EndDate' or parameter_name = 'StartDate' or parameter_name = 'ProcedureName')
order by e.execution_id desc

--check all
SELECT e.execution_id, e.package_name, epv.parameter_data_type, epv.parameter_name, epv.parameter_value 
, e.start_time, e.end_time
FROM ssisdb.catalog.execution_parameter_values epv
	inner join SSISDB.catalog.executions e on epv.execution_id = e.execution_id
where package_name = 'StageEthilPolicy.dtsx'
and (parameter_name = 'EndDate' or parameter_name = 'StartDate' or parameter_name = 'ProcedureName')
order by e.execution_id desc




