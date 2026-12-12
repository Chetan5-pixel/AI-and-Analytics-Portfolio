CREATE DATABASE employee_database;
USE employee_database;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(50),
    job_title VARCHAR(50),
    salary DECIMAL(10,2),
    manager_id INT NULL,
    experience_years INT,
    city VARCHAR(50)
);

INSERT INTO employees
(emp_id, emp_name, department, job_title, salary, manager_id, experience_years, city)
VALUES
(101, 'Karan',  'IT',         'Software Developer',   95000.00, 107, 5, 'Delhi'),
(102, 'Simran', 'HR',         'HR Executive',         70000.00, 108, 4, 'Mumbai'),
(103, 'Arjun',  'Sales',      'Sales Executive',      85000.00, 109, 6, 'Delhi'),
(104, 'Vikas',  'Finance',    'Financial Analyst',    90000.00, 110, 7, 'Bangalore'),
(105, 'Rohit',  'Marketing',  'Marketing Executive',  80000.00, 110, 5, 'Pune'),
(106, 'Suresh', 'Operations', 'Operations Executive', 72000.00, 109, 8, 'Chennai'),
(107, 'Anjali', 'IT',         'Data Analyst',         88000.00, 109, 4, 'Delhi'),
(108, 'Priya',  'HR',         'Recruiter',            65000.00, NULL, 3, 'Mumbai'),
(109, 'Rahul',  'Sales',      'Sales Manager',       110000.00, NULL, 9, 'Delhi'),
(110, 'Neha',   'Finance',    'Senior Accountant',    98000.00, NULL, 8, 'Bangalore');

SELECT
    emp_id,
    emp_name,
    department,
    salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
                  );

SELECT
    emp_id,
    emp_name,
    department,
    salary
FROM employees
WHERE department IN (
    SELECT department
    FROM employees
    WHERE department = 'IT'
                           ); 

SELECT
    emp_id,
    emp_name,
    salary
FROM employees
WHERE salary = ANY (
    SELECT salary
    FROM employees
    WHERE department = 'IT'
);

SELECT
    emp_id,
    emp_name,
    department
FROM employees
WHERE department IN (
    SELECT department
    FROM employees
    WHERE emp_name = 'Priya'
);

SELECT
    emp_id,
    emp_name,
    department
FROM employees
WHERE department IN (
    SELECT department
    FROM employees
    WHERE emp_name = 'Rahul'
);

SELECT
    emp_id,
    emp_name,
    salary
FROM employees
WHERE salary > (
    SELECT salary
    FROM employees
    WHERE emp_name = 'Priya'
);

SELECT
    emp_id,
    emp_name,
    salary
FROM employees
WHERE salary < (
    SELECT salary
    FROM employees
    WHERE emp_name = 'Rahul'
);

SELECT
    emp_id,
    emp_name,
    salary
FROM employees
WHERE salary > ANY (
    SELECT salary
    FROM employees
    WHERE department = 'HR'
);

SELECT
    emp_id,
    emp_name,
    salary
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
);

SELECT
    emp_id,
    emp_name,
    salary
FROM employees
WHERE salary = (
    SELECT MIN(salary)
    FROM employees
);

SELECT
    emp_id,
    emp_name,
    department
FROM employees
WHERE department IN (
    SELECT department
    FROM employees
    WHERE salary > 70000
);

SELECT
    emp_id,
    emp_name,
    department
FROM employees
WHERE department IN (
    SELECT department
    FROM employees
    WHERE salary < 50000
);

SELECT
    emp_id,
    emp_name,
    department
FROM employees
WHERE department NOT IN (
    SELECT department
    FROM employees
    WHERE emp_name = 'Priya'
);

SELECT
    emp_id,
    emp_name,
    salary
FROM employees
WHERE salary NOT IN (
    SELECT salary
    FROM employees
    WHERE department = 'HR'
);

SELECT
    emp_id,
    emp_name,
    salary
FROM employees
WHERE department = 'IT'
  AND salary = (
      SELECT MAX(salary)
      FROM employees
  );	
  
SELECT
    emp_id,
    emp_name,
    salary
FROM employees
WHERE department = 'Sales'
  AND salary = (
      SELECT MIN(salary)
      FROM employees
      WHERE department = 'Sales'
  );
  
SELECT
    emp_id,
    emp_name,
    department
