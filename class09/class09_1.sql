use school;

 -- 학번 1001 번 학생의 학년을 3 학년으로 수정
select * from student where student_id = 1004;
update student set grade = 3 where student_id = 1001;

-- 여러 컬럼 동시수정
-- 1004 번의 사람을 grade = 3 , phone = 010-7777-7777
select * from student where student_id = 1004;

update student set grade = 3 ,phone = '010-7777-7777' where student_id = 1004;

-- 수강 테이블 
select * from enrollment;
select * from subject;
-- 수상 취소는 삭제 처리 함 ,  enrollment 테이블에서 삭제
delete from enrollment where enrollment_id = 8;
select * from enrollment where enrollment_id = 8 ;
delete from enrollment where student_id = 1004;

select * from student where major = '경영학';
update student set grade = grade + 1 where major = '경영학';





