create table if not exists Department1 (
Employee_ID text,
name text,
Department_ID text,
Manager_ID text,
Salary REAL 
);

INSERT INTO DEPARTMENT1 (EMPLOYEE_ID, NAME, DEPARTMENT_ID, MANAGER_ID, SALARY) VALUES

('100', 'STEVEN KING', '90', '100', 24000),

('101', 'NEENA KOCHCAR', '90', '100', 17000),

('102', 'LEX DEHAAN', '90', '102', 9000),

('103', 'BRUCE LEE', '60', '103', 4800),

('104', 'DIANA WILLS', '60', '103', 25000),

('105', 'VALLI PATOR', '50', '100', 4200),

('1973', 'LUV HAMI', '60', '102', 5000),

('106', 'DAVID AUSTIN', '90', '100', 6000);

Select * from DEPARTMENT1;

select department_id as "Department code" ,
count(*) as "No of Employees"
from DEPARTMENT1
group by department_id;

select department_id  as "Department Code",
sum(salary) as "Total Salary"
from DEPARTMENT1
group by department_id;


select department_id as 
"Department Code",
sum(salary) as "Total Salary"
from DEPARTMENT1
where MANAGER_ID = '103'
group by department_id;

select department_id as "Department code",
count(*) as "No. of Employees"
from DEPARTMENT1
group by department_id
having count(*) > 2;