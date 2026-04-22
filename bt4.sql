create database bt4;
use bt4;

create table Users(
phone int
);

alter table users
modify phone varchar(15);

alter table users add Phone_new varchar(15);
SET SQL_SAFE_UPDATES = 0;
update users set Phone_new=phone;
alter table users drop column phone;
alter table users change Phone_new phone varchar(15);