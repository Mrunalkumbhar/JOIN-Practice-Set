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
