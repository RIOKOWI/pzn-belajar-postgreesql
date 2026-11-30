-- Active: 1795849637259@@127.0.0.1@5432@belajar_restore
select datname from pg_database; -- melihat semua database yang ada

create database belajar; -- query membuat database

drop database nama_database; -- query drop database

\c nama_database; -- khusus untuk psql untuk menggunakan database, tidak ada query untuk use database di postgree

select * from pg_tables where schemaname='public'; -- query untuk melihat semua table yang ada/public di database yang di gunakan

create table barang ( -- query membuat table dan field columnya
    kode int not null, -- not null = ga boleh kosong
    name varchar(100) not null,
    harga int,
    jumlah int default 0, -- kalo gak di isi defaultnya 0
    waktu timestamp not null default current_timestamp -- isi dari column akan otomatis terisi dengan waktu saat ini
);

alter table barang -- query ubah isi table barang
    add column qty int not null, -- menambah column baru
    drop column name; -- hapus column yang sudah ada

alter table barang -- rename column harus pisah dengan query yang lain
    RENAME column harga to price -- ubah nama column

truncate barang; -- drop table barang dan otomatis membuat tabel baru yang sama, yang mengakibatkan data dalam tabel hilang karna di buat baru

drop table barang; -- menghapus tabel barang

create table products ( -- query membuat table beserta column/fieldnya
    id varchar(10) not null,
    name varchar(100) not null,
    description text,
    price int not null,
    quantity int not null default 0,
    created_at timestamp not null default current_timestamp
);

-- query memasukan data ke dalam field di table products
insert into products(id, name, price, quantity) -- tanpa field description & default timestamp
values('1', 'Hihu', 10000, 10);

insert into products(id, name, description, price, quantity) -- pake description
values('2', 'Siwit', 'ambal', 1000, 100);

insert into products(id, name, description, price, quantity)
-- query memasukan banyak data sekaligus
values('3', 'dongle', '*****', 100000, 10),
      ('4', 'gufron', 'inama', 1000000000, 1),
      ('5', 'syududu', 'keprok', 10000, 5)

insert into products(id, name, description, price, quantity) -- pake description
values('6', 'Nono', 'gerah banget', 1000, 100);

select * from products; -- lihat semua data di dalam tabel products

select id, name, price, quantity from products; -- best practice jika data nya sudah banyak/mengambil data beberapa field yang hanya ingin kita lihat


drop table products; -- menghapus tabel products

create table products ( -- query membuat table beserta column/fieldnya
    id varchar(10) not null,
    name varchar(100) not null,
    description text,
    price int not null,
    quantity int not null default 0,
    created_at timestamp not null default current_timestamp,
    primary key(id) -- kasih primary key ke field id
);

alter table products
    add primary key (id) -- query untuk menambah primary key dalam field yang sudah ada(id)


select id, name, price, quantity -- ambil beberapa field
from products -- dari tabel products
where quantity = 5; -- dan tampilkan field dengan/punya quantity value nya 5

create type product_category as enum ('Makanan', 'Minuman', 'Lain-lain'); -- membuat enum product_ctegory dengan 3 value

alter table products
    add column category product_category -- menambahkan colum category dengan tipe data enum(product_category) yang baru saja kita buat


-- query update data products 1 kolom
update products -- update data di dalam tabel product
set category = 'Makanan' -- ubah nilai field category menjadi Makanan
where id = '1'; -- pada data dengan id 1


-- update data products lebih dari 1 field
update products
set category = 'Minuman', -- update data dari field category
    description = 'Segaaaaaaaarrrrrr' -- dan data dari field description
where id = '2'; -- pada id 2


-- update data dengan value di field
update products
set price = price + 80000 -- ubah data harga awal + value baru
where id = '3' -- pada id 3


-- query delete data products
delete -- query hapus data
from products -- dari tabel products
where id = '3'; -- id yang 3


