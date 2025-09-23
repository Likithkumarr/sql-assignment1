--Creation of Salesman Table
create table Salesman
(
 SalesmanId int,
 SalesmanName varchar(20),
 Commission int,
 City varchar(20),
 Age int
 )
--Insertion of values to the Salesman Table
insert into Salesman(SalesmanId,SalesmanName,Commission,City,Age)
select 101,'Joe',50,'California',17 union all
select 102,'simon',75,'Texas',25 union all
select 103,'Jessie',105,'Florida',35 union all
select 104,'Danny',100,'Texas',22 union all
select 105,'Lia',65,'New Jersy',30

insert into Salesman(SalesmanId,SalesmanName,Commission,City,Age)
select 107,'Likith',80,'London',25 union all
select 110,'kumar',90,'Texas',29

insert into SalesMan values(106,'Bhanu',78,'Texas',27)
insert into SalesMan values(108,'Prakash',88,'California',37)

select * from Salesman

--Creation of Customer Table
Create table Customer
(
SalesmanId int,
CustomerId int,
CustomerName varchar(20),
PurchaseAmount int
)

--Insertion of values to the Customers Table
insert into Customer(SalesmanId,CustomerId,CustomerName,PurchaseAmount)
select 101,2345,'Andrew',550 union all
select 103,1575,'Luck',4500 union all
select 104,2345,'Andrew',4000 union all
select 107,3747,'Remona',2700 union all
select 110,4004,'Julia',4545

select * from Customer

--Creation of Orders Table
create table Orders
(
OredrId int,
CustomerId int,
SalesmanId int,
OrderDate date,
amount int
)

--Insertion of values to the Orders Table
insert into Orders(OredrId,CustomerId,SalesmanId,OrderDate,amount)
select 5001,2345,101,'2021-07-04',550 union all
select 5003,1234,105,'2022-02-15',1500

select * from Orders

/* Assignment Chapter-1 */
--1.Insert a new record in Orders Table
insert into Orders(OredrId,CustomerId,SalesmanId,OrderDate,amount)
select 5006,2735,106,'2021-09-14',790 union all
select 5007,1234,108,'2022-07-25',1200

select * from Orders

--2.Add Primary key constraint for SalesmanId column in Salesman table. 
    --Add default constraint for City column in Salesman table.
    --Add Foreign key constraint for SalesmanId column in Customer table.
    --Add not null constraint in Customer_name column for the Customertable.
alter table Salesman
alter column SalesmanId int not null

alter table Salesman
add constraint pk_Sm primary key (SalesmanId)

alter table Salesman
add constraint de_sm Default 'London' for city

alter table Customer
add constraint Fk_CS Foreign key(SalesmanId)
references Salesman(salesmanid)

alter table Orders
add constraint Fk_Os Foreign key(SalesmanId)
references Salesman(salesmanid)

alter table customer
alter column CustomerName varchar(20) not null

--3.Fetch the data where the Customer’s name is ending with ‘N’ 
    --also get the purchase amount value greaterthan 500.
select * from Customer
where customername like '%N' 
and PurchaseAmount>500

--4.Using SET operators, retrieve the first result with unique SalesmanId values from two tables, 
   --and the other result containing SalesmanId with duplicates from two tables.

select S.SalesmanId from Salesman as s
union
select C.salesmanId from Customer as C

select C.salesmanId from Customer as C
union all
select O.salesmanId from Orders as O

--5.Display the below columns which has the matching data.
    --Orderdate, Salesman Name, Customer Name, Commission,
    --and City which has the range of Purchase Amount between 500 to 1500.
select O.OrderDate,S.SalesmanName,C.CustomerName,S.commission,S.City
from Salesman as s
join Orders as O
on O.SalesmanId=s.SalesmanId
join Customer as C
on C.SalesmanId=S.SalesmanId
where PurchaseAmount between 500 and 1500

--6.Using rightjoin fetch all the results from Salesman and Orders table.
select * from Salesman as s
right join Orders as o
on s.SalesmanId=o.SalesmanId


/* Assignment Chapter-2 */

--1.Create a customer table which comprises of these columns:
   --‘customer_id’, ‘first_name’, ‘last_name’, ‘email’, ‘address’,
   --‘city’,’state’,’zip’
create table customer2
(
customer_id int,
first_name varchar(20),
last_name varchar(20),
email nvarchar(50),
address nvarchar(50),
city varchar(20),
State Varchar(20),
Zip varchar(10)
)
--2.Insert 5 new records into the table
insert into customer2(customer_id,first_name,last_name,email,address,city,State,Zip)
select 1,'likith','kumar','likith12@gmail.com','67/25 Reddymanipalli','Galiveedu','Andhra Pradesh','019283' union all
select 2,'Sai','Prasad','Sai225@yahoo.com','687/25 Reddymanipalli','Galiveedu','Andhra Pradesh','019283' union all
select 3,'Ram','Prasd','ram12@outlook.com','69/25 Reddymanipalli','Galiveedu','Andhra Pradesh','019283' union all
select 4,'Charan','Tej','Charan1@icloud.com','62/25 Reddymanipalli','Galiveedu','Andhra Pradesh','019283' union all
select 5,'lavan','kumar','Lavan@gmail.com','60/25 Reddymanipalli','Galiveedu','Andhra Pradesh','019283' union all
select 6,'shanmukha','priya','priya@gmail.com','77/25 Reddymanipalli','Galiveedu','Andhra Pradesh','019283' 

