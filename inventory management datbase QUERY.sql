create database inventory_management
/*product tabble creation*/
create table producct(
pro_id int primary key not null identity(1,1),
pro_name varchar(100) not null,
price decimal (10,2) not null,
category varchar(50),
descriptionn varchar(100)
);
/*data insertion in table*/
insert producct values('laptop',2455,'electronic','15_inch display,8GB RAM,256GB SSD');
insert producct values('chair',3474,'furniture','ergonomic chair with lumber suuport');
insert producct values('notebook',4786,'stationary','200 pages ruled notebook');
insert producct values('wireless mouse',4786,'electronic','optical mouse with USB receiver');
insert producct values('cofee mug',4786,'kitchen ware','350ml capacity');
select *from producct
/*supplier table creation*/
create table supplier(
supp_id int primary key not null identity(1,1),
supp_name  varchar(50),
contact_email varchar(100),
phone_number varchar(50) not null,
addres varchar(255),
city varchar(100), 
country varchar(100)
);

/*data insertion in table*/
insert supplier values ('zainab','contact@zainabsupplies.com','435667228','456 office','lahore','pakistan');
insert supplier values ('arma','support@armasupplies.com','8875667556','123 tech street','karachi' ,'pakistan');
insert supplier values ('ayesha','electronic@ayeshasupplies.com','534676777','435 paper road','islamabad','pakistan');
insert supplier values ('maleeha','furniture@maleehasupplies.com','534352354','321 gadget ave','karachi','pakistan');
insert supplier values ('munza','furniture@munzasupplies.com','538754654','654 kitchen se','multan','pakistan');
select * from supplier
/*transaction table creation*/
   create table transactions(
   tran_id int primary key not null identity(1,1),
   tran_type varchar(50),
   tran_date varchar(50),
   pro_id int not null
   foreign key (pro_id) references producct(pro_id),
   supp_id int not null 
   foreign key (pro_id) references supplier(supp_id),
   quantity int not null
    );

   /*data insertion inn table*/
   insert transactions values('purchase','24_09_2023',1,1,14);
   insert transactions values('sale','08_10_2017',2,2,45);
   insert transactions values('purchase','28_06_2012',3,3,67);
   insert transactions values('sale','24_11_2002',4,4,57);
   insert transactions values('purchase','28_12_2014',5,5,87);
   select * from transactions

   /*inventory table creation*/
create table inventory(
inventory_id int primary key not null identity(1,1),
quantity int not null,
pro_id  int not null constraint fk_pro_id
foreign key(pro_id) references producct(pro_id),
supp_id  int not null constraint fk_supp_id
foreign key(supp_id) references supplier(supp_id));

/*data insertion in table*/
insert inventory values(12,1,1);
insert inventory values(13,2,2);
insert inventory values(14,3,3);
insert inventory values(16,4,4);
insert inventory values(24,5,5);
select * from inventory

/*WAREHOUSE table creation*/
create table warehouse(
ware_id int primary key not null,
ware_name varchar(100),
inventory_id int not null
foreign key (inventory_id) references inventory(inventory_id),
location_id int,
capacity int not null,
addresss varchar(50),
manager_name varchar(100),
contact_number varchar(30));

/*data insertion in table*/
insert warehouse values(1,'central_depot',1,101,5000,'lahore','john_smith','23456647757');
insert warehouse values(2,'east_warehouse',2,102,3000,'burewala','mary_johnson','3425647755');
insert warehouse values(3,'west_storage',3,103,4000,'sahiwal','alan_bron','5465373474');
insert warehouse values(4,'north_hub',4,104,7000,'multan','lisa_white','34556674647');
insert warehouse values(5,'south_facility',5,105,6000,'vehari','mark_green','2455364764');
select * from warehouse
/*shippment table creation*/
create table shippment(
ship_id int primary key not null,
ship_number varchar(50),
supp_id int not null
foreign key (supp_id) references supplier(supp_id),
shipper_reference_number varchar(50),
ship_node varchar(100),
ship_status varchar(50),
ship_date varchar(50),
overage_allowed bit,
manually_entered bit);
/*data insertion in table*/
insert shippment values(1,'shp1001',1,'ref1234','central_depot','delivered','24_05_2024',0,1); 
insert shippment values(2,'shp1002',2,'ref1245','east_warehouse','in_transit','23_06_2005',1,1); 
insert shippment values(3,'shp1004',3,'ref1256','west_storage','pending','12_11_2014',1,0); 
insert shippment values(4,'shp1005',4,'ref1267','north_hub','delivered','30_06_2015',0,0); 
insert shippment values(5,'shp1006',5,'ref1278','south_facility','cancelled','23_08_2023',1,1); 