-- query alias untuk field
select id as code, -- id menjadi alias code
       name as "Nama Barang", -- name menjadi Nama Barang, gunakan "" jika ingin alias lebih dari 1 kata
       price as "Harga Barang" -- price menjadi Harga Barang, gunakan "" jika ingin alias lebih dari 1 kata
from products; -- dari tabel products

-- query alias untuk tabel
select p.id as code, -- id menjadi alias code
       p.name as "Nama Barang", -- name menjadi Nama Barang, gunakan "" jika ingin alias lebih dari 1 kata
       p.price as "Harga Barang" -- price menjadi Harga Barang, gunakan "" jika ingin alias lebih dari 1 kata
from products as p; -- dari tabel products alias p
-- berguna untuk join table nantinya


-- query menampilkan data lebih dari
select * from products
where price > 10000; --  tampilkan semua data yang harganya lebih dari 10000

select * from products
where category != 'Lain-lain'; --  tampilkan semua data yang category nya bukan 'Lain-lain'


-- query oparator AND
select * from products
where price >= 10000
and category != 'Lain-lain';
-- jika salah satu value nya false, data nya tidak akan tampil

-- query operator OR
select * from products
where price > 1000
and category = 'Makanan'
-- jika salah satu value nya false, data nya tetap akan muncul, kecuali jika dua dua nya salah

-- priority()
select * from products
where category = 'Makanan' or (quantity >= 5 and price >= 5000) -- prioritas yang di dalam kurung() dulu lalu compare dengan di luar kurung() lalu tampilkan datanya

-- query ilike
select * from products
where name ilike '%u%'; -- tampilkan semua data(incase sensitive) yang mengandung huruf u 


-- query null operator
select * from products
where description is not null
and category is null -- query untuk menampilkan semua data dengan description yang ada isinya & category yang gak ada isinya

-- query between
select * from products
where price between 500 and 15000 -- menampilkan semua data dengan harga di antara 500 dan 15000
-- where price not between 500 and 15000 -- menampilkan semua data dengan harga bukan di antara 500 dan 15000


-- query IN sama seperti OR
select * from products
where category in('Makanan', 'Minuman'); -- tampilkan semua data dengan kategori Makanan & Minuman. jika mau menambaha kondisi tambahkan lagi saja kondisi di dalam kurung 

-- order by clause
select * from products
order by price asc, id desc -- tmpilkan products dari harga yang paling murah dengan id yang paling baru

-- query limit clause
select * from products
where price > 5000
order by price asc
limit 2;
-- tampilkan 2 data terbaru dengan harga lebih dari 5000 saja

-- query limit + offset
select * from products
where price > 0
order by price asc
limit 2 offset 2;
-- skip 2 data pertama & tampilkan 2 data selanjutnya dengan harga lebih dari 0 saja


-- query select distinct
select distinct category from products; -- query untuk memfilter duplikat data

-- query operator aritmathic
select 10 + 10 as hasil; -- contoh

select id,
       name,
       price / 1000 as price_in_k -- bagi 1000 value price untuk menampilkan harga by k
from products;

-- query mathematical func
select pi(); -- 3.141592653589793

select power(5, 2); -- perpangkatan 5 pangkat 2 = 25

select sin(10), cos(10), tan(10); -- 0.5440211108893698	-0.8390715290764524	0.6483608274590866

select id,
       name,
       power(quantity, 2) as power_quantity -- jumlah quantity di pangkatkan 2
from products;

-- cara add auto increment
create table admin(
    id serial not null, -- serial = tipe data int + auto increment
    first_name varchar(100),
    last_name varchar(100),
    primary key (id)
)

select * from admin

-- insert data with auto increment
insert into admin(first_name, last_name) -- without id cuz auto inrement
values('Rio', 'Achyar'),
      ('Res', 'Bob'),
      ('Big', 'Mo')

-- melihat data id terakhir
select currval(pg_get_serial_sequence('admin', 'id')); -- tampilkan currentvalue(ambil_serial_sequence('namatable', 'namacolumn'))

