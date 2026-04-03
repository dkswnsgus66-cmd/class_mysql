
desc loanlist;
insert into book(book_id,book_title,book_price) values
(1,'홍길동전',2000),(2,'책번호2',4000),(3,'책3번',1500),(9,'만화책',2500)
;

insert into member(member_id, member_name, member_phone, member_address) values
(1,'일수','010-1111-1111','부산 해운대구'),(2,'이수','010-2222-2222','부산진구'),(3,'삼수','010-3333-3333','기장'),(4,'사수','010-4444-4444','이비탈')
,(5,'오수',null,'수오산');

select * from book;
select * from member;
select * from loanlist;
insert into loanlist (loanlist_id,book_id,member_id) values
(1,2,4),(2,3,3),(3,1,2),(4,4,4)

;