SELECT * FROM student;
SELECT * FROM subject;
SELECT * FROM enrollment;

-- INNER JOIN : 매칭되는 데이터만 
-- 두 테이블에 모두에 매칭되는 행만 결합 합니다. 조건이 맞지 않으면 결과에서 제외됩니다.

-- 학생 이름 + 수강한 과목명을 + 점수

select 
	s.name as 학생이름, su.subject_name as 과목명, e.score
from enrollment as e
inner join student as s on e.student_id = s.student_id -- 수강테이블과 학생테이블에 있는 데이터끼리 조인
inner join subject as su on e.subject_id = su.subject_id; -- 수강 테이블과 서브젝트 조인 조인 기준은 from 테이블 기준이다

select * from student;
select * from subject;

insert into student(student_id,name,grade,major)values
 (10,'티모',3,'몰라');
 
 -- LEFT JOIN (왼쪽테이블 전체 포함)
 -- 왼쪽테이블의 모든 행을 포함 합니다.
 -- 오른쪽 테이블에 매칭데이터가 없으면 null 로 채웁니다.

-- 모든 학생을 조회, 수강 기록이 없는 학생도 포함, 과목명도 포함
select 
	s.name as 학생이름 ,
    su.subject_name as 과목명,
    e.score as 점수
from student s -- as 생략 가능
left join enrollment e on s.student_id = e.student_id
left join subject su on e.subject_id = su.subject_id;

-- RIGHT JOIN : 오른쪽 테이블 기준으로 모든 행을 포함합니다.
select
	s.name as 학생이름 ,
    su.subject_name as 과목명,
    e.score as 점수
from student s
right join enrollment e on s.student_id = e.student_id -- enrollment에는 티모가 없기에 안나온다 조인 기준이 오른쪽테이블 이기에
right join subject su on e.subject_id = su.subject_id; -- 맨 마지막에서는 subject가 제일 오른쪽 이기에 과학을 추가로 넣어도 테이블에 전부다 표시된다
-- student -> enrollment --> subject => 순서로 오른쪽으로 밀어가며 RIGHT JOIN 을 걸면 
-- 기준이 되는 subject 의 모든 행이 보존 됩니다.

insert into subject (subject_id, subject_name, credit, professor)
values (105,'과학',3,'정교수');

-- 위 RIGHT JOIN 쿼리와 동일한 결과를 LEFT JOIN으로 표현해 보자.

select 
	s.name as 학생이름 ,
    su.subject_name as 과목명,
    e.score as 점수
from subject su
left join enrollment e on su.subject_id = e.subject_id
left join student s on e.student_id = s.student_id;

-- subject 를 기준 (왼쪽)에 두고 LEFT JOIN 으로 연결하는 것이 더욱 직관적이다.
-- RIGHT JOIN은 기준 테이블이 오른쪽에 있어 가독성이 떨어지므로 실무에서는 LEFT JOIN 방향을 통일하는것을 권장한다.









