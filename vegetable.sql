use ch_09_rom;

create table vegetable(id int primary key, name varchar(30) unique,color varchar(30),category varchar(20) not null, 
price_per_kg double check(price_per_kg > 10.00 and price_per_kg < 100.00));

desc vegetable;


insert into vegetable values(1,'Tomato', 'Red', 'Fruit', 30);
insert into vegetable values(2,'Carrot', 'Orange', 'Root', 25);
insert into vegetable values(3,'Spinach', 'Green', 'Leafy', 15);
insert into vegetable values(4,'Potato', 'Brown', 'Tuber', 40);
insert into vegetable values(5, 'Onion', 'Purple', 'Bulb', 35);
insert into vegetable values(6, 'Cabbage', 'Green', 'Leafy', 20);
insert into vegetable values(7, 'Capsicum', 'Yellow', 'Fruit', 45);
insert into vegetable values(8, 'Brinjal', 'Violet', 'Fruit', 28);
insert into vegetable values(9, 'Cauliflower', 'White', 'Flower', 50);
insert into vegetable values(10, 'Beetroot', 'Red', 'Root', 32);

select * from vegetable;

alter table vegetable modify column color varchar(30) not null;

alter table vegetable modify column category varchar(20);

