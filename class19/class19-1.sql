
use sns;

-- group by 없이 전체 좋아요 갯수출력
select count(*) as 전체좋아요수
 from like_log;

select * from like_log;

-- 게시글 별 좋아요 수
select post_id , count(*) as 좋아요수, user_id
from like_log
group by post_id; -- 같은 포스트 끼리의 좋아요수 출력 원리는 테이블의 post_id 같은번호끼리 묶는데 이때 카운트가 작동하면서 좋아요 로그 수만큼 출력된다



select * from like_log;
-- 그룹바이와 집꼐함수 모두 사용해보기
select post_id, count(*) 좋아요수,min(created_at) as 첫번째좋아요, max(created_at) 마지막좋아요
from like_log
group by post_id
order by 좋아요수 desc;
;


select * from post;
-- 그룹바이 사용시 안되는 쿼리 
select user_id ,title, count(*) -- title 을 그룹 바이에 넣지않고 출력하면 오류뜸 title에 보면 user_id가1 인 title이 2개가 있는데 이를 그룹화 하지 않아서 둘중 어느것을 쓸지 몰라서이기 때문
from post
group by user_id;

select * from post;
-- 그룹바이 사용시 안되는 쿼리 
select id , count(*)
from post
where count(*) >= 3
group by id;
-- 오류발생 where 절에는 집계함수를 사용할수 없습니다.
-- 이유: where 절은 그룹이 만들어 지기전에 실행이 된다.
 -- 즉 이작 count결과가 만들어 지기 전의 시점이라 사용이 불가능 하다
 -- 그럼 group by는 where 못 사용하게 되나요? 맞아요
 -- 대신 having 절을 사용해야 합니다.





