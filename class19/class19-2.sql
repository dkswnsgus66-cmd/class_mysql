

-- 좋아요가 2개 이상인 개시글만 조회 어떻게 쿼리를 작성해야 할까?

-- 예제 1
select post_id,count(*) as 좋아요수
from like_log
group by post_id
having count(*) >= 2;

-- 예제 2
-- where 와 having 은 역할이 달라서 한 쿼리에 함께 쓸수 있습니다.
-- 조회수 



-- 조회수 120개 이상인 게시글중 좋아요 2개 이상인 게시글만 조회해라
-- 게시글 타이틀 좋아요수
select * 
from post;
select * 
from like_log;



select p.title,count(l.id) as 좋아요수
from post p
join like_log l on p.id = l.post_id
where p.view_count >= 120
group by p.id, p.title
having count(l.id) >= 2 -- count(*) 현재 테이블의 row 숫자 count(l.id) l.id의 갯수 아무래도 좋아요 로그니까 로그 아이디 숫자만큼있는게 좋아요 숫자이다
order by 좋아요수 desc
;

-- where 절 조회수 120 이상인 게시글만 먼저 추림
-- 남은 게시글로 group by 실행
-- having 으로 좋아요 2개이상 그룹만 출력