-- simple
select currval('admin_id_seq'); -- tampilkan currentvalue('namatable_namacolumn_squence')
-- namatable_namacolumn_squence untuk melihat itu lihat dengan \d admin di psql

-- membuat sequence
create sequence exam_seq;

-- menggunakan sequence
select nextval('exam_seq'); -- setiap di gunakan value nya bertambah terus

-- melihat data terakhir sequence
select currval('exam_seq');


-- buat auto increment sequence
create sequence admin_id_seq;

create table admin(
    id not null default nextval('admin_id_seq'), -- query/kode sebenarnya dari implementasi serial
    first_name varchar(100),
    last_name varchar(100),
    primary key (id)
)


-- query string function
select id, upper(name) as nama_kapital, length(name) as panjang_nama, upper(description) as desc_kapital
from products

-- date time func
select id, 
       extract(year from created_at) as year, 
       extract(month from created_at) as month
from products;


-- query flow control mirip if else
select id, category, -- pilih id & category
    case category -- category sebagai case
        when 'Makanan' then 'Enaknyooooo' -- ketika value yang ada lalu ubah dengan value baru
        when 'Minuman' then 'Segernyooooo' -- ketika value yang ada lalu ubah dengan value baru
        else 'Cuih' -- ketika value yang ada lalu ubah dengan value baru
    end as ucapin -- akhiri dengan alias ucapin
from products

-- flow control + operator perbandingan
select id, name, price,
    case
        when price <= 1000 then 'Murah'
        when price <= 10000 then 'Mahal'
        else 'Mahal Banget'
    end as indic
from products;

-- flow control + null check
select id, name,
    case
        when description is null then 'Kosong'
        else 'Ada'
    end as "Ada gak?"
from products


-- query aggregate function
select count(id) as "Total" from products; -- jumlah data

select avg(price) as "Jumlah Harga Rata Rata" from products; -- rata rata harga

select min(price) as "Harga Murah" from products; -- harga minimal

select max(price) as "Harga Mahal" from products; -- harga maximal


-- query group by
select category, -- pilih field category
    count(id) as "Total Products", 
    avg(price) as "Jumlah Harga Rata Rata",
    min(price) as "Harga Murah",
    max(price) as "Harga Mahal"
from products -- dari tabel products
group by category -- dengan grouping category 


-- query having clause
select category,
    count(id) as total
from products
group by category
having count(id) > 1; -- kalau per kategori produk nya tidak lebih dari 1 gak usah di tampilin


-- query add constraint
create table customer(
    id serial not null,
    email varchar(100) not null,
    first_name varchar(100) not null,
    last_name varchar(100) not null,
    primary key(id),
    constraint unique_email unique (email) -- email tidak boleh ada yang sama 1 sama lain
)

insert into customer(email, first_name, last_name)
values('riogiw@gmail.com', 'rio', 'achyar');

insert into customer(email, first_name, last_name)
values('riogiw@gmail.com', 'res', 'bob'); -- insert di tolak karna email sama


-- query hapus constraint dalam table
alter table customer
    drop constraint unique_email;

-- query tambah constraint ke field email
alter table customer
    add constraint unique_email unique (email)


drop table products;

create table products ( -- query membuat table beserta column/fieldnya
    id serial not null,
    name varchar(100) not null,
    description text,
    price int not null,
    quantity int not null default 0,
    created_at timestamp not null default current_timestamp,
    primary key (id),
    constraint price_check check (price >= 1000) -- constraint untuk check harga jika >= 1000 baru boleh di insert
);


insert into products(name, price, quantity)
values('Hihu', 1000, 10); -- masih bisa di insert karna >= 1000

insert into products(name, price, quantity)
values('Bob', 990, 10); -- gak bisa di insert karna < 1000

-- query untuk hapus check constraint di dalam table
alter table products
    drop constraint price_check;

-- query untuk menambah check constraint
alter table products
    add constraint price_check check (price >= 1000);
alter table products
    add constraint qty_check check (quantity >= 0);


