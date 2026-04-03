-- 홈쇼핑 데이터 베이스를 만들고 고객 테이블 상품 테이블 주문 테이블을 만들어 주세요 key 배치 고려해서 지정해보기

create database homeshopping;
use homeshopping;
create table customer(

customer_id int primary key auto_increment,
customer_name varchar(50) not null, -- 문자 길이가 50자 안으로 적을수 있는 메모리 선언 이 메모리는 char랑 다르게 데이터 배열 길이에 따라 맞춰진다 ArrayList와 같은 개념
customer_email varchar(50) not null, -- 추가로 char(10) 에 3글자를 넣었다 치면 [data],[data],[data],[],[],[],[],[],[],[] 같이 빈 배열리 발생하고 빈공간도 같이 출력된다 그냥 List
customer_phone varchar(40) not null,
customer_at datetime default current_timestamp -- datetime 날짜 형식만 넣을수 있는 메모리선언
);

create table productList( -- 오직 물건 정보만

product_id int primary key auto_increment, -- 물건 고유 번호
product_name varchar(50) not null, -- 상품이름
product_price int not null, -- 물건가격
product_quantity int not null default 0, -- 상품 수량 없으면 0개 남은 재고수량
product_explanation text not null -- 상품설명

);

create table orders( -- 고객이 주문하면 주문번호생성 그리고 누가 주문 했는지만 파악

orders_id int primary key auto_increment, -- 주문 번호
orders_customer_id int not null, -- 어떤 고객이 주문 했는지 알아야 하니 고객 고유 번호와 연결
foreign key (orders_customer_id) references customer(customer_id) -- 주문한 사람이 누구인지 알아보는 아이디

);

create table orderdetail( -- 고객이 주문을 했고 해당 주문의 상품의 수량과 상품 총 가격만 출력

ordersdetail_orders_id int auto_increment, -- 상품 주문이 올때마다 해당 주문의 디테일을 볼때 사용할 아이디 order_id랑 연결
ordersdetail_productsprice int not null, -- 해당 주문의 총 가격 물건 고유번호의 가격 곱하기 총 수량 기록
ordersdetail_productquantity int not null, -- 해당 상품 주문 수량
ordersdetail_product_id int not null, -- 어떤 물건인지 파악
foreign key (ordersdetail_product_id) references productList(product_id), -- 주문 번호를 보고 이 주문번호에 어떤 상품이 주문 됬는지 파악 고유 상품번호와 연결
foreign key (ordersdetail_orders_id) references orders(orders_id)

);

drop table orders;
drop table orderdetail;



select * from customer;
select * from productList;
select * from orders;
select * from orderdetail;




