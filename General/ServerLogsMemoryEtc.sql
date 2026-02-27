

SELECT dosi.physical_memory_kb, 
       dosi.virtual_memory_kb, 
       dosi.committed_kb, 
       dosi.committed_target_kb
FROM sys.dm_os_sys_info dosi;
--physical_memory_kb – total amount of physical memory on the machine
--virtual_memory_kb – total amount of virtual address space available to the process in user mode
--committed_kb – committed memory in kilobytes (KB) in the memory manager
--committed_target_kb – amount of memory, in kilobytes (KB), that can be consumed by SQL Server memory manager


SELECT dosm.total_physical_memory_kb, 
       dosm.available_physical_memory_kb, 
       dosm.system_memory_state_desc
FROM sys.dm_os_sys_memory dosm;
--total_physical_memory_kb – total amount of physical memory available to the operating system
--available_physical_memory_kb – total amount of physical memory available
--system_memory_state_desc – explanation of the memory state (Available physical memory high or low/Physical memory usage is steady/Physical memory state is transitioning)


SELECT dopm.physical_memory_in_use_kb, 
       dopm.process_physical_memory_low, 
       dopm.process_virtual_memory_low
FROM sys.dm_os_process_memory dopm;
--physical_memory_in_use_kb – indicates the process working set in KB
--process_physical_memory_low – indicates that the process is responding to low physical memory notification
--process_virtual_memory_low – indicates that low virtual memory condition has been detected
--If both flags are zero, you’re in good shape.

SELECT c.name, 
       c.value_in_use
FROM sys.configurations c
WHERE c.name LIKE '%server memory%';



sp_who2

SELECT top 100 * FROM SSISDB.catalog.operation_messages
--order by message_time desc


where operation_id = 3688524


SELECT TOP (1000) o.[operation_id]
      ,[operation_type]
      ,[created_time]
      ,[object_type]
      ,[object_id]
      ,[object_name]
      ,[status]
      ,[start_time]
      ,[end_time]
      ,[caller_sid]
      ,[caller_name]
      ,[process_id]
      ,[stopped_by_sid]
      ,[stopped_by_name]
      ,[operation_guid]
      ,[server_name]
      ,[machine_name]
	  ,op.*
  FROM [SSISDB].[internal].[operations] o
  left join SSISDB.catalog.operation_messages om on o.operation_id = om.operation_id
  left join SSISDB.[internal].internal.packages op on o.operation_id = op.operation_id
  WHERE o.operation_id >= 3688520


  select * from internal.executions
  where name like '%suncorp%'