

/*
	If we get 0 AND 1, and ALL completions are Archived - SHOW THE BUTTON
	If we get 2 AND 3 and any combination of completion status, SHOW THE BUTTON

	
	If we get 0 AND 1, and any combination of completion status - HIDE THE BUTTON
	If we get 0 OR 1 AND 2 OR 3 and any combination of completion status,  HIDE THE BUTTON

	less than 3 second requirement
*/

DECLARE @Email varchar(100) = 'SHTest13@test.comTESTADDRESS1';

WITH 
CTE_TEMP (accountno)
AS
(
    SELECT c1.ACCOUNTNO FROM Goldmine..CONTACT1 c1 WHERE TRIM(c1.P1EMAIL) = @Email
    UNION
    SELECT c2.ACCOUNTNO FROM Goldmine..CONTACT2 c2 WHERE TRIM(c2.UMAX) = @Email
    UNION
    SELECT cu.ACCOUNTNO FROM Goldmine..CONTSUPP cu WHERE TRIM(CONCAT(cu.CONTSUPREF, cu.ADDRESS1)) = @Email
)
, CTE_Final
AS
(
	SELECT
		1 As Flag,
		ct.accountno,
		c.id, 
		c.status,
		ISNULL(oc.OwnerId, 0) AS OwnerID,
		CASE 
			WHEN (ISNULL(oc.OwnerId, 0) = 0 or ISNULL(oc.OwnerId, 0) = 1) AND c.status = 'Archived' THEN 'True'
			WHEN (ISNULL(oc.OwnerId, 0) = 2 or ISNULL(oc.OwnerId, 0) = 3) THEN 'True'
			ELSE 'Nothing'
		END AS 'Condition'
	FROM
		CTE_TEMP ct
	LEFT JOIN Goldmine.dbo.LB_OWNER_CONTACT oc ON ct.AccountNo = oc.accountno
	INNER JOIN Goldmine.dbo.LB_COMPLETION c ON ct.accountno = c.accountno
)
SELECT 
	CASE
        WHEN COUNT(*) = SUM(CASE WHEN Condition = 'True' THEN 1 ELSE 0 END) THEN 'True'
        ELSE 'False'
    END AS final_result
FROM CTE_Final
