create database demo2;
use demo2;

-- 테이블 생성시 인덱스를 추가하는 방법

create table product(

	id int primary key auto_increment, -- 인덱스 선언 안해도 PK UNQUE는 인덱스 자동생성
    category_id int not null,
    name varchar(100) not null,
    price decimal(10,2) not null,
    stock int default 0,
    index idx_category (category_id), -- 테이블 생성할때 인덱스 추가법
    index idx_name (name)

);
select * from product;
desc product;

-- 테이블 생성 이후에 추가하는 방법 인덱스나 선언한 데이터 타입 등등 바꾸는법

alter table product add index idx_price (price);

-- 또는 create를 사용해도 됨

create index idx_price on product (price);

-- 인덱스 삭제 하는 방법

drop index idx_price on product;

-- 인덱스를 확인하는 방법 

show index from product;







