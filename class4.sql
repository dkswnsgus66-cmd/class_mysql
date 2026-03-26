-- 데이터 베이스 --는 주석
-- 데이터 베이스 구축 하기
CREATE DATABASE school; 

-- 어떤 데이터 베이스를 사용 하겠다 
use school;

-- 테이블 

-- 1. 학생 테이블
CREATE TABLE student(
	student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL, --  String 인데 50자 이하로 제한 시킨것
    grade INT NOT NULL, -- not null은 반드시 데이터를 넣어야 한다 아무것도 선언안하면 null로 선언 이경우 데이터를 넣지 않아도 무방함
    major VARCHAR(50) NOT NULL,
    phone VARCHAR(20)
);

select * from student;

-- 2. 과목 테이블
CREATE TABLE subject(
	subject_id INT PRIMARY KEY,
	subject_name VARCHAR(50) NOT NULL,
    credit INT NOT NULL,
    professor VARCHAR(30) NOT NULL
);
-- 수강 테이블(student 테이블 subject 테이블 연결) -> FK 
CREATE TABLE enrollment(
	enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL, -- 일반적으로 FK를 선언시 not null로 설정함
    subject_id int not null,
    score		DECIMAL(5, 2), -- 123.45 숫자 5개 소숫점 2자리 까지 쓸수있는 자리
    enrolled_at date not null,
    foreign key(student_id) references student(student_id),
    FOREIGN KEY(subject_id) REFERENCES subjeCt(subject_id)
);

-- 테이블 목록 확인 
show tables;



