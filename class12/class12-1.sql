
-- DDL 데이터 구조정의

-- product 테이블에 is_deleted 컬럼을 추가 (소프트 삭제용)
alter table product add column is_deleted boolean default false;

select * from product;
select * from orders;
alter table orders add index idx_created_at(created_at);
show index from orders;

-- DML 데이터 조작
select * from member;
select * from member where grade = 'VIP';

select * from orders where status = '배송중';
select * from product where stock < 50;
select * from product where category_id = 4;
select * from category;

-- update 연습 (반드시 실수를 하지말자)

-- 김영희 등급을 GOLD로 업그레이드

select * from member where name = '김영희';

update member set grade = 'GOLD' where name = '김영희';

-- 주문 상태변경 (결제대기 --> 결제완료)
select * from orders;
update orders set status = '결제완료' where id = 6;

-- 상품 재고 감소(구매시 처리 되어야 함)

select * from product;

update product set stock = stock -1 where id = 1;
update product set price = 1200000 where id = 1;
update product set price = price * 0.967 where id = 1;

-- delete (소프트 삭제) 연습 실무에서는 소프트 삭제를 주로한다
select * from product;

update product set is_deleted = true where id = 1;

select * from product where is_deleted = false;

-- -- 유니크키 위반
insert into member (email,name) values ('hong@test.com','홍길동2');
select * from member;

-- 유니크키 추가 , 안되는 이유 확인 , 처리
alter table member add constraint uk_email unique(email);

alter table member add unique(email);

delete from member where email = 'hong@test.com';
select * from orders;
select * from member;

delete from orders where member_id = 1;

-- Fk 위반
insert into orders (member_id,total_price) values(999,5000);

-- 이름에 not null 위반
insert into product(category_id,price,stock) values(1,500,10);

-- **[도전 1]** BETWEEN 연산자를 사용하여 가격이 10만원 이상 150만원 이하인 상품의 이름과 가격을 조회하세요.

select name, price from product where price between 100000 and 1500000;
select * from product;

-- ```sql
-- -- 여기에 작성하세요

-- ```

-- -- **[도전 2]** LIKE 연산자를 사용하여 상품 이름에 '삼성'이 포함된 상품을 모두 조회하세요.

select * from product where name like '삼성%';



-- [도전 3] IN 연산자를 사용하여 등급이 'VIP' 또는 'GOLD' 인 회원의 이름, 이메일, 등급을 조회하세요.

select * from member;
select * from member where grade in ('VIP','GOLD');

-- **[도전 4]** 가장 가격이 높은 상품 TOP 3 를 가격 내림차순으로 조회하세요. (ORDER BY + LIMIT 사용)

select * from product order by price desc limit 3 ;

-- **[도전 5]** 삭제되지 않은 상품(is_deleted = FALSE) 중 재고가 30개 이상이고 가격이 5만원 미만인 상품의 이름, 재고, 가격을 조회하세요.

alter table product add column is_deleted boolean default false;

select * from product where is_deleted = false and stock >= 30 and price >= 50000;


## UPDATE 도전

-- **[도전 6]** 전자제품 카테고리(category_id = 1) 중 재고가 30개 미만인 상품의 재고를 일괄 10개씩 늘려주세요. (UPDATE 전후 SELECT 확인 포함)

select * from product where category_id = 1 ;
update product set stock = stock + 10 where category_id = 1 and stock < 30;

-- **[도전 7]** '결제대기' 상태인 주문을 모두 '결제완료' 로 변경하세요. (id 지정 없이 상태값 조건만 사용)

select * from orders;
update orders set status = '결제완료' where status = '결제대기';


-- **[도전 8]** 이메일이 '[hong@test.com](mailto:hong@test.com)' 또는 '[lee@test.com](mailto:lee@test.com)' 인 회원 등급을 'GOLD' 로 변경하세요. (IN 사용)

select * from member where email = 'hong@test.com';
select * from member where email = 'lee@test.com';
update member set grade = 'GOLD' where email = 'hong@test.com';
update member set grade = 'GOLD' where email = 'lee@test.com';


## DELETE 도전 (소프트 삭제)

-- **[도전 9]** 재고가 0 이고 아직 삭제되지 않은 상품을 소프트 삭제 처리하세요.

-- > 아래 INSERT 를 먼저 실행해서 테스트 데이터를 만드세요.

-- -- 재고가 0인 테스트 상품 3개 추가
INSERT INTO product (category_id, name, price, stock, description, is_deleted) VALUES
(2, '단종 청바지',   89000.00, 0, '재고 소진으로 판매 종료 예정', FALSE),
(3, '품절 과자 세트', 15000.00, 0, '일시 품절 상태',              FALSE),
(1, '구형 이어폰',   35000.00, 0, '신모델 출시로 재고 소진',      FALSE);

select * from product where category_id = 1;

-- 소프트 삭제 업데이트
update product set is_deleted = true where stock = 0;

-- -- 추가 확인
 SELECT name, stock, is_deleted FROM product WHERE stock = 0;


-- **[도전 10]** 도서 카테고리(category_id = 4) 상품 중 가격이 4만원 이상인 것을 소프트 삭제 처리한 뒤, 삭제되지 않은 도서 목록을 확인하세요.

select * from product where category_id = 4 and is_deleted = false;

update product set is_deleted = true where price >= 40000 and category_id = 4;



