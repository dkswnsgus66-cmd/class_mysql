-- 특정 컬럼만 조회
select name,major from student;

-- WHERE 절 추가
select * from student where name = '김철수';

-- 별칭 (AS) 사용
select student_id as 학번, name as 이름 from student; -- as 는 테이블에 이름을 새길때 쓴다

-- mysql 에서도 역시 연산자를 사용할수 있다.

select * from student where not name = '김철수';

-- BETWEEN a AND b  --> a 이상 b 이하

select * from student where grade between 1 and 2; -- 1 학년 포함 2학년 포함된 자료 출력
select * from student where name in ('이영희','최지아','티모'); -- 포함되어있는 데이터 출력 포함 되자않는건 출력안함 오류는 안뜸

select * from student where name like '김%'; -- % 는 김 이 앞에있고 나머지 다 포함되어있다 

select * from student where major like '%학';

select * from student where major like '컴%'; -- 첫글자 컴이 들어가면 다나온다

select * from student where major like '%퓨%';


-- null  컬럼에 null 값을 찾을때는 = 는 사용하면 결과가 안나온다 주의!

select * from student where phone is null; -- null 을 찾을때는 is를 써야한다

select * from student where phone is not null;







