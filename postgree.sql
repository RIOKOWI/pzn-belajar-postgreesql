-- Active: 1795849637259@@127.0.0.1@5432@belajar
select datname from pg_database; -- melihat semua database yang ada

create database belajar; -- query membuat database

drop database nama_database; -- query drop database

\c nama_database; -- khusus untuk psql untuk menggunakan database, tidak ada query untuk use database di postgree

select * from pg_tables where schemaname='public'; -- query untuk melihat semua table yang ada/public di database yang di gunakan

create table barang ( -- query membuat table dan field columnya
    kode int,
    name varchar(100),
    harga int,
    jumlah int
);