select * from customer2

--3.Select only the ‘first_name’ and ‘last_name’ columns from
    --the customer table
select first_name,last_name from customer2
--4.Select those records where ‘first_name’ starts with “G”
    --and city is ‘San Jose’.
select * from customer2
where first_name like 'G%' and city='san Jose'

--5.Select those records where Email has only ‘gmail’.
select * from customer2
where email like '%gmail%'
---6.Select those records where the ‘last_name’ doesn't end with “A”
select * from customer2 
where last_name not like '%A'

alter table customer2
alter column customer_id int not null

alter table customer2
add constraint liki Primary key(customer_id)

/* Assignment Chapter-3 */

--1.Create an ‘Orders’ table which comprises of these columns:
    --‘order_id’, ‘order_date’, ‘amount’, ‘customer_id’.
create table Orders2
(
order_id int primary key,
order_date date,
amount int,
customer_id int foreign key
references customer2(customer_id)
)
--2.Insert 5 new records.
insert into Orders2(order_id,order_date,amount,customer_id)
select 101,'2022-09-12',1200,1 union all
select 102,'2021-04-23',1500,2 union all
select 103,'2023-07-09',2000,3 union all
select 104,'2024-03-22',1300,4 union all
select 105,'2023-11-02',1800,1 union all
select 106,'2021-12-22',1200,5 

select * from Orders2
--3.Make an inner join on ‘Customer’ and ‘Orders’ tables on the
    --‘customer_id’ column.
select * from customer2 as c
inner join orders2 as o
on c.customer_id=o.customer_id

--4.Make left and right joins on ‘Customer’ and ‘Orders’
    --tables on the ‘customer_id’ column.
select * from customer2 as c
left join orders2 as o
on c.customer_id=o.customer_id

select * from customer2 as c
right join orders2 as o
on c.customer_id=o.customer_id

--5.Make a full outer join on ‘Customer’ and ‘Orders’ table on the
   --‘customer_id’ column.
select * from customer2 as c
full join orders2 as o
on c.customer_id=o.customer_id
--6.Update the ‘Orders’table and set the amount to
   --be 100 where ‘customer_id’ is 3
update O 
set amount=100
from Orders2 as O
join customer2 as c
on c.customer_id=o.customer_id
where c.customer_id=5

update O 
set amount=100
from Orders2 as O
where customer_id=3

select * from Orders2

/* Assignment Chapter-4 */

--1.Use the inbuilt functions and find the minimum, maximum
   --and average amount from the orders table
   select 
      max(amount) as max_amount,
      min(amount) as min_amount,
      avg(amount) as avg_amount
      from Orders

--2.Create a user-defined function which will multiply the given
    --number with 10
create or alter function likith
(
@number int
)
returns int
as
begin
return @number*10
end

select dbo.likith(10)
select dbo.likith(22)

--3.Use the case statement to check if 100 is less than 200,
   --greater than 200 or equal to 200 and print the corresponding value.
select 
   case
     when 100<200 then 'OG Time Begins'
     when 100>200 then 'Ojas Gambheera'
     when 100=200 then 'Fire Storm'
     else 'OG'
   end

--4.Using a case statement, find the status of the amount. Set
   --the status of the amount as high amount, low amount or
   --medium amount based upon the condition.
select * from Orders2

select *,
   case
     when amount>1200 then 'High Amount'
     when amount<=1200 and amount>500 then 'Medium Amount'
     when amount<=500 then 'Low Amount'
     else 'hi'
    end as Status
from Orders2

--5.Create a user-defined function, to fetch the amount greater
   --than then given input.
create or alter function kumar
(
@amount int
)
Returns Table
as 
  Return(
      select order_id,order_date,amount,customer_id from Orders2 as O
         where O.amount>@amount)

select * from kumar(1200)

/* Assignment Chapter-5 */

--1.Arrange the ‘Orders’ dataset in decreasing order of amount
select * from Orders2
order by amount
--2.Create a table with the name ‘Employee_details1’ consisting of these
  --columns: ‘Emp_id’, ‘Emp_name’, ‘Emp_salary’.Create another table with the name
  --‘Employee_details2’ consisting of the same columns as the first table.
create table Employee_details1
(
Emp_id int,
Emp_name varchar(20),
Emp_salary int
)

insert into Employee_details1(Emp_id,Emp_name,Emp_salary)
select 1,'likith',2500 union all
select 2,'Kumar',3000 union all
select 3,'Sai',4000 union all
select 4,'ram',5000 union all
select 5,'charan',3200 

create table Employee_details2
(
Emp_id int,
Emp_name varchar(20),
Emp_salary int
)

insert into Employee_details2(Emp_id,Emp_name,Emp_salary)
select 3,'Sai',4000 union all
select 4,'ram',5000 union all
select 5,'charan',3200 union all 
select 6,'bhanu',4200 union all 
select 7,'Sudhu',2900 

--3.Apply the UNION operator on these two tables
select * from Employee_details1
union 
select * from Employee_details2

select * from Employee_details1
union all
select * from Employee_details2
--4.Apply the INTERSECT operator on these two tables
select * from Employee_details1
intersect
select * from Employee_details2
--5.Apply the EXCEPT operator on these two tables
select * from Employee_details1
Except 
select * from Employee_details2

select * from Employee_details2
Except 
select * from Employee_details1