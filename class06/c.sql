-- 테이블 복사 쿼리 만들어 보기

select * from employees;

-- 기존의 데이터 테스트를 할때 값을 마구 변경하면 상용 서비스에 문제가 생길수 있음
-- 테스트를 먼저 하기위해 테이블 복사를 하고 여기서 테스트를 진행을 한다.

-- 테이블 복사시 구조만 복사 
create table tb_employees
AS select * from employees where 1 = 0;

select * from tb_employees;
drop table tb_employees;

-- 테이블 복사시 구조 + 데이터 까지 전부 복사
create table tb_employees
AS select * from employees;

-- 1일 1쿼리 (하루에 1개씩 직접 문제를 분석해서 만들고 풀기) 

-- 1. employees DB 각 테이블 어떤 의미인지 파악
-- 2. 스스로 배운거에 있어 문제를 직접 만들어서 공유 (디스코드 코드 공유에 올려주세요)

-- 문제 . tb_employees 테이블에 있는 emp_no 10500번 데이터를 조회 해주세요.
SELECT * FROM tb_employees WHERE emp_no = 10500;

-- 문제 . tb_employees 테이블에 있는 emp_no 10500번 데이터 의 gender를 수정해 주세요
update tb_employees set gender = 'F' where emp_no = 10500;

desc tb_employees;

-- 문제 1. 성별이 남성(M) 인 직원의 직원 번호(emp_no) 와 first_name을 조회하시오.

select emp_no,first_name from tb_employees where gender = 'M';

-- 문제 3. employees 테이블에 있는 성별이 남자인 사람의 first_name, last_name을 조회 하시오 
select first_name,last_name from tb_employees where gender = 'M';

-- 문제 4: employees 안에 있는 데이터 베이스 중 여자만 조회하세요 
select * from tb_employees where gender = 'F';

-- 문제 5. (GRANT, ALTER
-- (SELECT, INSERT, UPDATE, DELETE, CREATE, , DROP,REVOKE)
-- 괄호안의 예약어들을 알맞게 넣으시고 DDL,DML,DCL의  정의를 설명하시오

-- DDL(Data Definition Language) : 
-- DML(Data Manipulation Language) :
-- DCL(Data Control Language) : 

-- 1986년에 입사한 직원(hire_data)의 이름(last_name)을 조회해보세요.

-- 문제 9. -employees 테이블에 emp_no : 1, first_name : kim, last_name : hong , birth_date : 2000-10-10, gender : M,  hire_date : 2022-03-04 를 추가해주세요
-- 추가후 employees에서 first_name 이 kim이라는 사람의 결과값을 추출
desc tb_employees;
insert into tb_employees (emp_no,first_name,last_name,birth_date,gender,hire_date) value
(1, 'kim', 'hong' ,'2000-10-10','M','2022-03-04' );
select * from tb_employees where first_name = 'kim';

-- 문제10. departments 테이블을 참고하여 부서가 development인 직원을 조회하세요
select * from departments where dept_name = 'development';
desc departments;

-- 문제 12. salaries 테이블에서 salary가 80000 이상, 80005 이하인 컬럼만 출력하시오 (총 출력이 205행 이여야함)

select * from salaries where (salary >= 80000 && salary <= 80005) ;

-- 문제 13. departments 테이블의 Primary Key의 데이터 타입은 무엇인가? char(4) 4자리 문자

desc departments;

SELECT last_name, hire_date from employees where hire_date like '1986%';

-- 문제 11 employees 데이터 안에서 last_name가 Warwick인 사람의 성별을 F로 바꾸시오

update employees set gender = 'F' where last_name = 'Warwick';
select * from employees where last_name = 'Warwick';






