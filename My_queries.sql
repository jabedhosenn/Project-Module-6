-- A) Three second lowest salary
SELECT DISTINCT salary
FROM employee
ORDER BY salary ASC
LIMIT 1 OFFSET 2;

-- B) Second lowest salary
SELECT MIN(salary) AS second_lowest_salary
FROM employee
WHERE salary > (
    SELECT MIN(salary)
    FROM employee
);

-- C) Pending balance from account table
SELECT OPEN_BRANCH_ID,
   AVG(PENDING_BALANCE) AS avg_pending_balance
FROM account
WHERE STATUS = 'ACTIVE'
GROUP BY OPEN_BRANCH_ID
HAVING AVG(PENDING_BALANCE) < 4300;


-- D) Pagination queries
SELECT *
FROM employee
ORDER BY EMP_ID
LIMIT 5 OFFSET 5;

-- Explaination : 
-- LIMIT controls number of rows per page.
-- OFFSET skips the number of rows from the start.

-- E) Total number of branches including Head branch
SELECT COUNT(OPEN_BRANCH_ID) AS total_branches
FROM account;