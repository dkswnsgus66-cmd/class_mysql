use sns;

-- 전체 게시글 수
 select count(*) as 게시글수 from post;

 select count(id) as 게시글수 from post;

select count(*) as 총좋아요수 from like_log;

select avg(view_count) as 평균조회수 from post;
select round(avg(view_count), 2) as 평균조회수 from post;

-- 최대/최소
select MAX(view_count) from post; -- 최대 조회수
select MIN(view_count) from post; -- 최소 조회수

-- 한번에 쿼리에서 최대 조회수 수와 최소 조회수 수를 출력해 보자
select max(view_count) as 최대조회수, min(view_count) 최소조회수 
from post;


-- 문자열 함수
-- CONCAT, UPPER , LOWER
select concat(nickname,'(',email,')') as 회원정보 from user; -- concat() 문자 이어 붙이기
select upper(email) as 대문자이메일 from user;
select lower(email) as 소문자이메일 from user;

-- substring, locate
select '안녕반가워';

-- substring('원본 문자열','시작위치','가쟈올문자') : 원본문자열에서 정해진 범위만큼 잘라냅니다.
-- locate(찾을문자, 원본문자열) 즉 특정 문자가 시작되는 '위치' 를 숫자로 반환한다.
-- mysql 에서 글자 순번은 서수적 표현을 사용한다 즉, 첫번째글자, 두번째글자 맨먼저 오는 순서대로 온다
select locate('@','@abccom'); -- 인덱스가 아니기에 1 로 나온다

select substring('abc@com',1,4); -- 1부터 4 까지 출력
select substring('abc@com',1,2); -- 1부터 4 까지 출력

-- 응용 (chulsoo.kim@gmail.com)
select substring(email,1,locate('@',email)-1) as subemail from user;

select * from user;

-- LENGTH vs CHAR_LENGTH
-- LENGTH(문자열 길이 ) : 문자열에 바이트 수를 반환한다 : mysql 한글 한글자는 UTF-8 (3바이트)
-- char_length(문자열) : 문자열의 글자수를 반환 한다 (한글사용시 권장)
select "HI" ,length("HI") as 글자길이;
select "자바" ,length("자바") as 글자길이;

select "HI" ,char_length("HI") as 글자길이;
select "자바" ,char_length("자바") as 글자길이;

-- 조건 함수
-- 조회수에 따라서 인기등급 표시

select  title,view_count from post;
-- 50보다 크다면 인기글이라는 문자열 출력 만약 30보다 작다면 주목글 이라고 출력

select
title,
view_count,
case  -- if 문같은거
	when view_count >= 50 then '인기글' -- ()안에 조건 적는거
    when view_count >= 30 then '주목글'
    else '일반글'
end as 인기등급
from post order by view_count desc;

-- 날짜함수

-- 오늘날짜
select curdate() as 오늘;
select current_date as 오늘;

-- DATEDIFF
-- 가입 후 경과 일수
select * from user;

select nickname,
create_at,
datediff(current_date,'2025-04-02') as 가입일수 -- datediff() 날짜 차이 계산 (입력날짜 - 입력날짜);
from user;

-- 가입년도 / 월 추출 
select nickname,
year(create_at) as 가입연도,
month(create_at) as 가입월
from user;


-- MYSQL 에서 varchar는 변환 불가 , char는 형변환 가능
-- 형 변환 함수 cast() 자바의 형변환과 달리 int 도 문자로 바꿈
select 
title,
concat(cast(view_count as char(10)),'회') as 조회수
from post;







