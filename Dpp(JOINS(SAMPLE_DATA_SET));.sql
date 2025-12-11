create database retail;
use retail;
create table customer(customer_id int primary key,customer_name varchar(50),city varchar(50));
insert into customer(customer_id,customer_name,city)values
(1,"Arjun Mehta","Mumbai"),
(2,"Priya Sharma","Delhi"),
(3,"Soham Mishra","Banlore"),
(4,"Sneha Kapoor","Pune"),
(5,"Karan Singh","Jaipur");

create table orders(order_id  int primary key,customer_id int, order_date date, amount int);
insert into orders(order_id,customer_id,order_date,amount) values
(101,1,"2024-09-01",4500),
(102,2,"2024-09-05",5200),
(103,1,"2024-09-07",2100),
(104,3,"2024-09-10",8400),
(105,7,"2024-09-12",7600);

create table payments(payment_id varchar(50) primary key,customer_id int,payment_date Date,amount int);
insert into payments (payment_id,customer_id,payment_date,amount) values
('P001',1,"2024-09-02",4500),
('P002',2,"2024-09-06",5200),
('P003',3,"2024-09-11",8400),
('P004',4,"2024-09-15",3000);

create table Employees(Employee_id int ,Employee_name varchar(50),Manager_id int);
insert into Employees(Employee_id,Employee_name,Manager_id) Values
(1,"Amit Khanna",NULL),
(2,"Neha Joshi",1),
(3,"Vivek Rao",1),
(4,"Rahul Das",2),
(5,"Isha Kulkarni",2);





