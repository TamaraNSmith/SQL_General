

--use Analysis

--Use EthilReport
--Use ILParty
--Use AIL_Current
--USE I3_bi_Staging



 --use businessintelligence
 
SELECT DISTINCT
       o.name AS Object_Name,
       o.type_desc,
	   m.definition
  FROM sys.sql_modules m
       INNER JOIN
       sys.objects o
         ON m.object_id = o.object_id
 WHERE o.name Like '%GetCampaignLead%'
 --AND o.type_desc = 'SQL_STORED_PROCEDURE'

