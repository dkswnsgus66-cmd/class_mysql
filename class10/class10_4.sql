CREATE DATABASE IF NOT EXISTS practice_db;
USE practice_db;

-- 저자 테이블 (PK + UNIQUE)
CREATE TABLE author (
    author_id  INT          PRIMARY KEY AUTO_INCREMENT,
    name       VARCHAR(50)  NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE,
    phone      VARCHAR(20)  UNIQUE
);

-- 도서 테이블 (PK + FK)
CREATE TABLE book (
    book_id    INT           PRIMARY KEY AUTO_INCREMENT,
    title      VARCHAR(100)  NOT NULL,
    author_id  INT           NOT NULL,
    price      DECIMAL(10,2) NOT NULL,
    isbn       VARCHAR(20)   UNIQUE,
    FOREIGN KEY (author_id) REFERENCES author(author_id)
);

-- 저자 데이터 입력
INSERT INTO author (name, email, phone) VALUES
('김자바',   'java@test.com',   '010-1111-1111'),
('이디비',   'db@test.com',     '010-2222-2222'),
('박스프링', 'spring@test.com', '010-3333-3333');

-- 도서 데이터 입력
INSERT INTO book (title, author_id, price, isbn) VALUES
('자바 완전정복',      1, 32000, 'ISBN-001'),
('MySQL 입문',          2, 28000, 'ISBN-002'),
('스프링 부트 실전',    3, 35000, 'ISBN-003'),
('자바 심화학습',        1, 29000, 'ISBN-004');


desc book;
select * from book;
INSERT INTO author (name, email, phone)
VALUES ('정테스트', 'java@test.com', '010-9999-9999');
-- 오류원인 : unique 때문에 이메일 중복이 겹친다 

INSERT INTO book (title, author_id, price, isbn)
VALUES ('신규 도서', 2, 20000, 'ISBN-005');

-- 오류원인: author_id 포렌키 제약 조건에 걸린다 해당 키는 author_id 에 없는 키이기 때문에
-- 올바른 수정 : FK 를 author_id 에있는 키값으로 변경한다

-- 시도 1: 중복 ISBN 입력
INSERT INTO book (title, author_id, price, isbn)
VALUES ('또 다른 책', 1, 15000, 'ISBN-001');
-- 시도1 결과: unique 설정이기에 중복적인 데이터를 넣을수 없다
-- 시도 2: isbn 에 NULL 입력
INSERT INTO book (title, author_id, price, isbn)
VALUES ('염리는 책', 2, 18000, NULL);
-- 시도2 결과: unique 는 중복 되는 데이터는 넣을수 없지만 null 은 넣을수 있다(my sql기준)


DELETE FROM author WHERE author_id = 1;
-- 오류원인 : author의 author_id가 이미 다른 테이블에서 FK로 존재하고 있기때문에 해당테이블의 데이터를 삭제해야 author의 author_id
-- 를 삭제 할수 있다.
-- 해결방법1 : author_id를 FK로 받는 테이블의 데이터를 전부삭제하고 author_id를 삭제한다
-- 해결방법2 : cascade 연쇄삭제를 이용해서 삭제할때 해당 데이터와 연관된 다른 테이블에서의 데이터도 삭제한다

create table review(
	review_id int primary key auto_increment,
    book_id int not null, -- Fk book_id
    author_id int not null, -- FK author_id
    rating int not null,
    content text not null,
    created_at datetime default current_timestamp,
    foreign key (book_id) references book(book_id),
    foreign key (author_id) references author(author_id)
);
desc review;
drop table review;