select * from shippment
/*Operations performed on this database
Aggregate functions are often used with the GROUP BY clause of the SELECT statement. The GROUP BY clause splits the result-set into groups of values and the aggregate function can be used to return a single value for each group.

The most commonly used SQL aggregate functions are:

MIN() - returns the smallest value within the selected column
MAX() - returns the largest value within the selected column
COUNT() - returns the number of rows in a set
SUM() - returns the total sum of a numerical column
AVG() - returns the average value of a numerical column*/

/*minimum price in productt*/
select MIN(price) AS smallest_price
from  producct;

/*group by*/
select MIN(price) AS smallest_price , pro_id
from producct 
group by pro_id;
/*maxmimum price in productt*/
select MAX(quantity)
from inventory

select MAX(quantity)  AS smallest_quantity
from inventory

/*max group by*/
select MAX(quantity) AS smallest_quantity,inventory_id
from inventory
group by inventory_id;

/*count number of product name*/
select count(pro_name) as count_producct
 from producct
 /*count number of product prices*/
 select count(price) as count_price
from producct

/*condition*/
select count(pro_name)
from producct
where price<4000

/*to remove duplicacy*/
select count(distinct price)
from producct

/*sum of quantity*/
select SUM(distinct quantity)
from inventory

/*sum of price*/
select SUM(price)
from producct

/*average price*/
select avg(price)
from producct

select sum(price)
from producct

/*The SQL LIKE Operator
The LIKE operator is used in a WHERE clause to search for a specified pattern in a column.

There are two wildcards often used in conjunction with the LIKE operator:

 The percent sign % represents zero, one, or multiple characters
 The underscore sign _ represents one, single character*/

 select * from supplier   -----select all supplier that start with letter "a":
 where supp_name like 'a%';

 select * from supplier   ------the - wildcard represent a single characters
where city like 'l_h__e';

select * from supplier   ------the % represent an character even zero characters 
where city like '%L%';

select * from supplier
where supp_name like 'a%' or supp_name like 'z%';

select * from producct
where pro_name like 'L%';

select * from producct
where category like 'electronic';


/*The SQL IN Operator
The IN operator allows you to specify multiple values in a WHERE clause.

The IN operator is a shorthand for multiple OR conditions.*/
select * from supplier 
where city in ('london','lahore');

select * from supplier
where city not in ('london','uk','lahore');
/*The SQL BETWEEN Operator
The BETWEEN operator selects values within a given range. The values can be numbers, text, or dates.

The BETWEEN operator is inclusive: begin and end values are included. */

select *from producct 
where price between 3000 and 4000;

/*SQL JOIN
A JOIN clause is used to combine rows from two or more tables, based on a related column between them.*/

/*Different Types of SQL JOINs
Here are the different types of the JOINs in SQL:

(INNER) JOIN: Returns records that have matching values in both tables
LEFT (OUTER) JOIN: Returns all records from the left table, and the matched records from the right table
RIGHT (OUTER) JOIN: Returns all records from the right table, and the matched records from the left table
FULL (OUTER) JOIN: Returns all records when there is a match in either left or right table*/
/* Apply triggers on tables while create, alter, update tables*/

/*INNER join*/
select  inventory.quantity , supplier.phone_number 
from inventory
 INNER JOIN supplier ON
 inventory.supp_id = supplier.supp_id; 

 /*left outer join*/
 select  inventory.quantity , supplier.supp_name
 from inventory
 left outer join supplier on
 inventory.supp_id=supplier.supp_id
 order by inventory.quantity;

 /*left join*/
 select producct.pro_name,transactions.tran_type
 from producct
 left join transactions on
 producct.pro_id=transactions.pro_id
 order by producct.pro_name;

  /*right join*/
 select producct.pro_name,transactions.tran_type
 from producct
 right join transactions on
 producct.pro_id=transactions.pro_id
 order by producct.pro_name;

 /*right outer join*/
 select  inventory.quantity , supplier.supp_name
 from supplier
 right outer  join inventory on
 inventory.supp_id=supplier.supp_id;


 /*A stored procedure is a prepared SQL code that you can save, so the code can be reused over and over again.*/
 create procedure producct_detail
 AS
 BEGIN
     SELECT * FROM PRODUCCT
END;
GO