FROM employees
WHERE department IN (
    SELECT department
    FROM employees
    GROUP BY department
    HAVING COUNT(*) > 2
);

SELECT
    emp_id,
    emp_name,
    city
FROM employees
WHERE city IN (
    SELECT city
    FROM employees
    WHERE emp_name = 'Priya'
);

SELECT
    emp_id,
    emp_name,
    experience_years
FROM employees
WHERE experience_years > (
    SELECT AVG(experience_years)
    FROM employees
);

SELECT
    e.emp_id,
    e.emp_name,
    e.city,
    e.salary
FROM employees AS e
WHERE e.salary > (
    SELECT AVG(e.salary)
    FROM employees AS e
    WHERE e.city = e.city
);

WITH high_earners AS (
    SELECT
        emp_id,
        emp_name,
        department,
        salary
    FROM employees
    WHERE salary > 70000
)
SELECT *
FROM high_earners;

WITH department_avg as (
    SELECT 
    department,
    avg(salary) as avg_salary 
    FROM employees
    group by department
    )
    
    select* 
    from department_avg;
    
    WITH department_avg as (
    SELECT 
    department,
    avg(salary) as avg_salary 
    FROM employees
    group by department
    )
    
    select
         department,
         avg_salary
    from department_avg
    where avg_salary > '65000';
    
    
   WITH department_max AS (
    SELECT
        department,
        MAX(salary) AS max_salary
    FROM employees
    GROUP BY department
)
SELECT
    department,
    max_salary
FROM department_max;
    
    WITH department_min AS (
    SELECT
        department,
        min(salary) AS min_salary
    FROM employees
    GROUP BY department
)
SELECT
    department,
    min_salary
FROM department_min;
    
WITH company_avg AS (
    SELECT AVG(salary) AS avg_salary
    FROM employees
)
SELECT
    e.emp_id,
    e.emp_name,
    e.salary
FROM employees AS e
CROSS JOIN company_avg AS c
WHERE e.salary > c.avg_salary;    

   WITH department_avg as (
    SELECT 
    department,
    avg(salary) as avg_salary 
    FROM employees
    group by department
    )
    
    select
         department,
         avg_salary
    from department_avg
    where avg_salary > '65000';
    
 WITH department_count as (
    SELECT 
    department,
    count(*) as employee_count
    FROM employees
    group by department
    )
    
    select
         department
    from department_count
    where employee_count > 2;
SELECT e.emp_id, e.emp_name, e.department, e.salary
FROM employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department = e.department
);

SELECT e.emp_id, e.emp_name, e.department, e.salary
FROM employees e
WHERE e.salary < (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department = e.department
);

SELECT e.emp_id, e.emp_name, e.department, e.salary
FROM employees e
WHERE e.salary = (
    SELECT MAX(e2.salary)
    FROM employees e2
    WHERE e2.department = e.department
);

SELECT e.emp_id, e.emp_name, e.department, e.salary
FROM employees e
WHERE e.salary = (
    SELECT MIN(e2.salary)
    FROM employees e2
    WHERE e2.department = e.department
);

SELECT e.emp_id, e.emp_name, e.city, e.salary
FROM employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.city = e.city
);

SELECT department, avg_salary
FROM (
    SELECT department, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department
) AS dept_avg
WHERE avg_salary > 60000;

SELECT 
      emp_name,
      salary, 
      AVG(salary) OVER() AS company_avg_salary
      FROM employees;
      
SELECT 
      emp_name,
      department,
      salary, 
      AVG(salary) OVER(partition by department) AS department_avg_salary
      FROM employees;

SELECT 
      emp_name,
      emp_id,
      salary, 
      ROW_NUMBER()
      over (
      order by salary DESC, emp_id )
      AS salary_position
      FROM employees;

SELECT 
      emp_name,
      emp_id,
      salary, 
      RANK()
      over (
      order by salary DESC )
      AS salary_RANK
      FROM employees;

