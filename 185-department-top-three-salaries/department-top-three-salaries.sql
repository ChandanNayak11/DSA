# Write your MySQL query statement below
SELECT e.name AS Employee, d.name AS Department, e.salary AS Salary
FROM Employee e
JOIN Department d
    ON e.departmentId = d.id
WHERE 3 > (
    SELECT COUNT(DISTINCT e2.salary)
    FROM Employee e2
    WHERE e2.salary > e.salary
    AND e2.departmentId = e.departmentId
)
