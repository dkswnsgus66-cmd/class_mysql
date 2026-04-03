-- 실습 1
-- 게시글 별 좋아요 수를 출력하시오 단, 좋아요가 없는 게시글도 출력이 되어야 한다
-- 게시글 타이틀 좋아요수 출력


select * from like_log;
select * from post;

select p.id, p.title, p.content ,count(l.id) as 좋아요수
from post p -- 게시글 기준으로 잡는다 좋아요 없는 게시글도 출력예정
left join like_log l on p.id = l.post_id -- 로그테이블과 게시글 테이블 합침
group by p.id, p.title -- 게시글 아이디 끼리 묶는다
order by p.id
;

-- 실습 2
-- 사용자별 작성 게시글 수를 출력 , 게시글 하나도 작성안한 회원도 나와야한다
-- 출력결과 닉네임 , 작성글수 
select * from user;
select * from post;

select  u.nickname, count(p.id) as 게시글수 -- 합처진 게시글 아이디를 카운트 한다
from user u -- 회원명단
left join post p on u.id = p.user_id -- 유저와 게시글 을 아이디 기준으로 합친다
group by u.id -- 유저 아이디를 합친다 합치면서 동일한 아이디가 작성한 게시글도 그룹화 한다 
;


-- 실습 3
-- 사용자별 평균 게시글 조회수 (단 2개이상인 사람만)
-- 닉네임 , 게시글수 , 평균조회수
select u.nickname, count(p.id) 게시글수 , TRUNCATE(avg(p.view_count),0) -- 합처진 게시글 수와 조회수 출력
from user u 
join post p on u.id = p.user_id -- 유저가 쓴 게시글 만 조인
group by u.id -- where은 sql 함수를 사용할수 없다
having count(p.id) >= 2
;


-- 문제1. sns 데이터베이스에서 user_id 1번인 사람의 게시글 갯수출력 그리고 해당 게시글의 총 좋아요 수를 출력하세요
select u.id, u.nickname, count(p.id) 총게시글수,count(l.id) 총좋아요수
from user u
join post p on u.id = p.user_id
join like_log l on u.id = l.user_id
where u.id = 1
group by u.id -- 유저 기준으로 게시글과 좋아요 를 합친다
;

-- 문제 2. -- 조회수 200이상 게시글 중 좋아요 2개 이상인 게시글만 출력하세요
-- 닉네임 타이틀 좋아요수가 나와야합니다

select
    u.nickname as 닉네임, 
    p.title as 타이틀,
    count(l.id) as 좋아요수
from post p
join user u on u.id = p.user_id
left join like_log l on p.id = l.post_id
where p.view_count >= 200
group by p.id
having count(l.id) >= 2
order by 좋아요수  desc;


select * from comment;
select * from post;
select * from like_log;
select * from user;
show tables;

-- 문제 3. employees 테이블에서 현재 부서별 최고 연봉 금액을 출력하세요(부서이름, 최고연봉 포함)

select * from employees;
select * from departments;
select * from salaries;
select * from dept_emp;



select d.dept_name,max(s.salary)
from employees e
join dept_emp de on e.emp_no = de.emp_no
join departments d on de.dept_no = d.dept_no and de.to_date = '9999-01-01'
join salaries s on e.emp_no = s.emp_no and s.to_date = '9999-01-01'
group by d.dept_no
;


-- 문제 4. sns DB에서 닉네임, 게시글 수, 총조회수를 출력하시오 (1. 게시글을 한번도 작성하지 않은 회원도 포함, 2. 조회수 기준 내림차순 정렬)

use sns;
select * from post;

select u.nickname, count(p.id) 게시글수, p.view_count 총조회수
from user u
left join post p on u.id = p.user_id
group by u.id;





-- 문제5.
-- school 데이터 베이스에서 수강 과목이 2개 이상인 학생들의 평균을 계산하시오 
-- [출력] 학번, 이름, 과목수, 평균


