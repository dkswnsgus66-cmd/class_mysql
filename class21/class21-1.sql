

-- 1단계 distinct  개념확인


select * from student;
select * from book;
select * from review;
select * from borrow;

-- 문제 : 학생들중 책을 한번이라도 빌린 학생의 학번과 이름을 출력하라
select s.name,s.id 
from student s
join borrow b on s.id = b.student_id;

-- 명단에 중복을 없애 주세요

select distinct s.id ,s.name
from student s
join borrow b on s.id = b.student_id;

-- 문제 2. 리뷰가 등록된 책 이름만 알고싶다 해당 책의 리뷰 갯수도 알고싶다면 group by 써라
select b.title
from book b
join review r on b.id = r.book_id;

select distinct b.title
from book b
join review r on b.id = r.book_id;










