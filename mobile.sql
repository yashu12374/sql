use ch_09_rom;

create table mobile (id int primary key, mobile_name varchar(40) unique, brand varchar(30) not null,model varchar(40) unique,
price bigint,constraint chk_price check(price > 15000 and price < 50000));

desc mobile;

insert into mobile values(1, 'iPhone SE', 'Apple', 'SE 2022', 30000);
insert into mobile values(2, 'Galaxy A52', 'Samsung', 'A52', 28000);
insert into mobile values(3, 'Redmi Note 12 Pro', 'Xiaomi', 'Note 12 Pro', 22000);
insert into mobile values(4, 'OnePlus Nord CE 3', 'OnePlus', 'Nord CE 3', 27000);
insert into mobile values(5, 'Realme GT Neo 3', 'Realme', 'GT Neo 3', 32000);
insert into mobile values(6, 'Vivo V25', 'Vivo', 'V25', 26000);
insert into mobile values(7, 'Oppo Reno 8', 'Oppo', 'Reno 8', 29000);
insert into mobile values(8, 'Poco F5', 'Poco', 'F5', 24000);
insert into mobile values(9, 'Motorola Edge 40', 'Motorola', 'Edge 40', 35000);
insert into mobile values(10, 'Nothing Phone 1', 'Nothing', 'Phone 1', 31000);

select * from mobile;

alter table mobile modify column model varchar(20) not null;

alter table mobile modify column model varchar(30);

