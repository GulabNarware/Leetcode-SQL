-- with temp as 
-- ( select accepter_id,count(accepter_id ) as c1
--   from RequestAccepted 
--   group by accepter_id
-- ) 

-- select r1.requester_id as id,count(r1.requester_id)+COALESCE(temp.c1,0) as num
-- from RequestAccepted as r1
-- left join temp
-- on r1.requester_id =temp.accepter_id
-- group by r1.requester_id
-- order by num desc
-- limit 1


with ans as (select requester_id as id 
from RequestAccepted 
UNION ALL 
select accepter_id
from RequestAccepted )

select ans.id as id ,count(*) as num
from ans 
group by ans.id
order by num desc
limit 1


