-- 데이터 넣기

select * from student;
desc student;
insert into student(student_id,name,grade,phoneNumber,majorname) values

(100,'안준현',3,'010-9565-5482','정보통신'),
(101,'이준현',3,'010-2222-2222','이보통신'),
(102,'삼준현',3,'010-3333-3333','삼보통신'),
(103,'사준현',3,'010-4444-4444','사보통신');

select * from subject;
desc subject;
insert into subject(subject_name,professor,subject_id) values

('경제학','노공만',200),
('이제학','이공만',201),
('삼제학','삼공만',202),
('사제학','사공만',203);

select * from attendclass;
desc attendclass;
insert into attendclass(attendclass_id,student_id,subject_id,score) values

('300',100,200,52),
('301',101,201,62),
('302',102,202,72),
('303',103,203,92);


SELECT TABLE_SCHEMA, TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME = 'student';

-- 다수의 데이터를 받을수 있을때 foreigh key를 쓴다
-- mysql 은 클라이언트 프로그램 이다.

