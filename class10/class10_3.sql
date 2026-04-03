use shop;

-- member 회원가입 
-- orders 테이블 1번 회원이 주문한 목록에 데이터가 있다고 가정
-- 두 테이블에 FK 관게일때 member 테이블에 접근해서 1번 회원을 삭제 할수 있을까?
show tables;
select * from member;

select * from orders;

insert into orders(member_id,total_price)values (4,10000);

delete from member where id = 1; -- FK위반 why? orders 테이블에 멤버 id 인 1번 데이터가 존재 하기 때문에
-- member 테이블에 1번 회원을 삭제하면 orders 테이블에 member_id 1은 무의미한 데이터가 된다
delete from member where id = 2;

-- 결론 orders 테이블에 존재하는 member_id 의 값 1을 먼저 삭제하고 member 테이블에 pk 인 1번 회원을 삭제할수 있다.
-- orders 테이블에 데이터 삭제
delete from orders where member_id = 1;

-- 이런식으로 1개의 회원을 삭제 하기위해 연관된 FK 로 걸린 테이블의 데이터를 모두 삭제해야 해당 회원을 삭제할수 있게된다
-- 하지만 만약 해당 멤버가 40개의 table 과 연관된 FK를 가지고 있다면 40개를 전부 찾아내서 관련 데이터를 삭제 해야한다 그게 너무 불편해 cascade를 쓴다 연쇄 삭제 수정할때도 연쇄수정 등등 기능이 있다.

-- 1 단계 현재 orders 테이블에 걸린 정확한 Fk 이름을 확인 하고자 합니다 (명령문 or GUI 확인)

show create table orders;

-- 기존의 제약 조건을 삭제 합니다.
alter table orders drop foreign key orders_ibfk_1;

-- [단계 2] CASCADE 옵션을 추가하여 제약 조건을 추후 새로 정의할수 있습니다.
-- 기존에는 테이블 생성시 키 제약을 추가 했다면 테이블 생성후에도 키를 변경 수정할수 있습니다.
alter table orders
add constraint fk_orders_member -- 
foreign key (member_id) references member(id)
on delete cascade -- 부모 삭제시 자식도 삭제됩니다.
on update cascade; -- 부모 수정시 pk 수정시 FK도 같이 수정 

-- 테스트

select * from member;
select * from orders;

-- 연쇄 수정확인
update member set id = 99 where id = 4; -- cascade 덕분에 orders 를 수정안해도 아이디가 전부 변경됨

-- 연쇄삭제 확인
delete from member where id = 99; -- orders에도 삭제 된걸 확인할수 있다.