-- create table yang fieldnya otomatis sudah dibuatin indexnya
create table sellers(
    id serial not null,
    name varchar(100) not null,
    email varchar(100) not null,
    primary key (id), -- otomatis dibuatin index
    constraint email_unique unique (email) -- juga otomatis dibuatin index
)

insert into sellers(name, email)
values('Rio achyar', 'rio@gmail.com'),
      ('Resbob', 'bob@gmail.com'),
      ('Bigmo', 'mo@gmail.com'),
      ('Coki', 'coi@gmail.com')

select * from sellers where id = 1; -- ini search menggunakan index
select * from sellers where id = 1 or email = 'bob@gmail.com'; -- ini bukan menggunakan index karna indexnya gak dibuat kombinasi tetapi 1 per 1


-- query membuat index ke dalam field
create index id_name_index on sellers (id, name); -- membuat index dengan kombinasi field id dan name

select * from sellers where id = 1 or name = 'Coki'; -- nah ini baru search dengn index tetapi kecepatan nya baru ngaruh kalo datanya udah banyak

-- query hapus index
drop index id_name_index;


-- query search func bawaan postgre
select * from products
where to_tsvector(name) @@ to_tsquery('syududu'); -- masih lambat juga karna gak bikin index


select cfgname from pg_ts_config; -- cek bahasa yang tersedia

-- query membuat index full text search menggunakn bahasa indonesia
create index index_name_products on products using gin (to_tsvector('indonesian', name));
create index index_desc_products on products using gin (to_tsvector('indonesian', description));

-- query hapus index full text search
drop index index_name_products;


-- query untuk full text search index
select * from products
where name @@ to_tsquery('gufron'); -- gausah pake to_tsvector() lagi

select * from products
where description @@ to_tsquery('ambal')

-- query denga operator
select * from products
where description @@ to_tsquery('!ambal') -- yang gak ada kata ambal nya

select * from products
where description @@ to_tsquery('''gerah banget''') -- gabungan 2 kata yang berdekatan


-- query membuat foreign key
create table wishlists(
    id serial not null,
    id_product int not null, -- pastikan tipe data nya sama dengan field reference
    description text,
    primary key (id),
    constraint fk_wishlist_product foreign key (id_product) references products (id) -- buat constraint untuk set foreign key id_product dari tabel products & field id
);

insert into wishlists(id_product, description)
values('2', 'nyiwit coy'),
      ('3', 'paan coy'),
      ('4', 'kagak coy')

delete from products where id = 1; -- gabisa di hapus/restrict karna id 1 di pake di tabel wishlist

-- query hapus constraint
alter table wishlists
    drop constraint fk_wishlist_product;

-- add constraint
alter table wishlists
    add constraint fk_wishlist_product foreign key (id_product) references products (id)


-- ubah behaviour
alter table wishlists
    add constraint fk_wishlist_product foreign key (id_product) references products (id)
    on delete cascade on update cascade -- data yang sedang di pake oleh foreign key bisa di hapus

-- query untuk join wislists dan producs
select * from wishlists
    join products on wishlists.id_product = products.id -- tampilkan data wishlist dan data product

-- query join untuk menampilkan beberapa field saja
select p.id,
       p.name,
       w.description
from wishlists as w
    join products as p on w.id_product = p.id;

-- query membuat fk customer id
alter table wishlists
    add column id_customer int;

alter table wishlists
    add constraint fk_customer_id foreign key (id_customer) references customer (id)
    on update cascade

insert into wishlists(id_product, description, id_customer)
values(6 , 'mantap coy', 1);

update wishlists
set id_customer = 1
where id in (2,3,4);

-- query join multiple table
select w.id,
       p.name,
       w.description,
       c.email
from wishlists as w
    join products as p on w.id_product = p.id
    join customer as c on w.id_customer = c.id;


