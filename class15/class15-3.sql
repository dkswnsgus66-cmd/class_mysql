-- **Q1.** enrollment 테이블을 기준으로 student 와 subject 를 INNER JOIN 하여 아래 컴럼을 출력하는 SQL을 작성하세요.

-- 출력 컬럼: 학생이름([s.name](http://s.name)), 과목명(su.subject_name), 점수(e.score)


select * from enrollment;
select * from student;
select * from subject;

SELECT
    s.name          AS 학생이름,
    su.subject_name AS 과목명,
    e.score         AS 점수
FROM enrollment e
inner JOIN student s  ON e.student_id = s.student_id
inner JOIN subject su ON e.subject_id = su.subject_id ;

-- **Q2.** 모든 학생을 조회하되 수강 기록이 없는 학생도 포함해서 출력하는 SQL을 작성하세요.

-- (힌트: student 를 기준으로 LEFT JOIN 사용) -- 수강기록이 없으면 null 로 작성된다


SELECT
    s.name          AS 학생이름,
    su.subject_name AS 과목명,
    e.score         AS 점수
FROM student s
left JOIN enrollment e  ON e.student_id = s.student_id -- 이것은 수강 테이블에 학생이 있는지 조건을 걸어놓음
left JOIN subject su    ON e.subject_id = su.subject_id; -- 수강테이블에 과목이 있는지 조건을 걸어놓음 어차피 이렇게 조건을 걸어도 수강이 없는 학생은 null로 표현 되기에 상관없다


-- **Q3.** shop DB 에서 아래 조건에 맞는 SQL을 작성하세요.

-- 조건: 주문한 회원만 조회. 회원명, 주문번호, 주문금액, 주문상태 출력


USE shop;
select * from member; -- 회원명 조회
select * from orders; -- 회원번호 주문상태
select * from order_item; -- 주문번호 주문금액 

SELECT
    m.name        AS 회원명,
    o.id          AS 주문번호,
    o.total_price AS 주문금액,
    o.status      AS 주문상태
FROM member m
inner JOIN orders o ON m.id = o.member_id ; -- 주문한 테이블에 해당 회원이 있는지 조건을 걸음

-- **Q4.** shop DB 에서 주문이 없는 회원도 포함하여 모든 회원의 이름과 주문 정보를 조회하는 SQL을 작성하세요.


SELECT
    m.name        AS 회원명,
    o.id          AS 주문번호,
    o.total_price AS 주문금액,
    o.status      AS 주문상태
FROM member m
left JOIN orders o ON o.member_id = m.id; -- 주문 테이블에 해당 회원이 있는가?

-- **Q5.** shop DB 에서 주문번호, 회원명, 상품명, 수량, 상품가격을 조회하는 SQL을 작성하세요.
-- 
-- (힌트: order_item, orders, product, member 4개 테이블 모두 INNER JOIN)

select * from member; -- 회원명 조회
select * from orders; -- 회원번호 주문상태 총 주문금액
select * from order_item; -- 주문번호 상품 금액 수량 
select * from product;
SELECT
    o.id        AS 주문번호,
    m.name      AS 회원명,
    p.name      AS 상품명,
    oi.quantity AS 수량,
    oi.price    AS 상품가격
FROM order_item oi
INNER JOIN orders o ON o.id = oi.order_id -- 주문 테이블과 주문 상세 테이블의 주문 아이디가 동일한가?
INNER JOIN member m  ON o.member_id = m.id -- 주문 테이블의 회원과 회원 아이디가 일치한가?
INNER JOIN product p ON oi.product_id = p.id ; -- 주문 상세 테이블의 아이디와 상품 아이디가 일치한가? ==> 해당 상품 아이디가 있는 테이블로 조건을 매칭시켜 조인을 한다



-- 문제1 . 가게의 주문번호 회원정보 주문한 상품수량 주문목록의 총가격 을 출력

-- select * from orders;
-- select * from member;
-- select * from order_item;



-- select
-- orders_id as 주문번호,
-- member.name as 회원명,
-- order_item.quantity as 주문수량,
-- orders.total_price as 총 가격
-- from  -- order_item 이 member_id와 order_id를 모두 가지고 있어 order_item으로 기준을 잡는게 좋다
-- inner join member on