SELECT 
    emp_name,
    department,
    MAX(salary) 
    OVER (partition by department) 
    as department_max_salary
    FROM employees;
    
    SELECT 
		 emp_name,
         department,
         count(*) over (partition by department)
         as department_employee_count
         FROM employees;


 SELECT 
		 emp_name,
         department,
         salary,
         sum(salary) over (partition by department)
         as department_payroll
         FROM employees;

 SELECT 
		 emp_name,
         department,
         salary,
         sum(salary) over (order by  emp_id, salary ASC
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
         as department_payroll
         FROM employees;

SELECT 
     emp_id,
     salary,
     LAG(salary) over ( order by salary asc)
     as privious_salary
     from employees;


SELECT 
     emp_id,
     salary,
     LAG(salary) over ( order by salary)
     as privious_salary, 
     salary - LAG(salary) over (order by salary) as real_salary
     from employees;

SELECT 
     emp_id,
     salary,
     LAG(salary) over (partition by department order by salary asc)
     as privious_salary
     from employees;


WITH RANKED_employees as (
       select 
       emp_name,
       department,
       salary,
       DENSE_RANK() OVER (partition by department order by salary DESC)
       as salary_rank
       FROM employees
       )
       select
            emp_name,
            department,
            salary,
            salary_rank
            from RANKED_employees
            where salary_rank <=2;
            
SELECT 
      emp_name,
      salary,
      AVG(salary) OVER () AS company_avg_salary
FROM employees;

SELECT 
      emp_name,
      salary,
      department,
      AVG(salary) OVER () AS department_avg_salary
FROM employees;

SELECT 
     emp_name,
     department,
     MAX(salary) OVER (partition by department) AS max_department_salary
FROM employees;

SELECT 
     emp_name,
     emp_id,
     department,
     MIN(salary) OVER (partition by department) AS min_department_salary
FROM employees;

SELECT 
     emp_name,
     emp_id,
     department,
     sum(salary) OVER (partition by department) AS sum_department_salary
FROM employees;

SELECT 
     emp_name,
     emp_id,
     department,
     COUNT(*) OVER (partition by department) AS department_emp_count
FROM employees;

SELECT
     emp_name,
     emp_id,
     salary,
     ROW_NUMBER() OVER (ORDER by salary desc) as row_num
     from employees;
     
SELECT
     emp_name,
     emp_id,
     salary,
RANK() OVER( ORDER BY salary desc ) as ranked_salary
FROM employees;

SELECT 
	emp_id,
    emp_name,
    department,
DENSE_RANK() over ( order by salary DESC ) as dense_ranked_salary
FROM employees;

SELECT
     emp_name,
     emp_id,
     salary,
ROW_NUMBER() OVER( ORDER BY salary ASC, emp_id ASC ) AS row_salary_num
FROM employees;

SELECT 
     emp_name,
     department,
     salary,
RANK () OVER( ORDER BY salary DESC, department DESC ) AS ranked_employee_salary 
FROM employees;

SELECT
     emp_name,
     department,
     salary,
DENSE_RANK () OVER (partition by department ORDER BY salary DESC) as department_ranked_salary
FROM employees;  

SELECT
    emp_id,
    emp_name,
    department,
    salary,
    NTILE(4) OVER (
        ORDER BY salary DESC
    ) AS salary_group
FROM employees;

SELECT
    emp_name,
    salary,
    AVG(salary) OVER () AS company_avg_salary,
    salary - AVG(salary) OVER () AS salary_difference
FROM employees;

SELECT
    emp_name,
    salary,
    SUM(salary) OVER (
        ORDER BY salary ASC
    ) AS running_total_salary
FROM employees;

SELECT 
     emp_name,
     emp_id,
     salary,
     department,
SUM(salary) OVER ( partition by department ORDER BY salary asc) as department_running_salary
FROM employees;

SELECT 
     emp_name,
     emp_id,
     salary,
LAG (salary) over (order by salary asc) as preivous_salary
FROM employees;

SELECT 
     emp_name,
     emp_id,
     salary,
LEAD (salary) over (order by salary asc) as next_salary
FROM employees;

SELECT 
     emp_name,
     emp_id,
     salary,
     department,
LAG (salary) over (order by salary asc) as preivous_salary
FROM employees;

SELECT
     emp_name
     emp_id,
     salary,
     department,
LEAD (salary) over (order by salary DESC) as next_salary
FROM employees;

SELECT 
      emp_name,
      emp_id,
      salary,
LAG(salary) over( order by salary asc) as previous_salary,
salary - LAG(salary) OVER ( ORDER BY salary ASC) as salary_diffrence
FROM employees;

SELECT 
	emp_name,
    emp_id,
    department,
    salary,
    MAX(salary) over( partition  by department) as highest_department_salary, 
    MAX(salary) over (partition by department) - salary as salary_gap
    FROM employees;
    
SELECT
     emp_name,
     salary,
     department,
 AVG(salary) over (partition by department) as highest_department_salary,
 AVG(salary) over (partition by department) - salary as calculated_minus_salary
 FROM employees; 
 
SELECT
    emp_id,
    emp_name,
    department,
    salary,
    FIRST_VALUE(salary) OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS highest_department_salary
FROM employees;

SELECT 
	emp_name,
    emp_id,
    department,
    salary,
LAST_VALUE(salary) OVER (
	partition by department
	ORDER BY salary ASC 
    ) as lowest_department_salary 
    FROM employees;
    
WITH ranked_employees AS (
    SELECT
        emp_id,
        emp_name,
        department,
        salary,
        RANK() OVER (
            PARTITION BY department
            ORDER BY salary DESC
        ) AS salary_rank
    FROM employees
)
SELECT
    emp_id,
    emp_name,
    department,
    salary
FROM ranked_employees
WHERE salary_rank = 1
ORDER BY department;

WITH ranked_employees AS (
    SELECT
        emp_id,
        emp_name,
        department,
        salary,
        DENSE_RANK() OVER (
            PARTITION BY department
            ORDER BY salary DESC
        ) AS salary_rank
    FROM employees
)
SELECT
    emp_id,
    emp_name,
    department,
    salary
FROM ranked_employees
WHERE salary_rank = 2
ORDER BY department;

WITH department_salary AS (
    SELECT
        emp_id,
        emp_name,
        department,
        salary,
        AVG(salary) OVER (
            PARTITION BY department
        ) AS department_avg_salary
    FROM employees
)
SELECT
    emp_id,
    emp_name,
    department,
    salary,
    department_avg_salary
FROM department_salary
WHERE salary > department_avg_salary
ORDER BY department, salary DESC;

WITH department_salary AS (
    SELECT
        emp_id,
        emp_name,
        department,
        salary,
        AVG(salary) OVER (
            PARTITION BY department
        ) AS department_avg_salary
    FROM employees
)
SELECT
    emp_id,
    emp_name,
    department,
    salary,
    department_avg_salary
FROM department_salary
WHERE salary < department_avg_salary
ORDER BY department, salary ASC;

WITH salary_comparison AS (
    SELECT
        emp_id,
        emp_name,
        department,
        salary,
        LAG(salary) OVER (
            PARTITION BY department
            ORDER BY salary ASC
        ) AS previous_salary
    FROM employees
)
SELECT
    emp_id,
    emp_name,
    department,
    salary,
    previous_salary
FROM salary_comparison
WHERE salary > previous_salary
ORDER BY department, salary ASC;

WITH salary_comparison AS (
    SELECT
        emp_id,
        emp_name,
        department,
        salary,
        LEAD(salary) OVER (
            PARTITION BY department
            ORDER BY salary ASC
        ) AS next_salary
    FROM employees
)
SELECT
    emp_id,
    emp_name,
    department,
    salary,
    next_salary
FROM salary_comparison
WHERE salary < next_salary
ORDER BY department, salary ASC;

SELECT
    emp_id,
    emp_name,
    department,
    salary,
    NTILE(4) OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS salary_quartile
FROM employees
ORDER BY department, salary DESC;

SELECT
    department,
    emp_name,
    salary,
    RANK() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS salary_rank,
    AVG(salary) OVER (
        PARTITION BY department
    ) AS department_avg_salary,
    MAX(salary) OVER (
        PARTITION BY department
    ) AS department_max_salary,
    MAX(salary) OVER (
        PARTITION BY department
    ) - salary AS gap_from_maximum
FROM employees
ORDER BY department, salary DESC;

SELECT
    emp_name,
    department,
    salary,
    LAG(salary) OVER (
        PARTITION BY department
        ORDER BY salary ASC
    ) AS previous_salary,
    LEAD(salary) OVER (
        PARTITION BY department
        ORDER BY salary ASC
    ) AS next_salary,
    AVG(salary) OVER (
        PARTITION BY department
    ) AS department_avg_salary,
    RANK() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees
ORDER BY department, salary ASC;

WITH ranked_employees AS (
    SELECT
        emp_id,
        emp_name,
        department,
        city,
        salary,
        RANK() OVER (
            PARTITION BY city
            ORDER BY salary DESC
        ) AS salary_rank
    FROM employees
)
SELECT
    emp_id,
    emp_name,
    department,
    city,
    salary
FROM ranked_employees
WHERE salary_rank = 1
ORDER BY city;

SELECT * FROM employees;
DESCRIBE employees;

SELECT
    emp_id,
    emp_name,
    department,
    job_title,
    salary
FROM employees;

SELECT *
FROM employees
WHERE department = 'IT';

SELECT *
FROM employees
WHERE salary > 70000;

SELECT *
FROM employees
WHERE salary BETWEEN 50000 AND 80000;

SELECT *
FROM employees
WHERE city IN ('Delhi', 'Noida')
ORDER BY salary DESC;

SELECT
    emp_name,
    salary,
    salary * 12 AS annual_salary
FROM employees;

SELECT COUNT(*) AS total_employees
FROM employees;

SELECT
    AVG(salary) AS average_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employees;

SELECT
    department,
    COUNT(*) AS employee_count,
    AVG(salary) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 60000;

SELECT
    e.emp_id,
    e.emp_name AS employee_name,
    e.department,
    e.manager_id,
    m.emp_name AS manager_name
FROM employees e
INNER JOIN employees m
    ON e.manager_id = m.emp_id;
    
    SELECT
    e.emp_id,
    e.emp_name AS employee_name,
    e.department,
    e.manager_id,
    m.emp_name AS manager_name
FROM employees e
LEFT JOIN employees m
    ON e.manager_id = m.emp_id;
    
SELECT
    e.emp_name AS employee_name,
    e.salary AS employee_salary,
    m.emp_name AS manager_name,
    m.salary AS manager_salary
FROM employees e
INNER JOIN employees m
    ON e.manager_id = m.emp_id;
    
SELECT
    e.emp_id,
    e.emp_name AS employee_name,
    e.salary AS employee_salary,
    m.emp_name AS manager_name,
    m.salary AS manager_salary
FROM employees e
INNER JOIN employees m
    ON e.manager_id = m.emp_id
WHERE e.salary > m.salary;

SELECT
    e.emp_id,
    e.emp_name AS employee_name,
    e.department AS employee_department,
    m.emp_name AS manager_name,
    m.department AS manager_department
FROM employees e
INNER JOIN employees m
    ON e.manager_id = m.emp_id
WHERE m.department = 'IT';

SELECT
    m.emp_id AS manager_id,
    m.emp_name AS manager_name,
    COUNT(e.emp_id) AS total_direct_reports
FROM employees m
INNER JOIN employees e
    ON m.emp_id = e.manager_id
GROUP BY
    m.emp_id,
    m.emp_name
HAVING COUNT(e.emp_id) >= 2
ORDER BY total_direct_reports DESC;

SELECT
    e.emp_name AS employee_name,
    m.emp_name AS manager_name,
    e.salary AS employee_salary,
    m.salary AS manager_salary,
    e.salary - m.salary AS salary_difference
FROM employees e
LEFT JOIN employees m
    ON e.manager_id = m.emp_id;
    
SELECT *
FROM employees
WHERE salary IN (
    SELECT salary
    FROM employees
    WHERE department = 'IT'
);

SELECT *
FROM employees
WHERE department = (
    SELECT department
    FROM employees
    WHERE emp_name = 'Priya'
);

SELECT *
FROM employees
WHERE salary < (
    SELECT MIN(salary)
    FROM employees
    WHERE department = 'IT'
);

SELECT *
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
);

SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

SELECT *
FROM employees e
WHERE EXISTS (
    SELECT 1
    FROM employees m
    WHERE m.emp_id = e.manager_id
);

SELECT *
FROM employees e
WHERE salary = (
    SELECT MAX(e2.salary)
    FROM employees e2
    WHERE e2.department = e.department
);

SELECT *
FROM employees e
WHERE salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department = e.department
);

SELECT *
FROM employees
WHERE salary > ALL (
    SELECT salary
    FROM employees
    WHERE department = 'HR'
);

WITH department_averages AS (
    SELECT
        department,
        AVG(salary) AS average_salary
    FROM employees
    GROUP BY department
),
above_average_employees AS (
    SELECT
        e.emp_id,
        e.emp_name,
        e.department,
        e.salary,
        d.average_salary
    FROM employees e
    INNER JOIN department_averages d
        ON e.department = d.department
    WHERE e.salary > d.average_salary
)
SELECT *
FROM above_average_employees
ORDER BY department, salary DESC;

WITH high_earners AS (
    SELECT *
    FROM employees
    WHERE salary > 70000
)
SELECT *
FROM high_earners;

WITH department_averages AS (
    SELECT
        department,
        AVG(salary) AS average_salary
    FROM employees
    GROUP BY department
)
SELECT
    department,
    average_salary
