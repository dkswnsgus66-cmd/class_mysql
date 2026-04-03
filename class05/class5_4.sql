-- 쇼핑몰 

drop database if exists shop; -- 만약 shop 이 존재 한다면 삭제
create database shop;
use shop;

-- 회원 테이블 일반, VIP 
create table member(

member_id bigint primary key auto_increment, -- 자동으로 1 씩 증가하는 것 
email varchar(100) not null,
name varchar(50) not null,
phone varchar(50),
grade varchar(10) default '일반', -- grade 구문에 데이터를 넣지않으면 '일반'으로 저장됨
created_at datetime default current_timestamp  -- 데이터에 (insert into)넣지않으면 현재시간 데이터를 넣는다
);
select * from member;

-- 상품 카테고리 테이블

create table category(

	id int primary key auto_increment,
	name varchar(50) not null
);
select * from category;

-- 상품테이블
create table product(

	id int primary key auto_increment,
    category_id int not null, -- 카테고리 아이디를 참조 이걸로 정렬하기 쉽게 하기 위해서
    name varchar(100) not null,
    price decimal(10,2) not null,
    stock int default 0, -- 수량 데이터가 없으면 0개
    description text, -- 상품설명
	created_at datetime default current_timestamp,
    foreign key (category_id) references category(id) -- 상품이랑 카테고리랑 연결
);
select * from product;


-- 주문 테이블
create table orders( -- 예약어를 꼭 쓰고 싶을떄 `` 으로 감싸줘야 한다
	id int primary key auto_increment, -- 주문 번호
	member_id bigint not null, -- 어떤 회원인가?
    total_price decimal(10,2) not null, -- 상품 수량과 가격
    status varchar(20) default '결제대기', -- 결제체크
    created_at datetime default current_timestamp, -- 주문 시기
    foreign key (member_id) references member(member_id) -- 어떤 회원이 해당 주문을 했는가
);


-- 주문 상세 테이블
create table order_item(
	id int primary key auto_increment,
    order_id int not null,
    product_id int not null,
    quantity int not null,
    price decimal(10,2) not null,
    foreign key (order_id) references orders(id),
    foreign key (product_id) references product(id)
);


show tables;

