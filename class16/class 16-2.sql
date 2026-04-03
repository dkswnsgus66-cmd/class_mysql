use shop;

-- 데이터 확인 
select * from orders;
select * from product;

-- 쇼핑 DB에서 주문 처리시 동시에 일어나야 하는 작업이 생길수 있다
-- 1. oreders 테이블에 주문 insert 
-- 2. order_item 테이블에 주문상세 insert
-- 3. product 테이블에 재고 차감 update

-- 트랜잭션 시작
START transaction ; -- 여러 sql 구문을 하나의 작업으로 날림 중간에 한개가 실패했다면 롤백해서 되돌린다 모두 성공하면 커밋을 날린다

-- 1. 주문 생성 
insert into orders (member_id, total_price,status)
values(1,1200000,'결재완료');

-- 2. 주문 상세 추가 

-- 방금 생성된 주문의 아이디 확인
select LAST_INSERT_ID(); -- 함수
insert into order_item(order_id,product_id,quantity,price)
values(8,1,1,1200000.00);

-- 3. 재고 감소
update product set stock = stock -1 where id = 1;
-- 트랜잭션 종료(COMMIT,ROLLBACK)

-- 모두 성공했다면 commit 
commit; -- 물리적인 데이터 저장소에 데이터 영구히 저장















