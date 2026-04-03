create database sns;

use sns;

create table user(
	id int primary key auto_increment,
    nickname varchar(50) not null unique,
    email varchar(50) not null unique,
    create_at datetime default current_timestamp
);

-- 게시글
create table post(
	id int primary key auto_increment,
    user_id int not null,
    title varchar(200) not null,
    content text,
    view_count int default 0, 
	created_at datetime default current_timestamp,
    foreign key (user_id) references user(id)
);

-- 댓글 테이블

create table comment (

id int primary key auto_increment,
content text not null,
user_id int not null,
post_id int not null, -- 누구 게시글의 댓글인지
created_at datetime default current_timestamp,
foreign key (user_id) references user(id),
foreign key (post_id) references post(id)

);

-- 좋아요 테이블
create table like_log(

	id int primary key auto_increment,
    user_id int not null,
    post_id int not null,
    created_at datetime default current_timestamp,
    -- 한 사용자가 같은 게시글에는 좋아요 한번만 할수있음
    unique(post_id,user_id), -- 1 번 게시글에 1번 아이디가 표시하면 유니크 제약 걸리게 한다
    foreign key (user_id) references user(id),
	foreign key (post_id) references post(id)
    
);







