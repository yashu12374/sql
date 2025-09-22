CREATE DATABASE ch_09_rom;
use ch_09_rom;

create table district_info(district_id int, district_name varchar(20),state_name varchar(20),country_name varchar(20),official_language varchar(20),pincode bigint,
number_of_taluks int,established_year int,majar_river varchar(30), famous_festival varchar(30));

desc district_info;

Insert into district_info value(1,'Shivmoga','Karnataka','India','Kannada',577201,6,1956,'Tunga','Ganesh Chaturthi');
Insert into district_info value(2,'Mysure','Karnataka','India','Kannada',570001,7,1956,'Kaveri','Dasara');
Insert into district_info value(3,'Belagavi','Karnataka','India','Kannada',590001,10,1956,'Ghataprabha','Deepavali');
Insert into district_info value(4,'Dharwad','Karnataka','India','Kannada',580001,5,1997,'Malaprabha','Navarathi');
Insert into district_info value(5,'Chikkamagaluru','Karnataka','India','Kannada',577101,7,1956,'Bhadra','Deepavali');
Insert into district_info value(6,'Tumakuru','Karnataka','India','Kannada',572101,10,1956,'Shimsha','Ugadi');
Insert into district_info value(7,'Mandya','Karnataka','India','Kannada',571401,7,1939,'Kaveri','Shivaratri');
Insert into district_info value(8,'Hassan','Karnataka','India','Kannada',573201,8,1956,'Hemavathi','Ganesh Chaturthi');
Insert into district_info value(9,'Dakshina kannada','Karnataka','India','Kannada',515001,5,1956,'Netravathi','Ugadi');
Insert into district_info value(10,'Chitradurga','Karnataka','India','Kannada',577501,6,1956,'Vedavathi','Shivaratri');
Insert into district_info value(11,'Koppal','Karnataka','India','Kannada',583231,6,1997,'Tungabhadra','Ugadi');
Insert into district_info value(12,'Madikeri','Karnataka','India','Kannada',571201,3,1956,'Kaveri','Deepavali');
Insert into district_info value(13,'Mangluru','Karnataka','India','Kannada',575001,6,1956,'Netravathi','Shivaratri');
Insert into district_info value(14,'Kolar','Karnataka','India','Kannada',5631011,5,1956,'Tungabhadra','Karaga');
Insert into district_info value(15,'Udupi','Karnataka','India','Kannada',576101,3,1997,'Seetha','Ugadi');
Insert into district_info value(16,'Ballari','Karnataka','India','Kannada',583101,6,1956,'Tungadhadra','Shivaratri');
Insert into district_info value(17,'Bidar','Karnataka','India','Kannada',585401,6,1956,'Manjra','Deepavali');
Insert into district_info value(18,'Bagalkot','Karnataka','India','Kannada',587101,6,1997,'Ghataprabha','Navaratri');
Insert into district_info value(19,'Kalburagi','Karnataka','India','Kannada',585101,7,1956,'Vedavathi','Shivaratri');
Insert into district_info value(20,'Bengalure Urban','Karnataka','India','Kannada',560001,6,1986,'Kaveri','Karaga');


select * from district_info;

select * from district_info where established_year = 1956;

select * from district_info where district_name = 'Mysure' and famous_festival = 'Dasara';
select * from district_info where majar_river = 'kaveri' and established_year = 1956;
select * from district_info where district_id = 5 and number_of_taluks = 7;
select district_name,established_year,majar_river from district_info where district_id = 6 and majar_river ='Shimsha'; 

select * from district_info where majar_river = 'Kaveri' or majar_river = 'Netravathi' or majar_river='Tungabhadra' or majar_river= 'Seetha';
select * from district_info where district_id = 5 or district_id = 9 or district_id = 10 or district_id = 15;
select * from district_info where established_year = 1956 or established_year = 1997;
select * from district_info where pincode = 570001 or majar_river = 'Kaveri';
select * from district_info where district_name = 'Mysure' or district_name = 'Madikeri';

select  district_name,established_year,majar_river from district_info where established_year in (1956);
select * from district_info where district_id in (1,5,9,10);
select * from district_info where number_of_taluks in (7,5,10);
select * from district_info where established_year in (1997,1956);
select * from district_info where district_name in ('Mandya','Koppal','Madikeri');


select district_name,state_name,famous_festival,established_year from district_info where established_year not in(1956);
select * from district_info where district_id not in (1,5,9,10);
select * from district_info where number_of_taluks not in (7,5,10);
select * from district_info where established_year not in (1997,1956);
select * from district_info where district_name not in ('Mandya','Koppal','Madikeri');

select * from district_info where district_id between 1 and 10;
select * from district_info where majar_river between 'Bhadra' and 'Hemavathi';
select * from district_info where pincode between 590001 and 587101;
select * from district_info where number_of_taluks between 6 and 10;

select * from district_info where district_id not between 5 and 10;

update district_info set famous_festival ='Uhuttri' where district_id = 3;

update district_info set number_of_taluks = 2 where state_name = 'Karnataka' and district_id = 1;

select * from district_info where state_name = 'Karnataka' and district_id = 1;

update district_info set majar_river = 'Kaveri' where country_name = 'India' or district_name = 'Mysure';
select * from district_info where country_name = 'India' or district_name = 'Mysure';

rollback;

update district_info set district_name = 'Davangere' where district_id = 4;

update district_info set famous_festival = 'Dasara' where district_name = 'Mysure' or district_name = 'Shivmoga';

select * from 













































































































































































