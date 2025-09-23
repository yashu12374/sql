use ch_09_rom;

create table shopping_mall(mall_id int ,mall_name varchar(50),location varchar(50),city varchar(30),state varchar(30),country varchar(30),
total_shops int,opening_year int,owner_name varchar(50),parking_capacity int);   
 
desc shopping_mall;
    
alter table shopping_mall add column  floor_count int;
alter table shopping_mall add column contact_number bigint;

alter table shopping_mall drop column floor_count;
alter table shopping_mall drop column contact_number;

alter table shopping_mall rename column location to mall_location;
alter table shopping_mall rename column state to state_name;
alter table shopping_mall rename column city to city_name;
alter table shopping_mall rename column country to country_name;

alter table shopping_mall modify column opening_year bigint;
alter table shopping_mall modify column city_name varchar(50);
alter table shopping_mall modify column state_name varchar(50);
 
Insert into shopping_mall values (1,'Central Mall','VinobaNagar','Shivamogga','Karnataka','India',120,2010,'Ramesh',200);
Insert into shopping_mall values (2,'City Centre','BH Road','Bhadravathi','Karnataka','India',80,2012,'Suresh',150);
Insert into shopping_mall values (3,'Orion Mall','Rajajinagar','Bengaluru','Karnataka','India',300,2011,'Anil',500);
Insert into shopping_mall values (4,'Mega Mart','TankMohalla','Shivamogga','Karnataka','India',100,2015,'Jagadish',180);
Insert into shopping_mall values (5,'Forum Mall','Koramangala','Bengaluru','Karnataka','India',250,2009,'Kiran',400);
Insert into shopping_mall values (6,'Green Leaf Mall','Seegehalli','Bhadravathi','Karnataka','India',90,2016,'Harish',160);
Insert into shopping_mall values (7,'Lulu Hyper','Whitefield','Bengaluru','Karnataka','India',320,2018,'Mahesh',600);
Insert Into shopping_mall values (8,'Smart Mall','Durgigudi','Shivamogga','Karnataka','India',110,2014,'Vinod',220);
Insert into shopping_mall values (9,'Galaxy Mall','TownHall','Bhadravathi','Karnataka','India',70,2013,'Ravindra',140);
Insert into shopping_mall values (10,'Phoenix Marketcity','Mahadevpura','Bengaluru','Karnataka','India',350,2012,'Rajesh',700);
Insert into shopping_mall values (11,'Royal Mall','Gopala','Shivamogga','Karnataka','India',95,2017,'Ashok',190);
Insert into shopping_mall values (12,'Metro Mall','PaperTown','Bhadravathi','Karnataka','India',85,2019,'Manoj',150);
Insert into shopping_mall values (13,'Garuda Mall','Magrath Road','Bengaluru','Karnataka','India',270,2005,'Sanjay',450);
Insert into shopping_mall values (14,'Shivamogga Square','Kote Road','Shivamogga','Karnataka','India',105,2020,'Naveen',210);
Insert into shopping_mall values (15,'Bhadravathi Plaza','NT Road','Bhadravathi','Karnataka','India',65,2018,'Ganesh',130);
Insert into shopping_mall values (16,'Mantri Square','Malleshwaram','Bengaluru','Karnataka','India',310,2010,'Raghav',550);
Insert into shopping_mall values (17,'City Life','Gandhi Bazar','Shivamogga','Karnataka','India',115,2021,'Vishwanath',200);
Insert into shopping_mall values (18,'Diamond Mall','Kenchappa Road','Bhadravathi','Karnataka','India',75,2015,'Siddharth',145);
Insert into shopping_mall values (19,'UB City','Vittal Mallya Road','Bengaluru','Karnataka','India',220,2008,'Prakash',380);
Insert into shopping_mall values (20,'Lotus Mall','Sagar Road','Shivamogga','Karnataka','India',125,2013,'Mohan',250);

select * from shopping_mall;

select * from shopping_mall where mall_id in (5,9,14,17);

update shopping_mall set mall_name = 'Vishal Mart' where mall_id = 15 and city_name='Bhadravathi';
update shopping_mall set mall_location = 'Paper town Road' where owner_name = 'Ganesh' and city_name='NT Road';
update shopping_mall set owner_name = 'Shobha' where mall_name = 'Diamond Mall' and mall_id = 18;
update shopping_mall set opening_year = 2025 where mall_id = 20 and mall_name = 'Lotus Mall';
update shopping_mall set city_name = 'Tarikere' where parking_capacity = 450 and mall_id = 13;

update shopping_mall set mall_name = 'Super Market' where mall_location = 'Kenchappa Road' or mall_id = 21;
update shopping_mall set mall_location = 'Railway road' where owner_name = 'Siddharth' or opening_year = 1999;
update shopping_mall set total_shops = 125 where parking_capacity = 180 or mall_location = 'SBI road';
update shopping_mall set parking_capacity = 250 where mall_id = 5 or owner_name = 'Kallesh';

update shopping_mall set parking_capacity = 300 where mall_id in (5,9,14,17);
update shopping_mall set total_shops = 150 where opening_year in(2009,2013,2008);
update shopping_mall set city_name = 'Tarikere' where total_shops in (80,100);

delete from shopping_mall where mall_id = 1 and mall_name = 'Central Mall';

select count(*) as no_of_records from shopping_mall;
select sum(parking_capacity) as total_capacity from shopping_mall;
select min(total_shops) as min_shops from shopping_mall;
select max(opening_year) as established_year from shopping_mall;
select avg(total_shops) as avg_shops from shopping_mall;
