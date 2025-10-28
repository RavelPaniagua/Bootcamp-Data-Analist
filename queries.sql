
-- create
CREATE TABLE EMPLOYEE (
  empId INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  dept TEXT NOT NULL,
  salary INTEGER not null
);

-- create
CREATE TABLE EMPLOYEE2 (
  empId INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  dept TEXT NOT NULL,
  salary INTEGER not null
);
-- insert
INSERT INTO EMPLOYEE VALUES (0001, 'Clark', 'Sales',5000);
INSERT INTO EMPLOYEE VALUES (0002, 'Dave', 'Accounting',15000);
INSERT INTO EMPLOYEE VALUES (0003, 'Ava', 'Sales',18000);
INSERT INTO EMPLOYEE VALUES (0004, 'Pedro', 'Sales',20000);

INSERT INTO EMPLOYEE2 VALUES (0001, 'Clark', 'Sales',5000);
INSERT INTO EMPLOYEE2 VALUES (0002, 'Dave', 'Accounting',15000);
INSERT INTO EMPLOYEE2 VALUES (0003, 'Ava', 'Sales',18000);
INSERT INTO EMPLOYEE2 VALUES (0004, 'Pedro', 'Sales',20000);
-- fetch 
SELECT * FROM EMPLOYEE WHERE dept = 'Sales';

select name,dept,
case 
  when salary <= 20000 then 'Minor Salary'
  when salary >= 20000 then 'Mayor Salary'
end as salary
from EMPLOYEE;

-- aplicar un aumento de un 5% a los empleados con salario menor a 10000
-- aplicar un aumento de un 7% a los empleados con salario mayor a 10000
-- aplicar un aumento de un 10% a los empleados que son del dept Accounting
select name,dept,salary,
case
  when salary < 10000 then salary + (salary * 0.05)
  when salary >= 10000 then salary + (salary * 0.07)
  when salary >= 10000 and dept='Accounting' then salary + (salary * 0.10)
end as aumento_salarial
from EMPLOYEE;

-- case when then end
-- CWTE

select name, dept, avg(`sum(salary)`)
from
(select name, dept, sum(salary) 
from EMPLOYEE 
group by name,dept) as new_table
group by name, dept;

-- windows functions
select name, dept, sum(salary) over(partition by name) as total_salario_por_nombre
from EMPLOYEE;

/*
-- CTEs 
with CTE_example as (
select name, dept, avg(`sum(salary)`)
from
(select name, dept, sum(salary) 
from EMPLOYEE 
group by name,dept) as new_table
group by name, dept
);

select * from CTE_example;

*/
-- Temporary TABLE
CREATE TEMPORARY TABLE TEMP_TABLE(
first_name varchar(50),
last_name varchar(50),
favorite_movie varchar(100)
); 


insert into temp_table values('Alex','Cabrera','Doc');

select * from temp_table;

create TEMPORARY table salary_over_10k
select * from EMPLOYEE where salary >= 10000;

select * from salary_over_10k;
/*
-- -- procedures
-- create PROCEDURE large_salaries()
-- select * FROM EMPLOYEE where salary > 10000;

-- CALL large_salaries;

-- DELIMITER $$
-- CREATE PROCEDURE NEW_PROCEDURE
-- BEGIN

-- END $$
-- DELIMITER ;
*/

SELECT * FROM EMPLOYEE; 

DELIMITER $$
CREATE TRIGGER EMPLOYE_INSERT
AFTER INSERT ON EMPLOYEE FOR EACH ROW
BEGIN
  INSERT INTO EMPLOYEE2 (empId,name,dept,salary) VALUES (NEW.empId,NEW.name,NEW.dept,NEW.salary);
END $$
DELIMITER ;



INSERT INTO EMPLOYEE (empId,name,dept,salary) VALUES(5,'FULANO','SALES',7000);

SELECT * FROM EMPLOYEE;
SELECT * FROM EMPLOYEE2;


--Events
DELIMITER $$
CREATE EVENT delete_employees
ON SCHEDULE EVERY 30 SECOND
DO
BEGIN
  DELETE FROM EMPLOYEE WHERE SALARY <= 5000
END $$
DELIMITER ;

SHOW VARIABLES LIKE '%event%';


