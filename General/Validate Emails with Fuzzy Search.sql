


;WITH CTE_Test
AS
(
	select 'tam++++++smith@gmail.com' as ClientEmail
)
select CASE WHEN ClientEmail like '%@no.com%' THEN 0
			WHEN ClientEmail like '%@example%' THEN 0
			WHEN ClientEmail like '% %' THEN 0
			WHEN ClientEmail like '%@%@%' THEN 0
            WHEN ClientEmail like ('%["(),:;<>\]%') then 0
			WHEN ClientEmail LIKE '%_@__%.__%'  
				AND PATINDEX('%[^a-z,0-9,+,@,.,_,\-]%', ClientEmail) = 0 THEN 1
			ELSE 0
			END AS ClientEmailValidFlag
from CTE_Test