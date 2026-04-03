CREATE DATABASE IF NOT EXISTS hotel;
use hotel;

-- 회원 목록
create table member(
	id int primary key auto_increment,
    name varchar(30) not null,
    Adult int not null,
    Child int,
    phone varchar(50) not null unique,
    email varchar(50) not null unique,
    date date not null
);


-- 여행지 리스트 
create table tripinfo(
	country varchar(50) not null,
	traffic varchar(30) not null,
	weather varchar(30) not null,
	visa boolean
);

-- 호텔 
create table hotel(
	hotel_id int primary key auto_increment,
	name varchar(50) not null,
	dinner boolean default false
);

select * from hotel;
select * from member;
select * from review;
select * from reserve_room;
select * from Reservationlist;


-- 예약 목록
create table Reservationlist(
	id int primary key auto_increment, -- 예약목록 번호
	hotel_id int not null, -- 호텔이름 FK
	member_id int not null, -- FK 회원 목록
	room_number int not null,
	foreign key (member_id) references member(id), -- 회원 아이디
	foreign key (hotel_id) references hotel(hotel_id) -- 호텔 이름 

);

-- 리뷰 목록
create table review(
    review_id int primary key auto_increment,
    user_id int,
    review_star int not null,
    review_body text,

    foreign key (user_id) references member(id)
);

create table reserve_room(
	id int primary key auto_increment,
    room_number int , 
    hotel_id int not null,
    is_reserve boolean default false,
    foreign key (hotel_id) references hotel(hotel_id) -- 어떤호텔인지 알아야 하니 호텔 아이디를 FK로 받는다
);
drop table reserve_room;

-- room_id

insert into hotel(name,dinner) values
('롯데호텔', true), 
('파라다이스 호텔', false); 


insert into member(name,adult,child,phone,email,date) values
('최원종',1,0,'010-1234-1234','chl6698@naver.com',now()),
('홍길동',2,1,'010-1111-1111','a@naver.com',now()),
('이순신',3,2,'010-2222-2222','b@naver.com',now()),
('유재석',2,0,'010-3333-3333','c@naver.com',now());

insert into reserve_room(room_number,hotel_id,is_reserve) values
(1,1,1);


-- A호텔 101
-- B호텔 101

insert into Reservationlist(hotel_id, member_id, room_number) values
(1,1,101) ,
(2,2,101);

insert into Reservationlist(hotel_id, member_id, room_number) values


insert into review (user_id, review_star, review_body) values
(1, 5, '좋아요'),
(2, 4, '낫배드');