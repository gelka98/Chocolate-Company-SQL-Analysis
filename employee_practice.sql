-- Separate course practice; not for production use.
-- Adding a new column
ALTER TABLE employee
ADD COLUMN Job_Designation VARCHAR(20) NOT NULL;

-- Dropping an existing column
ALTER TABLE employee
DROP COLUMN EMPBOD;

-- Renaming columns
ALTER TABLE employee
RENAME COLUMN PrevExperience TO EXPERIENCE;
ALTER TABLE employee
RENAME COLUMN EmpJoiningDate TO HIREDATE;

-- Aggregate functions
SELECT COUNT(EmpName) AS Total_Employee, SUM(salary), AVG(salary), MIN(salary), MAX(salary)
FROM employee
WHERE EXPERIENCE = 10;

-- Updating Job Designations
SET sql_safe_updates = 0;

UPDATE employee
SET Job_Designation = CASE EXPERIENCE
WHEN 1 THEN 'IT'
WHEN 2 THEN 'EXECUTIVE_TRAINEE'
WHEN 3 THEN 'EXECUTIVE_OFFICER'
WHEN 4 THEN 'Snr_Exec_Officer'
WHEN 5 THEN 'Ass_Manager'
WHEN 6 THEN 'MANAGER'
WHEN 7 THEN 'Snr_Manger'
WHEN 8 THEN 'Princpal_Manager'
WHEN 9 THEN 'Ass_Director'
WHEN 10 THEN 'Director'
END;

SET sql_safe_updates = 1;
