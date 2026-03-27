-- 연습용 db 생성

create database myDB;

use myDb;

drop table student;
drop table subject;
drop table attendclass;

-- 학생,과목,수강 테이블을 만들고 직접 샘플값을 넣어 보세요.
create table student(
student_id int primary key, -- 직접 고유 키값 선언
name varchar(20) not null,
grade int not null,
phoneNumber varchar(40) not null,
majorname varchar(40) not null
);

create table subject(

subject_name varchar(40) not null,
professor varchar(50) not null,
subject_id int primary key

);

create table attendclass(

attendclass_id int primary key, -- 직접 고유 키값 선언 
student_id int not null, -- 나중에 학생 테이블과 연결 할것이고 해당키를 받는 역할 이기에 int 만 선언
subject_id int not null,
score int not null,
foreign key(student_id) references student(student_id),
foreign key(subject_id) references subject(subject_id)
);


