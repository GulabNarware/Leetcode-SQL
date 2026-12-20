# Write your MySQL query statement below
select p1.firstName as firstName ,p1.lastName as lastName,A.city as city,A.state as state
from Person as p1
left join Address as A
on p1.personId = A.personid