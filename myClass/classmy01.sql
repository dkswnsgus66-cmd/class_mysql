-- 도서 대출 시스템 직접 테이블 설계
-- 최소 3개의 테이블
-- 회원, 도서테이블, 대출 내역

create database library;
use library;
create table book( -- 도서 정보
id int primary key auto_increment, -- 도서목록 번호
book_id int not null, -- 책 고유번호
book_title varchar(100) not null, -- 책제목
book_price decimal(10,2) not null
);

create table member ( -- 도서 회원
id int primary key auto_increment, -- 회원 목록 번호
member_id int not null, -- 회원 고유번호
member_name varchar(50) not null,
member_phone varchar(50),
member_address varchar(100)
);

create table loanlist( -- 대출 목록
id int primary key auto_increment, -- 리스트 번호
loanlist_id int not null, -- 리스트 고유번호
book_id int not null, -- Fk 어떤 도서를 빌려갔는지 확인
member_id int not null, -- FK -- 어떤 회원이 빌렸는지 확인
foreign key (book_id) references book(id),
foreign key (member_id) references member(id)
);


