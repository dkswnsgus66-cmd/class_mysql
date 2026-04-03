-- DCL (Data Control Language)      - 권한을 관리한다

-- 사용자 생성 (사람, 시스템에게 줄수 있다)
create user 'user1'@'localhost' identified by 'password123';

-- 외부에서 접근하는 사용자 이름과 ip주소 비밀번호를 입력해 접근할수 있고 접근할수 있을때의 권한부여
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


-- 풀이 
-- 1. 로컬 접속 계정과 별개로 외부 접속용 계정 모두 만들어 줘야 한다 필요없다면 로컬은 생성 안해도 됨
create user 'tenco'@'localhost' identified by 'asd1234'; -- 각각 두개 다르지만 계정명만 똑같게 한것
create user 'tenco'@'%' identified by 'asd1234'; -- 모든 ip 허용

-- 2. 권한 부여 select, insert .. 추가 가능 하다. 모든 권한 부여(ALL PRIVILEGES)
grant all privileges on school.* to 'tenco'@'localhost';  -- *.* RDBMS 안에 모든 db 모든 테이블
grant all privileges on school.* to 'tenco'@'%';

-- 권한 확인
show grants for 'tenco'@'localhost';
show grants for 'tenco'@'%';

-- 참고 추가된 권한이 바로 적용 안될수도 있음

-- 바로 적용
flush privileges; -- 자바에서는 버퍼비울때 쓰는문법 바로 올릴때


-- 3. 권한 회수

revoke all privileges on school.* from 'tenco'@'localhost';
revoke all privileges on school.* from 'tenco'@'%';


