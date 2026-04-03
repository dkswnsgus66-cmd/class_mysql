CREATE DATABASE IF NOT EXISTS trip;

use trip;

create table tripinfo(
country varchar(50) not null,
traffic varchar(30) not null,
weather varchar(30) not null,
visa boolean
);

create table tripReverationlist(
id int primary key auto_increment,
member_id
);