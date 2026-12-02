# Write your MySQL query statement below
with cte as (select *
from Insurance
where (lat,lon) in (
    select lat ,lon 
    from insurance 
    group by lat,lon
        having count(*)=1

)

)

select round(sum(tiv_2016),2) as tiv_2016
from cte 
where  tiv_2015 in (
    select  tiv_2015 
    from insurance
    group by  tiv_2015 
        having count(*)>1
);