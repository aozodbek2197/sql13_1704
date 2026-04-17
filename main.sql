-- 1-mashq
WITH ranked AS (
    SELECT 
        company,
        salary,
        ROW_NUMBER() OVER (PARTITION BY company ORDER BY salary) AS rn,
        COUNT(*) OVER (PARTITION BY company) AS total
    FROM employee
)
SELECT company, ROUND(AVG(salary), 0) AS median_salary
FROM ranked
WHERE rn IN (FLOOR((total+1)/2), CEIL((total+1)/2))
GROUP BY company;
-- 2-mashq
SELECT name
FROM employee e
WHERE id IN (
    SELECT managerId 
    FROM employee 
    WHERE managerId IS NOT NULL
    GROUP BY managerId 
    HAVING COUNT(*) >= 5
);
