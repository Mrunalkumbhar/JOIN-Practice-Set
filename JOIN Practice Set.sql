-- JOIN Practice Set
-- Q1 Display: first_name age salary using an INNER JOIN. 
-- Q2 Display all employees and their salaries even if salary information does not exist. 
-- Q3 Display: first_name occupation department name using three tables. 
-- Q4 Find employees earning more than 60,000. Q17 Find employees whose department is Finance.
select dem.first_name,dem.age,sal.salary
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id=sal.employee_id;

select *
from employee_demographics as dem
left join employee_salary as sal
on dem.employee_id=sal.employee_id;

select *
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id=sal.employee_id;

select dem.first_name,sal.occupation,dep.department_name
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id=sal.employee_id
join parks_departments as dep
on sal.dept_id=dep.department_id;

select * from employee_salary 
where salary>60000;

select sal.first_name,dep.department_name
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id
where  department_name='Finance' ;

-- Q6 Find employees who do not belong to any department.

select sal.first_name, dep.department_name
from employee_salary as sal
left join parks_departments as dep
on sal.dept_id=dep.department_id
where dep.department_id is null;

-- Q7 Display employee name,salary,department name.
select sal.first_name , sal.salary, dep.department_name
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id;

-- Q8 Find all employees working in "Parks and Recreation".
select sal.first_name , sal.salary, dep.department_name
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id
where dep.department_name='Parks and Recreation';


-- Q9 Display all departments and the number of employees in each department.
select count(*) as no_of_emp ,dep.department_name
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id
group by dep.department_name;

-- Q10 Find the department with the highest average salary.
select dep.department_name,avg(salary) as avg_salary
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id
group by dep.department_name
order by avg_salary desc
limit 1;

-- Q11 Find employees who earn more than 70,000 and show their department name.
select sal.first_name , sal.salary, dep.department_name
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id
where sal.salary>70000;

-- Q12 Find departments that currently have no employees.
select  dep.department_name
from  parks_departments dep
left join employee_salary sal
on sal.dept_id=dep.department_id
where  sal.dept_id is null;

-- Q1 Display employee name, age, and salary.
select dem.first_name,dem.age,sal.salary
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id=sal.employee_id;

-- Q2. Display every employee along with salary information, 
-- including employees who don't have a salary record.
select dem.first_name,sal.salary
from employee_demographics as dem
left join employee_salary as sal
on dem.employee_id=sal.employee_id;

-- Q3. Display employee name, occupation, and department name.
select sal.first_name ,dep.department_name,sal.occupation
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id;
-- Q4. Find employees who are not assigned to any department.
select sal.first_name ,dep.department_name
from employee_salary as sal
left join parks_departments as dep
on sal.dept_id=dep.department_id
where dep.department_id is null;
-- Q5. Display all departments and the employees working in them.
select sal.first_name ,dep.department_name
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id;
-- Q6. Find departments that currently have no employees.
select dep.department_name
from employee_salary as sal
right join parks_departments as dep
on sal.dept_id=dep.department_id
where sal.employee_id is null;

-- Q7. Display employee name and department name 
-- for employees working in Finance.
select sal.first_name ,dep.department_name
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id
where dep.department_name='Finance';

-- Q8. Display employee name, age, occupation, salary, 
-- and department name.
select dem.first_name ,dem.age,sal.occupation,sal.salary,
dep.department_name
from employee_demographics dem
join employee_salary as sal
on dem.employee_id=sal.employee_id
join parks_departments as dep
on sal.dept_id=dep.department_id;
-- Q9. Find employees earning more than 60,000 
-- and show their department names.
select dem.first_name ,dem.age,sal.occupation,sal.salary,
dep.department_name
from employee_demographics dem
join employee_salary as sal
on dem.employee_id=sal.employee_id
join parks_departments as dep
on sal.dept_id=dep.department_id
where sal.salary>60000;
-- Q10. Display all salary records, 
-- even if demographic information is missing.

select *
from employee_demographics dem
right join employee_salary as sal
on dem.employee_id=sal.employee_id;
-------------------------------------------------------------
-- Q11. Display employees and their salaries, 
-- ordered by salary from highest to lowest.
select * from employee_salary
order by salary desc;
-- Q12. Find employees whose salary is between 50,000 and 70,000 
-- and show department names.
select sal.first_name,sal.salary,dep.department_name 
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id
where salary between 50000 and 70000 
order by sal.salary;
-- Q13. Display all employees and their department names. 
-- Employees without departments should still appear.alter
select sal.first_name,dep.department_name
from employee_salary as sal
left join parks_departments as dep
on sal.dept_id=dep.department_id;

-- Q14. Count how many employees work in each department.
select dep.department_name,count(*) as no_emp
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id
group by department_name;

-- Q15. Show department names and total salary paid in each department.
select dep.department_name,sum(sal.salary)
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id
group by department_name;
-- Q16. Show department names and average salary in each department.
select dep.department_name,avg(sal.salary)
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id
group by department_name;
-- Q17. Find the department with the highest average salary.
select dep.department_name,avg(sal.salary) as avg_salary
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id
group by dep.department_name
order by avg_salary desc
limit 1;
-- Q18. Find the department with the largest number of employees.
select dep.department_name,count(*) as no_emp
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id
group by dep.department_name
order by no_emp desc
limit 1;
-- Q19. Display employees working in either Finance or Healthcare.
select dep.department_name,sal.first_name
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id
where dep.department_name='Finance' or dep.department_name='Healthcare';

-- Q20. Display all departments, including departments 
-- with no employees.
select dep.department_name,sal.first_name
from employee_salary as sal
right join parks_departments as dep
on sal.dept_id=dep.department_id;
-----------------------------------------------------------------
-- Q21. Find the highest-paid employee and show their department.
select dep.department_name,sal.first_name,sal.salary
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id
order by sal.salary desc
limit 1;
-- Q22. Find the lowest-paid employee and show their department.
select dep.department_name,sal.first_name,sal.salary
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id
order by sal.salary asc
limit 1;
-- Q23. Find employees older than 40 and show their occupation 
-- and department.
select dem.first_name,sal.occupation,dep.department_name
from employee_demographics as dem
join employee_salary as sal
on dem.employee_id=sal.employee_id
join parks_departments as dep
on sal.dept_id=dep.department_id
where dem.age>40;
-- Q24. Display employee names whose department name starts with "P".
select dep.department_name,sal.first_name
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id
where dep.department_name like 'P%';
-- Q25. Find employees who have salary records but no matching 
-- demographic records.
select sal.first_name,sal.salary
from employee_demographics as dem
right join employee_salary sal
on dem.employee_id=sal.employee_id
where dem.employee_id is null;

-- Q26. Find employees who have demographic records but 
-- no salary records.
select dem.first_name,sal.salary
from employee_demographics as dem
left join employee_salary sal
on dem.employee_id=sal.employee_id
where sal.employee_id is null;
-- Q27. Show all departments and the number of employees 
-- in each department, including departments with zero employees.
select dep.department_name,count(sal.employee_id)
from employee_salary as sal
right join parks_departments as dep
on sal.dept_id=dep.department_id
group by dep.department_name;
-- Q28. Find employees whose occupation contains the word "Manager".
select *
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id
where sal.occupation like '%Manager%';
-- Q29. Display the top 3 highest-paid employees along 
-- with their department names.
select sal.first_name,dep.department_name,sal.salary
from employee_salary as sal
join parks_departments as dep
on sal.dept_id=dep.department_id
order by sal.salary desc
limit 3;
