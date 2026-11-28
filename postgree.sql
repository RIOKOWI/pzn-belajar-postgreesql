-- Active: 1795849637259@@127.0.0.1@5432@belajar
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