FROM department_averages
WHERE average_salary > 60000;

WITH department_counts AS (
    SELECT
        department,
        COUNT(*) AS employee_count
    FROM employees
    GROUP BY department
)
SELECT
    department,
    employee_count
FROM department_counts
WHERE employee_count >= 3;

WITH department_counts AS (
    SELECT
        department,
        COUNT(*) AS employee_count
    FROM employees
    GROUP BY department
)
SELECT
    department,
    employee_count
FROM department_counts
WHERE employee_count >= 3;

WITH department_maximum AS (
    SELECT
        department,
        MAX(salary) AS max_salary
    FROM employees
    GROUP BY department
)
SELECT
    e.emp_id,
    e.emp_name,
    e.department,
    e.salary
FROM employees e
INNER JOIN department_maximum d
    ON e.department = d.department
    AND e.salary = d.max_salary
ORDER BY e.department;

WITH department_averages AS (
    SELECT
        department,
        AVG(salary) AS average_salary
    FROM employees
    GROUP BY department
),
above_average_employees AS (
    SELECT
        e.emp_id,
        e.emp_name,
        e.department,
        e.salary,
        d.average_salary
    FROM employees e
    INNER JOIN department_averages d
        ON e.department = d.department
    WHERE e.salary > d.average_salary
)
SELECT *
FROM above_average_employees
ORDER BY department, salary DESC;

