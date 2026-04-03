use school;

-- 즉 테이블 끝에 선언 primary key 선언 가능 , 하지만 보통 복합키를 등록할때 많이 사용한다.

create table tb_student2(
student_id int auto_increment,
name varchar(50) not null,
primary key(student_id)
);
select * from tb_student2;

-- 수강테이블에 복합키 적용
create table tb_enrollment2(
    student_id int,
    subject_id int,
    reg_date DATE,
	primary key (student_id,subject_id) -- 복합키
);

desc tb_enrollment2;



use shop;

-- 정상 데이터 입력
insert into member(email,name) values('hong@test.com','홍길동');
insert into member(email,name) values('kim@test.com','김영희');

-- UNIQUE위반 이미 있는 이메일 입력시 발생
insert into member(email,name) values('hong@test.com','이순신'); 
-- 오류발생 Duplicate entry '.....' for key 'email' 이메일이 겹친다

-- 상품 테이블에 insert 를 할려면 현재 구조상 카테고리 테이블에 값이 있어야 한다

insert into category(name) values('전자제품'),('의류'),('식품');
select * from category;
 
desc category;

insert into product(category_id,name,price,stock)values
(1,'삼성 갤럭시 S26',1200000.00,50),
(1,'애플 아이폰 16',1500000.00,50),
(2,'나이키 티셔츠',59000.00,50),
(1,'삼성 노트북',2200000.00,50);
select * from product;

insert into product(category_id,name,price,stock)values
(999,'비트코인',90000000.00,1);







