

with ans as (select mr.* ,u.name,m.title
from MovieRating as mr

left join users as u
on mr.user_id =u.user_id

left join Movies as m
on mr.movie_id=m.movie_id)

(
select name as results
from ans 
group by  user_id
order by count(name) desc ,name
limit 1)

UNION ALL

(
select title
from ans 
where date_format(created_at,'%Y-%m')='2020-02'
group by title 
order by AVG(rating) desc ,title
limit 1
)