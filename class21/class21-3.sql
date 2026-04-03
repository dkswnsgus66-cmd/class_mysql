-- 4단계 행 곱셈 문제
-- 서로 아무런 관련이 없는 두 테이블을 부모 테이블이 
-- 같다고 해서 억지로 조인을 하게되면 경우의 수(데이터 뻥튀기)
-- 현상이 발생한다

-- 도서별 대출수와 리뷰수를 한번에 조회하고 싶다

select * from borrow where book_id = 1;
select * from review where book_id = 1;
-- 대출과 리뷰테이블은 서로 아무 연결고리가 없습니다.
-- 단지 부모테이블인 book_id를 사용하고 있다

-- 두테이블을 동시에 JOIN 하게되면 어떻게 될까?
select 
br.id as  대출번호,
rv.id as  리뷰번호
from borrow br
left join review rv on br.book_id = rv.book_id
where rv.book_id = 1;

-- 대출이랑 리뷰 테이블은 서로 아무 연결고리가 없는데 
-- 누가 진짜 짝궁인지 모르니깐 그냥 1번 책에서 나온 기록끼리
-- 모든조합을 다 짝지어 주자
-- 3 * 3 = 9행 발생 -> 행 곱셈문제 발생


-- 데이터 뻥튀기 된 이후에 집계함수를 바로 사용하면 대 참사 발생
select b.title as 도서명, 
count(br.id) as 대출수_잘못됨,
count(rv.id) as 리뷰수_잘못됨
from book b
left join borrow br on b.id = br.book_id
left join review rv on b.id = rv.book_id
group by b.id , b.title;

-- 뻥튀기 데이터 해결
select b.title as 도서명, 
count(distinct br.id) as 대출수_정상,
count(distinct rv.id) as 리뷰수_정상
from book b
left join borrow br on b.id = br.book_id
left join review rv on b.id = rv.book_id
group by b.id , b.title;






