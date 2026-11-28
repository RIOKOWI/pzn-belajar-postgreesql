-- Active: 1795849637259@@127.0.0.1@5432@postgres
select datname from pg_database; -- melihat semua database yang ada

create database nama_database; -- query membuat database

drop database nama_database; -- query drop database

\c nama_database; -- khusus untuk psql untuk menggunakan database, tidak ada query untuk use database di postgree

