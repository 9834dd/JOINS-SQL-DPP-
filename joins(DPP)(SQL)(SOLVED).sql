use retail;
#Question 1.
#Retrieve all customers who have placed at least one order.

Select customer.customer_id,customer.customer_name from customer inner join orders on customer.customer_id=orders.customer_id; 

#Question 2.
#Retrieve all customers and their orders, including customers who have not placed any orders.
select customer.customer_id,customer.customer_name,orders.order_id from customer left join orders on customer.customer_id=orders.customer_id;

#Question 3.
#Retrieve all orders and their corresponding customers, including orders placed by unknown customers.
select  orders.customer_id,customer.customer_name,orders.order_id from orders left join customer on orders.customer_id=customer.customer_id;

#Question 4.
#Display all customers and orders, whether matched or not.
select customer.customer_id,customer.customer_name,orders.order_id from customer left join orders on customer.customer_id=orders.customer_id union select customer.customer_id,customer.customer_name,orders.order_id from customer right join orders on customer.customer_id=orders.customer_id;

#Question 5.
#Find customers who have not placed any orders.
SELECT c.customer_id, c.customer_name
FROM customer c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

#Question 6.
#Retrieve customers who made payments but did not place any orders.
select payments.customer_id,payments.payment_id,payments.amount from payments left join orders on payments.customer_id=orders.customer_id where orders.order_id is Null;

#Question 7.
#Generate a list of all possible combinations between Customers and Orders.
select customer.customer_id,customer.customer_name ,orders.order_id from customer cross join orders;

#Question 8.
#Show all customers along with order and payment amounts in one table.
select customer.customer_id,customer.customer_name,orders.order_id,payments.payment_id from customer left join orders on customer.customer_id=orders.customer_id left join payments on customer.customer_id=payments.customer_id;

#Question 9.
#Retrieve all customers who have both placed orders and made payments.
select  distinct customer.customer_id ,customer.customer_name  from customer inner join orders on customer.customer_id=orders.customer_id inner join payments on customer.customer_id=payments.customer_id; 


