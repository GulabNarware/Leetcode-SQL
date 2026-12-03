# Write your MySQL query statement below
select d.name as Department  ,e.name Employee,e.salary Salary
from Employee as e
left join Department as d
on e.departmentId = d.id

where 3 > (
    select count(distinct e2.salary)
    from Employee as e2
    where e2.salary > e.Salary and 
    e.DepartmentId =e2.DepartmentId
)

