
--4260
--4564 --duplicate partyadobelinks.
select 
--distinct
ai.AdobeId, pal.*, 
ROW_NUMBER() OVER(Partition By pal.AdobeId ORDER BY pal.AdobeId, pal.CreatedDateTime desc) as RowNumber
from #DNCAdobeIds ai
left join ilparty.dbo.partyadobelink pal on ai.adobeid = pal.AdobeId
where IsDeleted = 0