/*Way to call/Execute store procedure*/
exec producct_detail


/*A stored procedure is a prepared SQL code that you can save, so the code can be reused over and over again.*/
create procedure supplier_detail
as
begin
select * from supplier
end;
go
/*Way to call/Execute store procedure*/
exec supplier_detail



      /* triggers*/
/*Creation of tiggers on database base on table, alter, drop, and create*/
create trigger  sales_table_creation
ON database
FOR create_table
AS
begin
print 'table created'
ROLLBACK;
END;


/*create trigger to create new table*/
CREATE TRIGGER triggernam
ON DATABASE
FOR CREATE_TABLE
AS
BEGIN
    PRINT 'New table created'
END;

/*create trigger to alter table*/
create trigger  sales_table_alter
ON database
FOR alter_table
AS
begin
print 'table alter'
ROLLBACK;
END;

/*create trigger to drop table*/
create trigger  sales_table_drop
ON database
FOR drop_table
AS
begin
print 'table drop'
ROLLBACK;
END;

/*type 2 is after insert*/
create trigger row_insert
on producct
after insert
as
begin
    insert into producct(pro_id,pro_name,price,category,descriptionn)
	select pro_id,pro_name,price,category,descriptionn
	from inserted;
	print 'row inserted successfully'
rollback;
end;

/*set trigger to not insert update delete record in table*/
create trigger no_transactions
on transactions
for update
as
begin
print 'you cannot update insert this table'
rollback;
end;

/*To secure a database from unauthorized users, create specific 
users and grant them access based on their roles or positions. 
Below is an explanation and the SQL queries to achieve this.*/

-----for login created by dba-----
create login arma with password='1234';

-----for user login-----
create user areeba for login arma;

ALTER ROLE db_datareader ADD MEMBER areeba;
ALTER ROLE db_datawriter ADD MEMBER areeba;

GRANT SELECT, INSERT
ON dbo.inventory
TO areeba;

-- Revoke if needed
REVOKE INSERT
ON dbo.inventory
FROM areeba;

SELECT  s.ship_number,c.supp_name,s.ship_status
from shippment as s
join supplier as c on
s.supp_id=c.supp_id
where s.ship_status='pending';

select  p.pro_id , p.pro_name , t.tran_date
from transactions as t
 join producct as p  on
t. pro_id=p.pro_id
where t.tran_date='24_11_2002';

select s.supp_name,i.quantity
from supplier as s
join inventory as i on
i.supp_id=s.supp_id
where i.quantity=12;

	/*practice*/

select min( price) as minimum 
from producct

select count( distinct price)  
from producct

select * from producct
where price>2455;

select * from supplier
where supp_name='zainab';

select * from supplier
where supp_name like 'a_m_';

select * from warehouse
where ware_name  in ('north_hub', 'central_depot');

select * from warehouse
where addresss not in ('multan' , 'lahore');


  /*join and condition*/
select   s.supp_name , i.quantity , t.tran_date, sh.ship_status
from supplier as s
 join inventory as i on
 s.supp_id=i.supp_id
 join transactions as t on
i.supp_id=t.supp_id
join shippment as sh on
t.supp_id=sh.supp_id
where tran_date='08_10_2017';

select * from producct 
where pro_name like '%a%';
  /*self join*/
select sh.ship_number as shippment , s.supp_name as supplier
from shippment as sh
join supplier as s   on
s.supp_id=sh.ship_id;


   /*join for table supplier inventory transaction shippment*/

   select s.supp_name, i.quantity, t.tran_date , sh.ship_node
   from supplier as s
   join inventory as i on
   s.supp_id=i.supp_id
   join transactions as t on
   i.supp_id=t.supp_id
   join shippment as sh on
   t.supp_id=sh.supp_id
   where ship_node= 'north_hub';

   select producct.pro_name ,inventory.quantity
   from producct 
   join  inventory on
   producct.pro_id=inventory.pro_id
   where pro_name='laptop';


   create procedure transactions_detail
   as
   begin
         select * from transactions
	end;
	go

	exec transactions_detail;


	create trigger table_alter
	on database 
	for alter_table
	as
	begin
	print 'table is not alter';
	end;
	rollback;

	create view supplier_view as 
	select supp_name,contact_email,phone_number
	from supplier;
	


	CREATE VIEW producct_view AS
    SELECT pro_id, pro_name, price
     FROM producct;

	select * from producct;

	create index transaction_index
	on transactions(tran_id,tran_date,tran_type);




