
-- 2단계 count 와 count(distinct)
select * from student;
select * from book;
select * from review;
select * from borrow;

-- 상황  :전체 대출정보를 출력하는데 출력의 결과물은 학생아이디 이름 , 책id 책이름

select s.id as 학생아이디 ,s.name as 학생이름,b.id as 책번호,b.title as 책제목
from student s
join borrow br on s.id = br.student_id
join book b on br.book_id = b.id
order by s.name asc
;

-- 문제 대출 목록에서 학생의 아이디와 학생이 빌려간 횟수를 조회해라

select s.id 학번 , count(br.student_id) 빌린횟수-- 빌린다 테이블의 같은 아이디 row 갯수는 빌린횟수와 동일 그래서 학생아이디를 group by 한다
from student s 
join borrow br on s.id = br.student_id 
group by br.student_id;

select br.book_id 책번호
from student s 
join borrow br on s.id = br.student_id ;
-- group by br.book_id;

select count(id) as 총대출횟수 from borrow;

-- 대출한 학생수만 확인하고 싶다면 (한 학생이 여러번 대출 가능하다)
select count(distinct student_id) as 학생수 from borrow;

-- distinct 는 문법적으로 select 절 바로 앞에 사용할수 있다.
-- 단 count 함수안에 distinct 를 사용할수 있다 (뭉처진 바구니 안에 중복된 데이터는 제거하고 카운트 한다)

-- 대출 테이블에서 총 대출횟수 정보와 그냥 대출 학생수를 각각 출력하시오
select count(*) as 총대출횟수, count(distinct student_id) as 대출학생수 
from borrow;







