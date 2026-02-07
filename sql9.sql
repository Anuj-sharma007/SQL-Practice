CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2)
);
desc products;
select * from products;

INSERT INTO Products (product_id, product_name, category, price)
VALUES
    (1, 'Laptop', 'Electronics', 1200.00),
    (2, 'Coffee Maker', 'Appliances', 55.50),
    (3, 'T-shirt', 'Apparel', 25.00),
    (4, 'Desk Chair', 'Furniture', 150.75),
    (5, 'Keyboard', 'Electronics', 75.00),
    (6, 'Blender', 'Appliances', 89.99);
create index myindex on products(product_name);
select product_name from products;
select product_name from products where category='apparel';
select database();

create table Albums(
album_id int primary key,
title varchar(255) not null,
artist varchar(255),
release_year int
);

-- adding column 
alter table Albums add column num_of_track int;

desc albums;
-- renaming table
alter table music_inv rename to Albums;
desc music_inv;

-- creating index on artist column
create index idx_artist on music_inv(artist);

-- dropping index from artist column
drop index idx_artist on music_inv;

-- truncating table
truncate table music_inv;

-- dropping table 
drop table music_inv;

SELECT CONSTRAINT_NAME, CHECK_CLAUSE
FROM INFORMATION_SCHEMA.CHECK_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = 'music_inv';
desc albums;
select * from albums;
insert into albums values(
1,'A night at opera','Queen',1975,12
);

insert into albums 
values
(2, 'Abbey Road', 'The Beatles', 1969, 17),
(3, 'Thriller', 'Michael Jackson', 1982, 9),
(4, 'Rumours', 'Fleetwood Mac', 1977, 11),
(5, '21', 'Adele', 2011, 12),
(6, 'Hotel California', 'Eagles', 1976, 9);

insert into albums(album_id,title,artist,num_of_track)
values
(7,'Pal','KK',7);

update albums set release_year=1999
where album_id=7;

delete from albums where album_id=7;

truncate table albums;
show databases;
show tables;
use student;
alter table albums add column age int after artist;
select * from albums;
update albums
set age=70
where album_id=1;
desc albums;
alter table albums modify column age int  unique;
update albums set age=28 where album_id=1;
alter table albums drop column age;