WITH ranked_employees AS (
    SELECT
        emp_id,
        emp_name,
        department,
        salary,
        RANK() OVER (
            PARTITION BY department
            ORDER BY salary DESC
        ) AS salary_rank
    FROM employees
)
SELECT
    emp_id,
    emp_name,
    department,
    salary,
    salary_rank
FROM ranked_employees
WHERE salary_rank = 1
ORDER BY department;

WITH ranked_employees AS (
    SELECT
        emp_id,
        emp_name,
        department,
        salary,
        DENSE_RANK() OVER (
            PARTITION BY department
            ORDER BY salary DESC
        ) AS salary_rank
    FROM employees
)
SELECT
    emp_id,
    emp_name,
    department,
    salary,
    salary_rank
FROM ranked_employees
WHERE salary_rank <= 2
ORDER BY department, salary DESC;

WITH department_salary_ranks AS (
    SELECT
        emp_id,
        emp_name,
        department,
        salary,
        RANK() OVER (
            PARTITION BY department
            ORDER BY salary DESC
        ) AS salary_rank
    FROM employees
)
SELECT
    emp_id,
    emp_name,
    department,
    salary,
    salary_rank
FROM department_salary_ranks
WHERE salary_rank IN (1, 2)
ORDER BY department, salary DESC;

SELECT
    emp_id,
    emp_name,
    department,
    salary,
    AVG(salary) OVER () AS company_avg_salary
FROM employees;

SELECT
    emp_id,
    emp_name,
    department,
    salary,
    AVG(salary) OVER (
        PARTITION BY department
    ) AS department_avg_salary
FROM employees;

SELECT
    emp_id,
    emp_name,
    salary,
    ROW_NUMBER() OVER (
        ORDER BY salary DESC
    ) AS salary_position
FROM employees;

SELECT
    emp_id,
    emp_name,
    salary,
    RANK() OVER (
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;

SELECT
    emp_id,
    emp_name,
    department,
    salary,
    DENSE_RANK() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS department_salary_rank
FROM employees;

SELECT
    emp_id,
    emp_name,
    salary,
    SUM(salary) OVER (
        ORDER BY salary ASC, emp_id ASC
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_salary_total
FROM employees;

SELECT
    emp_id,
    emp_name,
    department,
    salary,
    LAG(salary) OVER (
        PARTITION BY department
        ORDER BY salary ASC
    ) AS previous_salary
FROM employees;

SELECT
    emp_id,
    emp_name,
    department,
    salary,
    LEAD(salary) OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS next_salary
FROM employees;

SELECT
    emp_id,
    emp_name,
    salary,
    AVG(salary) OVER (
        ORDER BY salary ASC, emp_id ASC
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS moving_avg_salary
FROM employees;