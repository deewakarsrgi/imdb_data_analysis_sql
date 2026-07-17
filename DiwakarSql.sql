create database practice;
use practice;
create table customers (
cust_id int auto_increment primary key,
first_name varchar(50),
last_name varchar (50),
email_id varchar (30) not null);
create table companies(
company_id int auto_increment primary key,
company_name varchar(30),
phone_no char(10));
 CREATE TABLE items (
 item_code  char(3) primary key,
 item varchar(30),
 unit_price decimal(10,2),
 company_id int,
 foreign key (company_id) references companies(company_id)
 );
 create table sales (
	purchase_no int auto_increment primary key,
    date_of_purchase date,
    cust_id int,
    item_code char(3),
	foreign key (cust_id) references customers(cust_id),
    foreign key (item_code) references items(item_code)
);
 alter table customers
 add column addres varchar(100) not null;
 show tables;
 select * from customers;
 alter table customers
 drop column addres;
 alter table customers
 modify column email_id char (20) unique;
 alter table customers
 rename column email_id to email;
 describe customers;
insert into customers values(001,'diwakar','kumar','dee@gmail.com');
insert into customers values
(002,'vikash','kumar','vikash@gmail.com'),
(003,'ramu','kumar','amit@gmail.com'),
(004,'ravi','kumar','ravi@gmail.com'),
(005,'sonu','kumar','sonu@gmail.com'),
(006,'rajan','kumar','rajan@gmail.com'),
(007,'sandeep','kumar','sandy@gmail.com');
insert into customers (first_name,last_name,email) values
('mani','singh','mani@gmail.com'),
('mukesh','paswan','muku@gmail.com');
update customers 
set email ='ramu@gmail.com'
where cust_id =3;
delete from customers 
where cust_id=8;
delete from customers 
where cust_id =6;
update customers
set last_name ='singh'
where cust_id=2;

select* from customers; 
set comment_update=off;


