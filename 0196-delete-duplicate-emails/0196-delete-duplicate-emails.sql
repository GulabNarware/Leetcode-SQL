# Write your MySQL query statement belo
delete p2
from Person as p1 
INNER JOIN Person as p2
where p1.email=p2.email and p1.id<p2.id