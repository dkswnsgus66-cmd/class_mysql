use employees;

show tables;

desc employees;
desc salaries;
desc titles;
desc departments;
desc dept_emp;
desc dept_manager;


select * from salaries;

select  e.emp_no , s.salary,e.first_name, e.last_name
from employees e
inner join salaries s on e.emp_no = s.emp_no where to_date = '9999-01-01'  order by s.salary desc;

-- JOIN 후 where 의 필터를 사용할수 있음 (사후 필터)


select * from titles;

select e.emp_no, e.first_name ,e.last_name, t.title, s.salary
from employees e
inner join salaries s on e.emp_no = s.emp_no and s.to_date = '9999-01-01'
inner join titles t on e.emp_no = t.emp_no  and t.to_date = '9999-01-01';  
-- 조인 문법에서 on 절 뒤에 and를 붙여 조인 조건과 필터링을 한꺼번에 걸수있음 (사전필터 ) 인라인 필터
-- 공식명칭 조인 조건



select e.emp_no, e.first_name ,e.last_name, t.title, s.salary
from employees e
inner join salaries s on e.emp_no = s.emp_no 
inner join titles t on e.emp_no = t.emp_no  where t.to_date = '9999-01-01' and s.to_date = '9999-01-01';

-- INNER JOIN 에서는 사전 필터 결과 값과 사후필터 결과값이 동일하다.

select * from departments;
select * from dept_manager;
select * from dept_emp;
select * from employees;


-- 한 사원이 여러 부서의 관리자가 될수있다 (드물게), 한부서에는 흐름에 따라서 여러명의 거처갈수있다
-- 문제3. 

-- LEFT JOIN 에서 사전 필터링을 사용
select e.emp_no, e.first_name, d.dept_name, dm.from_date
from employees e
left join dept_manager dm on e.emp_no = dm.emp_no and dm.to_date = '9999-01-01'

inner join departments d on dm.dept_no = d.dept_no ;


 -- 사후필터로 수정 (inner join 이랑 똑같아짐)
 
select e.emp_no, e.first_name, d.dept_name,dm.from_date
from employees e
left join dept_manager dm on e.emp_no = dm.emp_no 
inner join departments d on dm.dept_no = d.dept_no 
where dm.to_date = '9999-01-01';


-- 아우터 조인을 사용할 때 (LEFR JOIN ) 사후 필터로 적용을 하게되면
-- LEFT JOIN 에 의미가 없어지게 된다 즉 inner join 서용한거와 같아지게 된다
-- 실무에서 90퍼센트 실수를 하는 부분이 된다.

-- 즉 아우터 필터를 적용할때는 사후필터 (x) 사전 필터로 적용하는게 좋다








