
use shop;

SELECT * FROM member;
SELECT * FROM product;
SELECT * FROM orders;

-- 1. 회원 이름 + 주문 정보 (주문한 회원만 보고싶음) - 기준 테이블 orders
-- 기준 테이블 선정이 상관이 없을때 . 작은양의 데이터를 가지고 있는 테이블 기준으로 하는것이 관례

select -- 주문 정보만 확인
 m.name as 회원명, 
 o.id as 주문번호
 o.price as 주문금액,
 o.status as 주문상태
from orders o
inner join member m on o.member_id = m.id;

-- 2. 모든 회원 + 주문 정보(주문없는 회원도 포함) 회원 기준으로 조인하면됨 그러면 오더에 없는 멤도들도 전부표시 왜냐면 멤버 기준으로 조인하기에 주문 안한 회원도 포함

select * from member;
select * from orders;


select m.name 회원이름 , o.*
from member m
left join orders o on o.member_id = m.id;

-- 3. 주문상세: 주문번호 + 상품명 + 수량 + 가격 + 회원명 --> 그냥 몇개를 기준으로 잡고 목록을 보고 싶다 inner join

select * from order_item;
select * from product;

select  
	m.name as 회원명,
	oi.id as 주문번호,
    o.total_price as 주문금액,
    o.status as 주문상태,
    oi.quantity as 수량,
    p.name as 상품명
from order_item oi -- inner join은 기준 테이블과 
inner join orders o on oi.order_id = o.id -- 주문 상세 내역을 보는데 주문번호와 주문 상세 번호가 일치하는지 조인 은 주문 내역
inner join product p on oi.product_id = p.id -- 주문 상세 내역을 보는데 주문 상세 번호의 상품 번호와 상품번호가 같은것 조인은 상품
inner join member m on o.member_id = m.id; -- 주문 번호의 회원과 회원 번호가 일치하는지 조인은 회원목록

-- 카테고리별 상품 전체 목록 출력 inner join 조건을 맞췄을때 일치하는것만 결합

-- 카테고리, 상품면,가격 , 재고


select * from product;
select * from category;
select 
c.name as 카테고리,
p.name as 상품명,
p.price as 상품가격,
p.stock as 재고
from product p
inner join category c on p.category_id = c.id
order by c.name, p.price asc limit 5; -- 카테고리 이름안에 가격의 오름차순 기준으로 정렬


-- on 없이 join만 하면 모든 행에 조합이 나옴
select * from student; -- row 6개
select * from enrollment; -- row 8개


select * -- 크로스 조인
from student 
join enrollment; -- row 48개 즉 학생 수강 테이블의 모든조합 6 * 8 갯수의 row 가 나온다











