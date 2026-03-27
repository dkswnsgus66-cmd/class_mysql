-- DCL (Data Control Language)      - 권한을 관리한다

-- 사용자 생성 (사람, 시스템에게 줄수 있다)
create user 'user1'@'localhost' identified by 'password123';

create user 'user2'@'192.168.7.211' identified by 'password';

-- 조회 권한 부여
grant SELECT on school.student to 'user1'@'localhost'; -- school의 student만 조회할수 있는 권한 부여

grant SELECT on school.student to 'user2'@'192.168.7.211';
grant insert on school.student to 'user2'@'192.168.7.211';


-- 권한 회수
revoke select on school.student from 'user1'@'localhost'; 

select * from student;
-- 도전 문제1
-- 외부사용자가 사용할 계정을 생성하고 조회 권한만 주고 접속 확인(계정을 받은사람)