-- query create table one to one
create table wallet(
    id serial not null,
    id_customer int not null,
    balance bigint not null,
        constraint unique_customer unique (id_customer), -- one to one, 1 wallet hanya boleh :
        constraint fk_customer_id foreign key (id_customer) references customer(id) -- dimiliki oleh 1 customer
)

insert into customer(email, first_name, last_name)
values('resbob@gmail.com', 'res', 'bob'),
      ('bigmo@gmail.com', 'big', 'mo');
select * from customer;

insert into wallet(id_customer, balance)
values(1, 350000),
      (5, 1000),
      (6, 1000000000);

select * from wallet;

select w.id,
       c.first_name,
       w.balance
from wallet as w
    join customer as c on w.id_customer = c.id;


-- query one to many relationship
create table category(
    id serial not null,
    name varchar(30) not null,
    primary key (id)
);

insert into category(name)
values('Makanan'),
      ('Minuman'),
      ('Lain-lain');

alter table products
    add column id_category int;

alter table products
    add constraint fk_category_id foreign key (id_category) references category(id)


select * from products;

update products
set id_category = 1
where id in(2,3)

update products
set id_category = 2
where id in(4,5)

update products
set id_category = 3
where id in(6)

select p.id,
       p.name,
       c.name
from products as p
    join category as c on c.id = p.id_category



-- query create many to many relationship
create table orders(
    id serial not null,
    total int not null,
    order_date timestamp not null default current_timestamp,
    primary key(id)
);

create table order_details(
    id_product int not null,
    id_order int not null,
    price int not null,
    quantity int not null,
    primary key (id_product, id_order)
);


alter table order_details
    add constraint fk_product_id foreign key (id_product) references products(id);

alter table order_details
    add constraint fk_order_id foreign key (id_order) references orders(id)

insert into orders(total)
values(1000),
      (1000000),
      (10000000);

select * from orders;
select * from products;

insert into order_details(id_product, id_order, price, quantity)
values(2, 1, 2000, 2),
      (3, 1, 4000, 3),
      (6, 1, 6000, 6);

insert into order_details(id_product, id_order, price, quantity)
values(3, 2, 27000, 2),
      (5, 2, 47000, 3),
      (4, 2, 67000, 6);

insert into order_details(id_product, id_order, price, quantity)
values(2, 3, 7000, 2),
      (6, 3, 7000, 3),
      (3, 3, 6000, 6);


select * from orders as o
    join order_details as od on od.id_order = o.id
    join products as p on od.id_product = p.id
where o.id = 1;

--- query inner join 
insert into products(id, name, price, quantity)
values('7', 'bob', 10000, 2);

select * from category as c -- products yang tidak mengandung id_category tidak di tampikan
    inner join products as p on p.id_category = c.id


-- query left join
insert into category(name)
values('cungpret');

select * from category as c -- semua data category di tampilkan dan table join yang tidak mengandung data relasi kategori gak di tampilin
    left join products as p on p.id_category = c.id

-- query right join
select * from category as c -- semua data products di tampilkan tetapi jika ada data products yang gak mengandung data relasi akan di NULL kan
    right join products as p on p.id_category = c.id

-- query full join
select * from category as c -- semua data di kedua tabel akan di tampilkan tetapi jika tidak ada relasi satu sama lain akan di null kan
    full join products as p on p.id_category = c.id


-- query subqueries where clause
select * from products
where price > (select avg(price) from products); -- hitung dulu rata rata harganya() lalu bandingin dengan operator perbandingan lebih dari >


-- queries subqueries from clause
select max(price) as "Harga Tinggi"
from (select p.price as price
        from category as c
            join products as p on p.id_category = c.id) as contoh; -- filter product yang harga paling tinggi dan memiliki relasi data category



-- query set operator
create table guestbooks(
    id serial not null,
    email varchar(100) not null ,
    title varchar(100) not null,
    content text,
    primary key(id)
);

