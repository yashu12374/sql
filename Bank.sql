use ch_09_rom;

create table bank_info(bank_id int,bank_name varchar(30), no_of_cust int, ifsc varchar(30),loc varchar(30));

desc bank_info;

alter table bank_info add constraint bank_id_pk primary key(bank_id);

select * from bank_info;

insert into bank_info value(1,'SBI',120,'SBIN0030213','Bhadravathi'),
(2,'Canara',150,'CNRA0098435','Shivmogga'),
(3,'Karnataka',200,'KART2500367','Tarikere'),
(4,'BOB',300,'BOBN0036995','RajajiNagar'),
(5,'DCC',280,'DCCN3600214','Mejastic'),
(6,'HDFC',180,'HDFC5522013','Hasan'),
(7,'AXIS',140,'AXIS0123657','Arsikere'),
(8,'Kotak Mahindra',170,'KTMA2684591','Kadur'),
(9,'Union',250,'UNIN0069842','Birur'),
(10,'ICICI',240,'ICIC0765821','Chitradurga');

create table cust_info(cust_id int,cust_name varchar(20),cust_loc varchar(30), bank_id int,balance decimal(7,2), foreign key(bank_id) 
references bank_info(bank_id));

alter table cust_info add constraint cust_id_pk primary key(cust_id);


insert into cust_info value(101,'Yashu','DG halli',1,5000.29),
(102,'Thanu','Sullia',3,4000.28),
(103,'Sakshi','Bhadravathi',2,20000.21),
(104,'Sowmya','Tarikere',4,10000.10),
(105,'Lakitha','Shivmogga',5,60000.32),
(106,'Kallesh','Kadur',6,70000.41),
(107,'Shobha','Chitradurga',8,45000.38),
(108,'Ramya','Hasan',7,15000.10),
(109,'Sama','Mysur',9,25000.58),
(110,'Darshan','Haveri',10,35000.12);

select * from cust_info;

create table loan_info(loan_id int,loan_name varchar(30), cust_id int,bank_id int, loan_amount bigint);

alter table loan_info add constraint loan_id_pk primary key(loan_id);

alter table loan_info add constraint cust_id_fk foreign key(cust_id)references cust_info(cust_id);

alter table loan_info add constraint bank_id_fk foreign key(bank_id)references bank_info(bank_id);

insert into loan_info value(201,'Home Loan',101,1,500000),
(202,'Personal Loan',103,3,100000),
(203,'Car Loan',102,2,200000),
(204,'Gold Loan',104,4,300000),
(205,'Loan Against Property',105,5,400000),
(206,'Education Loan',106,6,600000),
(207,'Business Loan',107,7,700000),
(208,'Two Wheeler Loan',108,8,800000),
(209,'EMI Loan',109,9,900000),
(210,'Digital Loan',110,10,150000);

select * from loan_info;

create table insurance_info(insu_id int,insu_name varchar(30),bank_id int,cust_id int,loan_id int,
constraint bk_id_fk foreign key(bank_id)references bank_info(bank_id),constraint ct_id_fk foreign key(cust_id)references cust_info(cust_id),
constraint loan_id_fk foreign key(loan_id)references loan_info(loan_id) on update cascade on delete cascade);

insert into insurance_info value(301,'Life Insurance Corporation',1,101,201),
(302,'HDFC Life Insurance',2,102,202),
(303,'Max Life Insurance',3,103,203),
(304,'ICICI Prudential Insurance',4,104,204),
(305,'SBI Life Insurance',5,105,205),
(306,'Star Health Insurance',6,106,206),
(307,'Care Health Insurance',7,107,207),
(308,'Bajaj Allianz Insurance',8,108,208),
(309,'ICICI Lombard Insurance',9,109,209),
(310,'The New India Assurance',10,110,210);

create table bank_info_1 as select * from bank_info;
create table cust_info_1 as select * from cust_info; 
create table loan_info_1 as select * from loan_info; 
create table insurance_info_1 as select * from insurance_info; 

select * from bank_info_1;
select * from cust_info_1; 
select * from loan_info_1; 
select * from insurance_info_1; 

update bank_info_1 set bank_id = 1001 where bank_id = 3;
update bank_info_1 set bank_id = 1002 where bank_id = 2;
update bank_info_1 set bank_id = 1003 where bank_id = 1;

update cust_info_1 set cust_id = 2001 where cust_id = 102;
update cust_info_1 set cust_id = 2005 where cust_id = 105;

select * from bank_info_1 as bank inner join cust_info_1 as cust on bank.bank_id = cust.bank_id 
inner join loan_info_1 as loan on loan.bank_id = bank.bank_id;

select * from bank_info_1 as bank inner join cust_info_1 as cust on bank.bank_id = cust.bank_id 
inner join loan_info_1 as loan on loan.cust_id = cust.cust_id inner join insurance_info_1 as insurance on insurance.loan_id = loan.loan_id;

select * from bank_info_1 as bank left join cust_info_1 as cust on bank.bank_id = cust.bank_id 
left join loan_info_1 as loan on loan.bank_id = bank.bank_id;

select * from bank_info_1 as bank inner join cust_info_1 as cust on bank.bank_id = cust.bank_id 
left join loan_info_1 as loan on loan.cust_id = cust.cust_id;

select * from bank_info_1 as bank right join cust_info_1 as cust on bank.bank_id = cust.bank_id 
left join loan_info_1 as loan on loan.bank_id = bank.bank_id;

select * from bank_info_1 as bank right join cust_info_1 as cust on bank.bank_id = cust.bank_id 
left join loan_info_1 as loan on loan.cust_id = cust.cust_id;



