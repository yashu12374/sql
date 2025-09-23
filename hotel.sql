use ch_09_rom;

create table hotel_info(hotel_id int,hotel_name varchar(30),location varchar(30),city varchar(30),state varchar(30),country varchar(30),
no_of_rooms int,established_year int,contact_number bigint,ower_name varchar(30));

desc hotel_info;

alter table hotel_info add column room_price varchar(30);
alter table hotel_info add column ratings decimal;

alter table hotel_info drop column ratings;
alter table hotel_info drop column room_price;

alter table hotel_info rename column location to hotel_location;
alter table hotel_info rename column state to state_name;
alter table hotel_info rename column city to city_name;
alter table hotel_info rename column country to country_name;

alter table hotel_info modify column established_year bigint;
alter table hotel_info modify column city_name varchar(50);
alter table hotel_info modify column state_name varchar(50);

Insert into hotel_info value(1,'Priya','PaperTown','Bhadravathi','Karnataka','India',50,2004,9874563210,'Jagadish');
Insert into hotel_info value(2,'GreenPark','MG Road','Bengaluru','Karnataka','India',120,1998,9845123456,'Ramesh');
Insert into hotel_info value(3,'RiverSide','TungaNagar','Shivamogga','Karnataka','India',90,2007,9886012345,'Suresh');
Insert into hotel_info value(4,'RoyalStay','MarketRoad','Mysuru','Karnataka','India',150,1995,9876541230,'Vinod');
Insert into hotel_info value(5,'LakeView','HampiBazaar','Hospet','Karnataka','India',75,2010,9845098765,'Anil');
Insert into hotel_info value(6,'SunriseInn','CollegeRoad','Davanagere','Karnataka','India',110,2003,9812345678,'Rajesh');
Insert into hotel_info value(7,'MountainView','AgumbeRoad','Thirthahalli','Karnataka','India',65,2015,9871203456,'Kiran');
Insert into hotel_info value(8,'CityHeights','MainCircle','Hubballi','Karnataka','India',140,2001,9865321470,'Harish');
Insert into hotel_info value(9,'FortPalace','KillaRoad','Belagavi','Karnataka','India',95,2008,9856237410,'Mahesh');
Insert into hotel_info value(10,'OceanBreeze','BeachRoad','Karwar','Karnataka','India',130,1999,9845789652,'Prakash');
Insert into hotel_info value(11,'HeritageInn','PalaceRoad','Mysuru','Karnataka','India',160,1996,9890012345,'Vishwanath');
Insert into hotel_info value(12,'SilkCityStay','MarketStreet','Ramanagara','Karnataka','India',85,2012,9823456789,'Sanjay');
Insert into hotel_info value(13,'CoffeeCounty','ChikmagalurRoad','Chikkamagaluru','Karnataka','India',70,2016,9811122233,'Raghav');
Insert into hotel_info value(14,'GardenStay','BotanicalGarden','Bengaluru','Karnataka','India',190,2000,9809090909,'Ashok');
Insert into hotel_info value(15,'RoyalOrchid','RaceCourse','Bengaluru','Karnataka','India',210,1997,9876004321,'Manoj');
Insert into hotel_info value(16,'HillTop','SunsetPoint','Coorg','Karnataka','India',55,2018,9844123456,'Naveen');
Insert into hotel_info value(17,'GoldenLeaf','MarketRoad','Tumakuru','Karnataka','India',100,2005,9856743210,'Ravindra');
Insert into hotel_info value(18,'DiamondInn','CollegeCircle','Mandya','Karnataka','India',85,2011,9898765432,'Siddharth');
Insert into hotel_info value(19,'EcoStay','ForestArea','Bandipur','Karnataka','India',60,2017,9812233445,'Ganesh');
Insert into hotel_info value(20,'SilverStone','MainRoad','Udupi','Karnataka','India',130,2002,9845566778,'Mohan');

select * from hotel_info;

update hotel_info set hotel_name = 'RoyalOrchid International' where hotel_id = 15 and city_name = 'Bengaluru';
select * from hotel_info where hotel_id = 15 and city_name = 'Bengaluru';
update hotel_info set hotel_location = 'Gandinagar' where hotel_name = 'RiverSide' and hotel_id = 3;
select * from hotel_info where hotel_name = 'RiverSide' and hotel_id = 3;
update hotel_info set contact_number = 9591268543 where hotel_id = 15 and hotel_location = 'RaceCourse';
update hotel_info set no_of_rooms = 150 where ower_name = 'Mohan' and hotel_id = 20;
update hotel_info set hotel_location = 'Udupiroad' where hotel_id = 14 and hotel_name = 'GardenStay';

select * from hotel_info where hotel_id not in(1,2,3,4,6,7,8,9,11,12,13,14,15,17,19);

update hotel_info set hotel_location = 'HosnagarRoad' where hotel_id = 5 or established_year = 2020;
update hotel_info set hotel_name = 'Kanchana' where hotel_name = 'SilverStone' or ower_name = 'Shobha';
update hotel_info set hotel_location = 'Basvanagudi' where no_Of_rooms = 60 or hotel_id = 21;
update hotel_info set city_name = 'Tarikere' where hotel_id = 10 or hotel_location = 'SandiRoad';
update hotel_info set no_of_rooms = 180 where contact_number=9856237410 or ower_name = 'Yashu';

update hotel_info set no_Of_rooms = 60 where hotel_id in (3,8,16);
update hotel_info set city_name = 'Shivmogga' where ower_name in('Suresh','Mahesh');
update hotel_info set established_year = 2009 where hotel_name in('RoyalStay','LAkeView','HillTop');

update hotel_info set hotel_name = 'Kamath' where hotel_id not in(1,2,3,4,6,7,8,9,11,12,13,14,15,17,19);

delete from hotel_info where hotel_id = 20 and hotel_name = 'Kamath';

select count(*) as no_of_records from hotel_info;
select sum(no_Of_rooms) as total_rooms from hotel_info;
select min(no_Of_rooms) as min_rooms from hotel_info;
select max(established_year) as opening_year from hotel_info;
select avg(no_of_rooms) as avg_rooms from hotel_info;