insert into guestbooks(email, title, content)
values('bob1@gmail.com', 'maafin resbob', ''),
      ('bob2@gmail.com', 'cilok enak', 'bumbu kacang diaduk'),
      ('bigmo@gmail.com', 'nonton kdm', 'petualangan kdm nolong sunda'),
      ('bigmo@gmail.com', 'samsu', '');

select * from guestbooks;

-- query union
select distinct email from customer
union
select distinct email from guestbooks; -- hapus duplikat email di kedua tabel lalu tampilkan semua email yang sudah tidak duplikat

-- query union all
select distinct email from customer
union all
select distinct email from guestbooks; -- tampilkan semua data email di kedua table sekalipun data nya duplikat


select email, count(email)
from (select distinct email from customer
union all
select distinct email from guestbooks) as contoh
group by email; -- menghitung berapa kali 1 email muncul/duplikat


-- query intersect
select distinct email from customer
intersect
select distinct email from guestbooks; -- tampilkan data email yang data nya hanya ada di kedua table


-- query except
select distinct email from customer
except
select distinct email from guestbooks; -- tampilkan data email customer yang tidak ada/tidak pernah ada di table guestbooks


--- query transaction
start transaction ; -- memulai transaction

insert into guestbooks(email, title, content)
values('resbob@gmail.com', 'maafin resbob', 'transaction 1');
insert into guestbooks(email, title, content)
values('resbob@gmail.com', 'maafin resbob', 'transaction 2');
insert into guestbooks(email, title, content)
values('resbob@gmail.com', 'maafin resbob', 'transaction 3');
insert into guestbooks(email, title, content)
values('resbob@gmail.com', 'maafin resbob', 'transaction 4');

select * from guestbooks;

rollback; -- kalo mau batalin semue query di dalam transaction
commit; -- kalo mau menyimpan permanen ke db


select * from products;
-- query locking
start transaction;

update products
set description = 'maafin resbob'
where id = 7;

-- jika user lain melakukan perubahan data tapi trasancation ini belum di commit/rollback, user lain tidak bisa melakukan perubahan data
-- contoh di psql : belajar=# update products set quantity = 1 where id = 7; belum akan di eksekusi

commit;

-- belajar=# update products set quantity = 1 where id = 7;
-- UPDATE 1
-- belajar=#
-- setelah commit baru di eksekusi


-- query locking record manual
start transaction;

select * from products where id = 7 for update; -- lock record agar tidak bisa di ubah user lain
-- user lain masih bisa update data record yang lain selain id 7/yang di lock record manual

rollback;


-- query lihat schema saat ini
select current_schema();

show search_path;

-- query membuat schema baru
create schema contoh;

drop schema contoh;


-- query pindah schema
set search_path to contoh;
show search_path;
select current_schema;


-- query manual membuat dan ddl di schema lain
create table contoh.products(
    id serial not null,
    name varchar(100) not null,
    description text,
    price int not null,
    quantity int not null default 0,
    created_at timestamp not null default current_timestamp,
    primary key (id),
    constraint price_check check (price >= 1000)
);


drop table contoh.prodcuts;

select * from contoh.products;

insert into contoh.products(name, price, quantity)
values('resbob1',10000,  10),
      ('resbob2', 20000, 20),
      ('resbob3', 30000, 30);

-- query user management
create role rio; -- membuat role
create role achyar; -- membuat role

drop role rio;
drop role achyar;

-- add option
alter role rio login password 'achyar'; -- boleh login
alter role achyar login password 'rio'; -- boleh login

-- query grant access/kasih hak akses ke role
grant insert, update, delete, select on all tables in schema public to rio; -- kasih hak akses input, ubah, hapus, pilih ke semua tabel di public schema kepada role rio

grant insert, update, delete, select on customer to achyar; -- kasih hak akses input, ubah, hapus, pilih ke tabel customer kepada role achyar

revoke insert, update, delete, select on customer from achyar; -- hapus hak akses input, ubah, hapus, pilih ke tabel customer dari role achyar



-- query buat db baru untuk restore db
create database belajar_restore;

-- sesudah di restore
select * from products;
