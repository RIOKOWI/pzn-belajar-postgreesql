-- Active: 1795849637259@@127.0.0.1@5432@belajar_restore
# PostgreSQL Database
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM)

# Pengenalan Database Management System
## Pengenalan Database Management System
- DBMS adalah aplikasi yang digunakan untuk me-manage data
- Tanpa menggunakan DBMS, untuk me-manage data, seperti data produk, data customer, data penjualan, kita harus simpan dalam bentuk file (misal seperti ketika menggunakan Excel)
- DBMS biasanya berjalan sebagai aplikasi server yang digunakan untuk me-manage data, kita hanya tinggal memberi perintah ke DBMS untuk melakukan proses manajemen datanya, seperti menambah, mengubah, menghapus atau mengambil data
- Contoh DBMS yang populer seperti MySQL, PostgreSQL, MongoDB, Oracle, dan lain-lain

## Pengenalan Relational Database
- Ada banyak sekali jenis-jenis DBMS, seperti Relational Database, Document Database, Key-Value Database, dan lain-lain
- Namun yang masih populer dan kebanyakan orang gunakan adalah relational database
- Relational database cukup mudah dimengerti dan dipelajari karena kita sudah terbiasa menyimpan data dalam bentuk tabular (tabel) seperti di Microsoft Excel atau di Google Doc Spreadsheet
- Selain itu relational database memiliki perintah standard menggunakan SQL, sehingga kita mudah ketika ingin berganti-ganti aplikasi database (seperti MySQL, Oracle, PostgreSQL dan lain-lain)

## Cara Kerja DBMS
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.gad64b59e1e_0_4#slide=id.gad64b59e1e_0_4](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.gad64b59e1e_0_4#slide=id.gad64b59e1e_0_4)

## Database Client
- Database client adalah aplikasi yang digunakan untuk berkomunikasi dengan DBMS
- Biasanya DBMS sudah menyediakan database client sederhana yang bisa kita gunakan untuk berkomunikasi dengan DBMS agar lebih mudah
- Atau kita bisa membuat aplikasi untuk berkomunikasi dengan DBMS, misal membuat aplikasi database client menggunakan Java, PHP atau bahasa pemrograman lainnya

## Database File
- Mayoritas DBMS menyimpan datanya di file, walaupun ada beberapa database yang hanya menyimpan datanya di memory (RAM)
- Namun jangan berpikir file database yang disimpan berupa file seperti Excel atau CSV (Comma Separated Value), tapi jauh lebih kompleks
- Database File akan di optimasi oleh DBMS agar mempermudah DBMS dalam manajemen datanya, seperti insert, update, delete dan select
- Tiap DBMS biasanya memiliki cara masing-masing mengelola Database File nya, dan kita tidak perlu harus tau, karena yang kita perlu tahu hanya cara berkomunikasi ke DBMS

## SQL
- Structured Query Language
- Merupakan bahasa yang digunakan untuk mengirim perintah ke DBMS
- SQL adalah bahasa yang mudah karena hanya berisi instruksi untuk menyimpan, mengubah, menghapus atau mengambil data melalui DBMS
- Secara garis besar, semua perintah SQL di Relational Database itu hampir sama, namun biasanya tiap DBMS ada improvement yang membedakan hal-hal kecil dalam perintah SQL, namun secara garis besar perintahnya tetap sama


# Pengenalan PostgreSQL
## PostgreSQL
- PostgreSQL adalah DBMS Relational OpenSource yang sangat populer, terutama di perusahaan enterprise
- Tidak hanya OpenSource, PostgreSQL juga gratis untuk digunakan
- Proyek PostgreSQL dimulai sejak tahun 1986, dibawah arahan Professor Michael Stonebreaker di Universitas California, Berkeley
- PostgreSQL sangat populer sekali dikalangan perusahaan Enterprise
- [https://www.postgresql.org/](https://www.postgresql.org/)

## Kenapa Belajar PostgreSQL?
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.gac9afe3d86_0_346#slide=id.gac9afe3d86_0_346](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.gac9afe3d86_0_346#slide=id.gac9afe3d86_0_346)

## PostgreSQL vs MySQL
- MySQL sampai sekarang menjadi salah satu DBMS OpenSource yang paling populer di dunia
- Namun, banyak perusahaan besar yang menggunakan database PostgreSQL, hal ini dikarenakan PostgreSQL memiliki fitur yang lebih kaya dibandingkan MySQL
- MySQL fokus pada performa dan kecepatan, oleh karena itu fitur nya tidak sebanyak di PostgreSQL


# Database
## Database
- Database adalah tempat kita menyimpan table di PostgreSQL
- Jika kita misalkan table di PostgreSQL adalah sebuah file, maka database adalah folder nya, dimana kita bisa menyimpan banyak table di sebuah database
- Biasanya pembuatan kita akan membuat satu database untuk satu jenis aplikasi, walaupun satu aplikasi bisa menggunakan lebih dari satu database, namun lumrahnya, satu aplikasi akan menggunakan satu database

## DBMS
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.gad64b59e1e_0_92#slide=id.gad64b59e1e_0_92](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.gad64b59e1e_0_92#slide=id.gad64b59e1e_0_92)

## Menggunakan PostgreSQL Client
```sql
psql --host=localhost --port=5432 --dbname=postgres --username=cungpret --password
```

## Melihat Semua Database di PostgreSQL
```sql
\l -- command untuk psql
-- atau
select datname from pg_database;
```

## Membuat Database
```sql
create database nama_database;
```

## Menghapus Database
```sql
drop database nama_database;
```

## Menggunakan Database
```sql
\c namadatabase
```

---

# Tipe Data
## Tipe Data
- Saat kita membuat tabel di Excel, kita bisa menentukan tipe data apa yang kita masukkan ke tiap kolom di Excel
- Di PostgreSQL, kita juga bisa menentukan tipe data tiap kolom yang kita buat di sebuah tabel
- Ada banyak sekali tipe data yang tersedia di PostgreSQL, dari yang sederhana, sampai yang kompleks.
- Biasanya kita akan menggunakan tipe data sesuai dengan kebutuhan kolom yang perlu kita buat


| ID (Number) | Nama (Text) | Harga (Number) | Jumlah (Number) |
|-------------|------------|---------------|-----------------|
| 1           | Apel       | 5000          | 100             |
| 2           | Jeruk      | 2000          | 200             |
| 3           | Semangka   | 10000         | 50              |
| ...           | ...   | ...         | ...              |

---

# Tipe Data Number
## Tipe Data Number
- Secara garis besar, tipe data number di PostgreSQL ada dua jenis;
- Integer, atau tipe number bilangan bulat
- Floating Point, atau tipe data number pecahan

## Tipe Data Number
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.gad64b59e1e_0_187#slide=id.gad64b59e1e_0_187](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.gad64b59e1e_0_187#slide=id.gad64b59e1e_0_187)

## DECIMAL / NUMERIC
- Selain Integer dan Floating Point, di PostgreSQL terdapat tipe data DECIMAL / NUMERIC
- Ini tipe data number khusus yang bisa ditentukan jumlah precision dan scale nya

| NUMERIC       | Min      | Max     |
|---------------|----------|---------|
| NUMERIC(5, 2) | -999.99  | 999.99  |
| NUMERIC(5, 0) | -99999   | 99999   |
| NUMERIC(3, 1) | -99.9    | 99.9    |
| NUMERIC(3)    | -999     | 999     |


---

# Tipe Data String
## Tipe Data String
- Selain number, biasanya kita sering menyimpan data di dalam tabel dalam bentuk tulisan
- Tipe data ini namanya tipe data String atau Text
- Ada banyak tipe data String di PostgreSQL

## CHAR dan VARCHAR
- Pertama tipe data String di PostgreSQL adalah CHAR dan VARCHAR
- Kita bisa menentukan jumlah panjang maksimal karakter yang bisa ditampung oleh CHAR dan VARCHAR dengan menggunakan kurung buka lalu masukan jumlah maksimal karakter dan diakhiri kurung tutup
- Misal, CHAR(10) atau VARCHAR(10) artinya tipe data String dengan maksimal jumlah karakternya adalah 10 karakter
- Maksimum ukuran CHAR atau VARCHAR adalah 65535 karakter

## Perbedaan CHAR dan VARCHAR
- [https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.gad64b59e1e_0_243#slide=id.gad64b59e1e_0_243](https://docs.google.com/presentation/d/
1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.gad64b59e1e_0_243#slide=id.gad64b59e1e_0_243)
- kalo data kecil gunakan VARCHAR() kalo data besar gunakan CHAR()


## TEXT
- Selain CHAR dan VARCHAR, tipe data String yang lainnya adalah TEXT
- Berbeda dengan CHAR dan VARCHAR yang kita bisa tentukan panjang maksimum nya, TEXT tidak memiliki maksimum  panjang nya

---

# Tipe Data Date dan Time
## Tipe Data Date dan Time
- Selain tipe data Number dan String, biasanya kadang kita sering menyimpan data waktu atau tanggal
- Sebenarnya bisa kita gunakan String untuk menyimpan data waktu atau tanggal, namun itu tidak direkomendasikan, karena akan menyulitkan kita ketika nanti butuh melakukan manipulasi waktu atau tanggal di PostgreSQL

## Jenis-Jenis Tipe Data Date dan Time
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.gad64b59e1e_0_270#slide=id.gad64b59e1e_0_270](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.gad64b59e1e_0_270#slide=id.gad64b59e1e_0_270)

## Format Tipe Data Date dan Time
- Format penulisan tipe data waktu, bisa menggunakan format 
- Timestamp : YYYY-MM-dd HH:mm:ss
- Date : YYYY-MM-dd
- Time : HH:mm:ss

---

# Tipe Data Boolean
## Tipe Data Boolean
- BOOLEAN adalah tipe data kebenaran, yang artinya datanya hanya ada dua jenis, benar atau salah
- Benar direpresentasikan dengan data TRUE, sedangkan salah direpresentasikan dengan data FALSE

--- 

# Tipe Data Enum
## Tipe Data Enum
- Saat membuat kolom, kadang ada jenis tipe data Text, namun isi datanya sudah fix, misal Jenis Kelamin, Kategori, dan sejenisnya
- Kasus seperti itu bisa menggunakan tipe data Enum
- Tipe data Enum harus dibuat terlebih dahulu, dan ditentukan Value yang diperbolehkan

## Membuat Tipe Data Enum
- Untuk membuat tipe data enum, kita bisa menggunakan perintah :
```sql
CREATE TYPE NAMA_ENUM AS ENUM ('VALUE1', 'VALUE2', 'VALUE3');
```

---

# Tipe Data Lainnya
## Dan Lain-Lain
- Sebenarnya masih banyak jenis tipe data yang lain yang didukung oleh PostgreSQL, namun itu bisa kita pelajari jika memang ada kebutuhan spesifik
- Seperti misal tipe data binary, json, xml dan lain-lain
- [https://www.postgresql.org/docs/current/datatype.html](https://www.postgresql.org/docs/current/datatype.html)

---

# Table
## Table
- Data biasanya disimpan di dalam tabel di PostgreSQL
- Tiap tabel biasanya menyimpan satu jenis data, misal ketika kita membuat aplikasi toko online, kita akan membuat tabel barang, tabel pelanggan, tabel penjual, dan lain-lain
- Sebelum kita bisa memasukkan data ke tabel, kita wajib terlebih dahulu membuat tabelnya terlebih dahulu
- Dan tiap tabel yang kita buat, wajib ditentukan kolom-kolom nya, dan tipe data tiap kolom nya
- Kita juga bisa mengubah tabel yang sudah terlanjur dibuat, seperti menambah kolom baru, mengubah kolom yang sudah ada, atau menghapus kolom

## Melihat Table
```sql
\dt -- khusus psql
select * from pg_tables where schemaname='public'; -- query untuk melihat semua table yang ada/public di database yang di gunakan
```

## Membuat Table
```sql
create table barang ( -- query membuat table dan field columnya
    kode int,
    name varchar(100),
    harga int,
    jumlah int
);
```

## Melihat Struktur Table
```sql
\d nama_tabel -- khusus psql
```

## Mengubah Table
```sql
alter table barang -- query ubah isi table barang
    add column qty int, -- menambah column baru
    drop column name; -- hapus column yang sudah ada
    
alter table barang -- rename column harus pisah dengan query yang lain
    RENAME column harga to price -- ubah nama column
```

## Null Value
- Null adalah nilai ketika kita tidak mengisi data ke dalam kolom
- Secara default, saat kita membuat kolom, kolom tersebut bisa bernilai NULL, jika kita tidak ingin menerima nilai NULL, kita bisa menambahkan NOT NULL ketika pembuatan kolom nya

## Default Value
- Saat kita menyimpan data ke dalam tabel, lalu kita hanya menyimpan beberapa kolom (tidak semuanya), kolom yang tidak kita beri nilai secara default nilainya adalah NULL
- Jika kita ingin mengubah default value nya, kita bisa menambahkan perintah DEFAULT NILAI ketika pembuatan kolom nya
- Khusus tipe data DATETIME atau TIMESTAMP, jika kita ingin menggunakan default value dengan nilai waktu saat ini, kita bisa gunakan kata kunci CURRENT_TIMESTAMP

## Membuat Ulang Table
```sql
TRUNCATE nama_tabel;
```

## Menghapus Table
```sql
DROP TABLE nama_tabel;
```

---

# Insert Data
## Insert Data
- Sebelum kita meng memasukkan data kedalam tabel, tabel harus dibuat terlebih dahulu
- Kita bisa menyebutkan kolom mana yang ingin kita isi, jika kita tidak menyebutkan kolom nya, artinya kolom tersebut tidak akan kita isi, dan secara otomatis kolom yang tidak kita isi, nilainya akan NULL, kecuali memiliki DEFAULT VALUE
- Untuk memasukkan data kedalam tabel, kita bisa menggunakan perintah SQL yang bernama INSERT

## Membuat Tabel Produk
```sql
create table products ( -- query membuat table beserta column/fieldnya
    id varchar(10) not null,
    name varchar(100) not null,
    description text,
    price int not null,
    quantity int not null default 0,
    created_at timestamp not null default current_timestamp
);
```

## Memasukkan Data
```sql
-- query memasukan data ke dalam field di table products
insert into products(id, name, price, quantity) -- tanpa field description & default timestamp
values('1', 'Hihu', 10000, 10);

insert into products(id, name, description, price, quantity) -- pake description
values('2', 'Siwit', 'ambal', 1000, 100);
```

## Memasukkan Beberapa Data Sekaligus
```sql
insert into products(id, name, description, price, quantity)
-- query memasukan banyak data sekaligus
values('3', 'dongle', '*****', 100000, 10),
      ('4', 'gufron', 'inama', 1000000000, 1),
      ('5', 'syududu', 'keprok', 10000, 5)
```

---

# Select Data
## Select Data
- Untuk mengambil data di tabel, kita bisa menggunakan SQL dengan kata kunci SELECT
- SELECT bisa digunakan untuk mengambil semua kolom yang ada di tabel, atau sebagian kolom saja
- Jika kita ingin mengambil semua kolom, kita bisa gunakan karakter * (bintang)
- Jika kita hanya ingin mengambil beberapa kolom saja, kita bisa sebutkan nama-nama kolom yang ingin kita ambil datanya

## Mengambil Data
```sql
select * from products; -- lihat semua data di dalam tabel products

select id, name, price, quantity from products; -- best practice jika data nya sudah banyak/mengambil data beberapa field yang hanya ingin kita lihat
```

---

# Primary Key
## Primary Key
- Saat kita membuat tabel, idealnya tiap tabel memiliki Primary Key
- Primary key adalah sebuah kolom yang kita tunjuk sebagai id dari tabel tersebut
- Primary key adalah identitas untuk tiap baris data di dalam tabel
- Primary key harus unik, tidak boleh ada data dengan primary key yang sama
- Kita bisa menunjuk kolom yang akan kita jadikan primary key

## Primary Key di Multiple Column
- Kita bisa membuat primary key dengan kombinasi beberapa kolom
- Namun disarankan untuk tetap menggunakan satu kolom ketika membuat primary key
- Kecuali ada kasus khusus, seperti membuat tabel yang berelasi MANY TO MANY (yang nanti akan kita bahas)

## Menambah Primary Key Ketika Membuat Tabel
```sql
create table products ( -- query membuat table beserta column/fieldnya
    id varchar(10) not null,
    name varchar(100) not null,
    description text,
    price int not null,
    quantity int not null default 0,
    created_at timestamp not null default current_timestamp,
    primary key(id) -- kasih primary key ke field id
);
```

## Menambah Primary Key di Tabel
```sql
alter table products
    add primary key (id) -- query untuk menambah primary key dalam field yang sudah ada(id)
```

---

# Where Clause
## Where Clause
- Saat mengambil data menggunakan perintah SQL SELECT, kadang kita ingin melakukan pencarian data
- Misal, kita ingin mengambil data barang yang harganya 1jt, atau mengambil data barang yang quantity nya 0 (stok nya kosong)
- Hal ini bisa kita lakukan dengan WHERE clause setelah perintah SELECT

## Mencari Data
```sql
select id, name, price, quantity -- ambil beberapa field
from products -- dari tabel products
where quantity = 5; -- dan tampilkan field dengan/punya quantity value nya 5
```

---

# Update Data
## Update Data
- Untuk mengubah data di tabel, kita bisa menggunakan perintah SQL UPDATE
- Saat menggunakan SQL UPDATE, kita harus memberi tahu data mana yang akan di update dengan WHERE clause
- Hati-hati ketika meng-update data di table, jika sampai WHERE clause nya salah, bisa-bisa kita malah meng-update seluruh data di tabel
- Untuk update, kita harus beritahu, kolom mana yang akan di update

## Menambah Kolom Kategori
```sql
create type product_category as enum ('Makanan', 'Minuman', 'Lain-lain'); -- membuat enum product_ctegory dengan 3 value

alter table products
    add column category product_category -- menambahkan colum category dengan tipe data enum(product_category) yang baru saja kita buat
```

## Mengubah Satu Kolom
```sql
-- query update data products 1 kolom
update products -- update data di dalam tabel product
set category = 'Makanan' -- ubah nilai field category menjadi Makanan
where id = '1'; -- pada data dengan id 1
```

## Mengubah Beberapa Kolom
```sql
-- update data products lebih dari 1 field
update products
set category = 'Minuman', -- update data dari field category
    description = 'Segaaaaaaaarrrrrr' -- dan data dari field description
where id = '2'; -- pada id 2
```

## Mengubah Dengan Value di Kolom
```sql
-- update data dengan value di field
update products
set price = price + 80000 -- ubah data harga awal + value baru
where id = '3' -- pada id 3
```

---

# Delete Data
## Delete Data
- Setelah kita tahu cara menambah, mengubah dan mengambil data di tabel, terakhir yang perlu kita ketahui adalah menghapus data di table
- Untuk menghapus data di table, kita bisa menggunakan perintah SQL DELETE
- Perintah SQL DELETE sama seperti UPDATE, kita perlu memberi tahu data mana yang akan di hapus dengan WHERE clause
- Dan hati-hati, jangan sampai salah menentukan WHERE clause, karena jika salah, bisa-bisa kita akan menghapus seluruh data di table

## Menghapus Data
```sql
-- query delete data products
delete -- query hapus data
from products -- dari tabel products
where id = '3'; -- id yang 3
```


# Alias
## Alias
- PostgreSQL memiliki fitur untuk melakukan alias untuk kolom dan tabel
- Alias berguna jika kita ingin mengubah nama kolom atau nama tabel ketika melakukan SELECT data
- Mungkin saat ini alias untuk tabel tidak terlalu terlihat gunanya, tapi nanti ketika kita telah mempelajari tentang JOIN, maka fitur alias untuk tabel sangat berguna sekali

## Alias untuk Kolom
```sql
-- query alias untuk field
select id as code, -- id menjadi alias code
       name as "Nama Barang", -- name menjadi Nama Barang, gunakan "" jika ingin alias lebih dari 1 kata
       price as "Harga Barang" -- price menjadi Harga Barang, gunakan "" jika ingin alias lebih dari 1 kata
from products; -- dari tabel products
```

## Alias untuk Tabel
```sql
-- query alias untuk tabel
select p.id as code, -- id menjadi alias code
       p.name as "Nama Barang", -- name menjadi Nama Barang, gunakan "" jika ingin alias lebih dari 1 kata
       p.price as "Harga Barang" -- price menjadi Harga Barang, gunakan "" jika ingin alias lebih dari 1 kata
from products as p; -- dari tabel products alias p
-- berguna untuk join table nantinya
```

---

# Where Operator
## Where Operator
- Sebelumnya di materi where clause kita sudah menggunakan operator = (sama dengan)
- Sebenarnya sangat banyak sekali operator yang bisa kita gunakan ketika menggunakan where clause
- Sekarang kita akan bahas satu per satu

## Operator Perbandingan
| Operator   | Keterangan                   |
| ---------- | ---------------------------- |
| =          | Sama dengan                  |
| <> atau != | Tidak sama dengan            |
| <          | Kurang dari                  |
| <=         | Kurang dari atau sama dengan |
| >          | Lebih dari                   |
| >=         | Lebih dari atau sama dengan  |

## Mencari Data dengan Operator Perbandingan
```sql

-- query menampilkan data lebih dari
select * from products
where price > 10000; --  tampilkan semua data yang harganya lebih dari 10000

select * from products
where category != 'Lain-lain'; --  tampilkan semua data yang category nya bukan 'Lain-lain'
```

## AND dan OR Operator
- Kadang kita ingin mencari data dengan beberapa gabungan kondisi, kita bisa menggunakan operator AND dan OR
- AND dan OR digunakan untuk menggabungkan beberapa dua operator


## Hasil Operator AND 
| Hasil Operator 1 | Operator | Hasil Operator 2 | Hasil Akhir |
| ---------------- | -------- | ---------------- | ----------- |
| Benar            | AND      | Benar            | Benar       |
| Salah            | AND      | Benar            | Salah       |
| Benar            | AND      | Salah            | Salah       |
| Salah            | AND      | Salah            | Salah       |

## Mencari Data dengan Operator AND
```sql
-- query oparator AND
select * from products
where price >= 10000
and category != 'Lain-lain';
-- jika salah satu value nya false, data nya tidak akan tampil
```

## Hasil Operator OR 
| Hasil Operator 1 | Operator | Hasil Operator 2 | Hasil Akhir |
| ---------------- | -------- | ---------------- | ----------- |
| Benar            | OR       | Benar            | Benar       |
| Salah            | OR       | Benar            | Benar       |
| Benar            | OR       | Salah            | Benar       |
| Salah            | OR       | Salah            | Salah       |

## Mencari Data dengan Operator OR
```sql
-- query operator OR
select * from products
where price > 1000
and category = 'Makanan'
-- jika salah satu value nya false, data nya tetap akan muncul, kecuali jika dua dua nya salah
```

## Prioritas dengan Kurung ()
```sql
-- priority()
select * from products
where category = 'Makanan' or (quantity >= 5 and price >= 5000) -- prioritas yang di dalam kurung() dulu lalu compare dengan di luar kurung() lalu tampilkan datanya
```

## LIKE Operator
- LIKE operator adalah operator yang bisa kita gunakan untuk mencari sebagian data dalam String
- Ini cocok sekali ketika kita hanya ingin mencari sebagian kata dalam String
- Namun perlu diingat, operasi LIKE itu sangat lambat, oleh karena itu, tidak disarankan jika datanya sudah terlalu besar di tabel
- Operasi LIKE case sensitive, jadi huruf besar dan kecil juga berpengaruh, jika kita ingin tidak case sensitive, bisa menggunakan ILIKE


## Hasil Operator LIKE
| LIKE Operator | Hasil                   |
| ------------- | ----------------------- |
| LIKE 'b%'     | String dengan awalan b  |
| LIKE '%a'     | String dengan akhiran a |
| LIKE '%eko%'  | String berisi eko       |
| NOT LIKE      | Tidak LIKE              |

## Mencari Menggunakan LIKE Operator
```sql
-- query ilike
select * from products
where name ilike '%u%'; -- tampilkan semua data(incase sensitive) yang mengandung huruf u 
```

## NULL Operator
- Untuk mencari data yang berisi NULL, kita tidak bisa menggunakan operator perbandingan = NULL.
- Ada operator khusus untuk mencari data NULL, yaitu menggunakan NULL operator
- IS NULL, artinya mencari yang NULL
- IS NOT NULL, artinya mencari yang tidak NULL

## Mencari Menggunakan NULL Operator
```sql
-- query null operator
select * from products
where description is not null
and category is null -- query untuk menampilkan semua data dengan description yang ada isinya & category yang gak ada isinya
```

## BETWEEN Operator
- Kadang kita ingin mencari data yang >= dan <= secara sekaligus
- Misal kita ingin mencari products yang harganya antara 10000 sampai 20000
- Untuk melakukan ini, kita bisa menggunakan WHERE price >= 10000 AND price <= 20000
- Namun ada operator BETWEEN yang bisa kita gunakan agar lebih sederhana
- Untuk kebalikannya, kita bisa gunakan NOT BETWEEN

## Mencari Menggunakan BETWEEN Operator
```sql
-- query between
select * from products
where price between 500 and 15000 -- menampilkan semua data dengan harga di antara 500 dan 15000
-- where price not between 500 and 15000 -- menampilkan semua data dengan harga bukan di antara 500 dan 15000
```

## IN Operator
- Operator IN adalah operator untuk melakukan pencarian sebuah kolom dengan beberapa nilai.
- Misal kita ingin mencari products dengan category Makanan atau Minuman, maka kita bisa menggunakan operator IN
- Untuk kebalikannya, kita bisa menggunakan NOT IN

## Mencari Menggunakan IN Operator
```sql
-- query IN sama seperti OR
select * from products
where category in('Makanan', 'Minuman'); -- tampilkan semua data dengan kategori Makanan & Minuman. jika mau menambaha kondisi tambahkan lagi saja kondisi di dalam kurung 
```

---

# Order By Clause
## Order By Clause
- Untuk mengurutkan data ketika kita menggunakan perintah SQL SELECT, kita bisa menambahkan ORDER BY clause
- ORDER BY clause digunakan untuk mengurutkan data berdasarkan kolom yang dipilih, dan jenis urutan (ASC atau DESC)
- Kita juga bisa mengurutkan tidak hanya terhadap satu kolom, tapi beberapa kolom

## Mengurutkan Data
```sql
-- order by clause
select * from products
order by price asc, id desc -- tmpilkan products dari harga yang paling murah dengan id yang paling baru
```

---

# Limit Clause
## Limit Clause
- Mengambil seluruh data di tabel bukanlah pilihan bijak, apalagi jika datanya sudah banyak sekali
- Kita bisa membatasi jumlah data yang diambil dalam SQL SELECT dengan LIMIT clause
- Selain membatasi jumlah data, kita juga bisa meng-skip sejumlah data yang tidak ingin kita lihat
- LIMIT biasanya digunakan saat melakukan paging di aplikasi kita, dengan kombinasi OFFSET

## Membatasi Hasil Query
```sql
-- query limit clause
select * from products
where price > 5000
order by price asc
limit 2;
-- tampilkan 2 data terbaru dengan harga lebih dari 5000 saja
```

## Skip Hasil Query
```sql
-- query limit + offset
select * from products
where price > 0
order by price asc
limit 2 offset 2;
-- skip 2 data pertama & tampilkan 2 data selanjutnya dengan harga lebih dari 0 saja
```

---

# Select Distinct Data
## Select Distinct Data
- Saat melakukan query dengan SELECT, kadang kita mendapatkan data yang duplikat
- Misal kita ingin melihat semua kategori di tabel products, maka otomatis hasil query SELECT akan duplikat, karena banyak sekali produk dengan kategori yang sama
- Jika kita ingin menghilangkan data-data duplikat tersebut , kita bisa menggunakan SELECT dengan tambahan DISTINCT sebelum nama kolom nya

## Menghilangkan Data Duplikat
```sql
-- query select distinct
select distinct category from products; -- query untuk memfilter duplikat data
```
---

# Numeric Function
## Numeric Function
- PostgreSQL memiliki banyak sekali fitur untuk manipulasi data angka
- Hal ini memudahkan kita untuk memanipulasi data angka
- Secara garis besar, fitur ini dibagi menjadi dua, Arithmetic Operator dan Mathematical Function

## Arithmetic Operator
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.gb0610ef87c_0_0#slide=id.gb0610ef87c_0_0](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.gb0610ef87c_0_0#slide=id.gb0610ef87c_0_0)


## Menggunakan Arithmetic Operator
```sql
-- query operator aritmathic
select 10 + 10 as hasil; -- contoh

select id,
       name,
       price / 1000 as price_in_k -- bagi 1000 value price untuk menampilkan harga by k
from products;
```

## Mathematical Function
- Selain arithmetic operator, ada juga mathematical function
- Ini adalah kumpulan function yang terdapat di PostgreSQL yang bisa kita gunakan sebagai fungsi-fungsi matematika
- Ada banyak sekali, dan tidak bisa kita bahas semua
- [https://www.postgresql.org/docs/15/functions-math.html](https://www.postgresql.org/docs/15/functions-math.html)

## Menggunakan Mathematical Function
```sql
-- query mathematical func
select pi(); -- 3.141592653589793

select power(5, 2); -- perpangkatan 5 pangkat 2 = 25

select sin(10), cos(10), tan(10); -- 0.5440211108893698	-0.8390715290764524	0.6483608274590866

select id,
       name,
       power(quantity, 2) as power_quantity -- jumlah quantity di pangkatkan 2
from products;
```

---

# Auto Increment
## Auto Increment
- Kadang kita butuh angka yang berurut untuk membuat primary key, misal 1, 2, 3, dan seterusnya.
- Untuk melakukan hal ini secara manual bukanlah hal bijak, apalagi jika aplikasi yang kita buat diakses oleh banyak orang secara bersamaan
- PostgreSQL memiliki tipe data Number bernama SERIAL, fitur ini bisa kita gunakan untuk membuat function yang akan otomatis mengembalikan nilai yang selalu naik ketika dipanggil
- Dengan menggunakan SERIAL, kita tidak perlu lalu memasukkan data primary key secara manual, secara otomatis nilai primary key akan naik

## Membuat Tabel dengan Auto Increment
```sql
-- cara add auto increment
create table admin(
    id serial not null, -- serial = tipe data int + auto increment
    first_name varchar(100),
    last_name varchar(100),
    primary key (id)
)
```

## Memasukkan Data Tanpa Id
```sql
-- insert data with auto increment
insert into admin(first_name, last_name) -- without id cuz auto inrement
values('Rio', 'Achyar'),
      ('Res', 'Bob'),
      ('Big', 'Mo')
```

## Melihat Id Terakhir
```sql
-- melihat data id terakhir
select currval(pg_get_serial_sequence('admin', 'id')); -- tampilkan currentvalue(ambil_serial_sequence('namatable', 'namacolumn'))

-- simple
select currval('admin_id_seq'); -- tampilkan currentvalue('namatable_namacolumn_squence')
-- namatable_namacolumn_squence untuk melihat itu lihat dengan \d admin di psql
```

---

# Sequence
## Sequence
- Saat kita menggunakan tipe data SERIAL, sebenarnya dibelakangnya, PostgreSQL menggunakan Sequence
- Sequence adalah fitur dimana kita bisa membuat function auto increment
- Saat menggunakan tipe data SERIAL pada Primary Key, secara otomatis PostgreSQL akan membuat Sequence, dan memanggil function sequence nya sebagai default value untuk Primary Key nya

## Kode : Membuat Sequence
```sql
-- membuat sequence
create sequence exam_seq;

-- menggunakan sequence
select nextval('exam_seq'); -- setiap di gunakan value nya bertambah terus

-- melihat data terakhir sequence
select currval('exam_seq');
```

## Kode : Sequence dari Serial
```sql
-- buat auto increment sequence
create sequence admin_id_seq;

create table admin(
    id not null default nextval('admin_id_seq'), -- query/kode sebenarnya dari implementasi serial
    first_name varchar(100),
    last_name varchar(100),
    primary key (id)
)
```

## Melihat Semua Sequence
```
\ds
```

---

# String Function
## String Function
- Sama seperti number, di PostgreSQL juga banyak menyediakan function untuk tipe data String
- Ada banyak sekali function-function yang bisa kita gunakan
- [https://www.postgresql.org/docs/15/functions-string.html](https://www.postgresql.org/docs/15/functions-string.html)

## Menggunakan String Function
```sql
-- query string function
select id, upper(name) as nama_kapital, length(name) as panjang_nama, upper(description) as desc_kapital
from products
```

--- 

# Date and Time Functions
## Date and Time Functions
- PostgreSQL juga menyediakan banyak sekali function yang bisa kita gunakan untuk mengolah data tipe Date dan Time
- [https://www.postgresql.org/docs/15/functions-datetime.html](https://www.postgresql.org/docs/15/functions-datetime.html)

## Menambah Kolom Timestamp 
```sql
-- date time func
select id, 
       extract(year from created_at) as year, 
       extract(month from created_at) as month
from products;`
```

--- 

# Flow Control Function
## Flow Control Function
- PostgreSQL memiliki fitur flow control function
- Ini mirip IF ELSE di bahasa pemrograman
- Tapi ingat, fitur ini tidak se kompleks yang dimiliki bahasa pemrograman
- [https://www.postgresql.org/docs/current/functions-conditional.html](https://www.postgresql.org/docs/current/functions-conditional.html)

## Menggunakan Control Flow CASE 
```sql
-- query flow control mirip if else
select id, -- pilih id
    case category -- category sebagai case
        when 'Makanan' then 'Enaknyooooo' -- ketika value yang ada lalu ubah dengan value baru
        when 'Minuman' then 'Segernyooooo' -- ketika value yang ada lalu ubah dengan value baru
        else 'Cuih' -- ketika value yang ada lalu ubah dengan value baru
    end as ucapin -- akhiri dengan alias ucapin
from products
```

## Menggunakan Operator
```sql
-- flow control + operator perbandingan
select id, name, price,
    case
        when price <= 1000 then 'Murah'
        when price <= 10000 then 'Mahal'
        else 'Mahal Banget'
    end as indic
from products;
```

## Menggunakan Control Flow Check Null
```sql
-- flow control + null check
select id, name,
    case
        when description is null then 'Kosong'
        else 'Ada'
    end as "Ada gak?"
from products
```

---

# Aggregate Function
## Aggregate Function
- PostgreSQL mendukung function-function untuk melakukan aggregate
- Misal, kita ingin melihat harga paling mahal di tabel product, atau harga termurah, atau rata-rata harga produk, atau total jumlah data di tabel, dan lain-lain
- [https://www.postgresql.org/docs/current/functions-aggregate.html](https://www.postgresql.org/docs/current/functions-aggregate.html)

## Menggunakan Aggregate Function
```sql
-- query aggregate function
select count(id) as "Total" from products; -- jumlah data

select avg(price) as "Jumlah Harga Rata Rata" from products; -- rata rata harga

select min(price) as "Harga Murah" from products; -- harga minimal

select max(price) as "Harga Mahal" from products; -- harga maximal
```

---

# Grouping
## Grouping
- Kadang saat melakukan aggregate, kita ingin datanya di grouping berdasarkan kriteria tertentu
- Misal kita ingin melihat rata-rata harga product, tapi ingin per category
- Atau kita ingin melihat total semua product, tapi per category
- Hal ini bisa dilakukan di PostgreSQL dengan menggunakan GROUP BY clause
- GROUP BY clause ini hanya bisa digunakan jika kita menggunakan aggregate function

## Menggunakan GROUP BY
```sql
-- query group by
select category, -- pilih field category
    count(id) as "Total Products" -- hitung jumlah data cetgory per id, lalu ganti kolom menjadi Total Products
from products -- dari tabel products
group by category -- dengan grouping category 


-- query group by
select category, -- pilih field category
    count(id) as "Total Products", 
    avg(price) as "Jumlah Harga Rata Rata",
    min(price) as "Harga Murah",
    max(price) as "Harga Mahal"
from products -- dari tabel products
group by category -- dengan grouping category 
```

## HAVING Clause
- Kadang kita ingin melakukan filter terhadap data yang sudah kita grouping
- Misal kita ingin menampilkan rata-rata harga per kategori, tapi yang harganya diatas 10.000 misalnya
- Jika menggunakan WHERE di SELECT, hal ini tidak bisa dilakukan
- Untuk memfilter hasil aggregate function, kita harus menggunakan HAVING clause

## Menggunakan HAVING Clause
```sql
-- query having clause
select category,
    count(id) as total
from products
group by category
having count(id) > 1; -- kalau per kategori produk nya tidak lebih dari 1 gak usah di tampilin
```
---

# Constraint
## Constraint
- Unique constraint adalah constraint yang memastikan bahwa data kita tetap unique
- Jika kita mencoba memasukkan data yang duplikat, maka PostgreSQL akan menolak data tersebut

## Membuat Table dengan Unique Constraint
```sql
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
```

## Menambah/Menghapus Unique Constraint
```sql
-- query hapus constraint dalam table
alter table customer
    drop constraint unique_email;

-- query tambah constraint ke field email
alter table customer
    add constraint unique_email unique (email)
```

## Check Constraint
- Check constraint adalah constraint yang bisa kita tambahkan kondisi pengecekannya
- Ini cocok untuk mengecek data sebelum dimasukkan ke dalam database
- Misal kita ingin memastikan bahwa harga harus diatas 1000 misal
- Maka kita bisa menggunakan check constraint

## Membuat Table dengan Check Constraint
```sql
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
```

## Menambah/Menghapus Check Constraint
```sql
-- query untuk hapus check constraint di dalam table
alter table products
    drop constraint price_check;

-- query untuk menambah check constraint
alter table products
    add constraint price_check check (price >= 1000);
```

---


# Index
## Index
- Secara default, PostgreSQL akan menyimpan data di dalam disk seperti tabel biasanya
- Hal ini menyebabkan, ketika kita mencari data, maka PostgreSQL akan melakukan pencarian dari baris pertama sampai terakhir, yang artinya semakin banyak datanya, maka akan semakin lambat proses pencarian datanya
- Kita bisa ubah cara PostgreSQL menyimpan data pada kolom, agar mudah dicari, yaitu menggunakan Index
- Saat kita membuat index, PostgreSQL akan menyimpan data dalam struktur data B-Tree : [https://en.wikipedia.org/wiki/B-tree](https://en.wikipedia.org/wiki/B-tree)
- Tidak hanya akan mempermudah kita saat melakukan pencarian, index juga akan mempermudah kita ketika melakukan pengurutan menggunakan ORDER BY

## Cara Kerja Index
- Kita bisa membuat lebih dari satu index di table, dan setiap kita membuat index, kita bisa membuat index untuk beberapa kolom sekaligus
- Misal kita membuat index
(col1, col2, col3)
- Artinya kita punya kemampuan untuk mencari lebih menggunakan index untuk kombinasi query di (col1), (col1, col2) dan (col1, col2, col3)

## Efek Samping Membuat Index
- Index mungkin akan mempercepat untuk proses pencarian dan query data
- Namun, saat kita membuat index, artinya PostgreSQL akan melakukan proses update data di index tiap kali kita menambah, mengubah atau menghapus data di table
- Artinya Index membuat proses pencarian dan query lebih cepat, tapi memperlambat proses manipulasi data (insert, update dan delete)
- Oleh karena itu, kita harus bijak saat membuat index

## Tidak Perlu Index
- Saat kita membuat PRIMARY KEY dan UNIQUE constraint, kita tidak perlu menambahkan lagi index
- Hal ini dikarenakan PostgreSQL secara otomatis akan menambahkan index pada kolom PRIMARY KEY dan UNIQUE constraint

## Membuat Table
```sql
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
```

## Menambah/Menghapus Index
```sql
-- query membuat index ke dalam field
create index id_name_index on sellers (id, name); -- membuat index dengan kombinasi field id dan name

select * from sellers where id = 1 or name = 'Coki'; -- nah ini baru search dengn index tetapi kecepatan nya baru ngaruh kalo datanya udah banyak

-- query hapus index
drop index id_name_index;
```

*note: bijak dalam menggunakan index, semakin banyak index proses insert & update data semakin lambat

---


# Full-Text Search
## Masalah dengan LIKE operator
- Kadang kita ingin mencari sebuah kata dalam tabel, dan biasanya kita akan menggunakan LIKE operator
- Operasi yang dilakukan LIKE operator adalah dengan cara mencari seluruh data di tabel dari baris pertama sampai terakhir, hal ini membuat operasi LIKE sangat lambat
- Menambah index di tabel juga tidak akan membantu, karen LIKE operator tidak menggunakan index
- PostgreSQL menyediakan fitur Full Text Search jika ada kasus kita ingin melakukan hal ini

## Full-Text Search
- Full-Text Search memungkinkan kita bisa mencari sebagian kata di kolom dengan tipe data String
- Ini sangat cocok ketika pada kasus kita memang membutuhkan pencarian yang tidak hanya sekedar operasi = (equals, sama dengan)
- https://www.postgresql.org/docs/current/textsearch-intro.html 
- Di PostgreSQL, Full-Text Search menggunakan function to_tsvector(text) dan to_tsquery(query)
- Bahkan kita bisa menggunakan function tersebut tanpa membuat index, namun performanya akan sama saja dengan LIKE, lambat karena harus di cek satu-satu
- Operator Full-Text Search menggunakan @@, bukan = 

## Mencari Tanpa Index
```sql
-- query search func bawaan postgre
select * from products
where to_tsvector(name) @@ to_tsquery('syududu'); -- masih lambat juga karna gak bikin index
```

## Full-Text Seach Index
- Untuk membuat index Full-Text Search kita bisa menggunakan perintah yang sama dengan index biasa, tapi harus disebutkan detail dari jenis index Full-Text Search nya

## Membuat Index Full-Text Search
```sql
select cfgname from pg_ts_config; -- cek bahasa yang tersedia

-- query membuat index full text search menggunakn bahasa indonesia
create index index_name_products on products using gin (to_tsvector('indonesian', name));
create index index_desc_products on products using gin (to_tsvector('indonesian', description));

-- query hapus index full text search
drop index index_name_products;
```

## Mencari Menggunakan Full-Text Search
```sql
-- query untuk full text search index
select * from products
where name @@ to_tsquery('gufron'); -- gausah pake to_tsvector() lagi

select * from products
where description @@ to_tsquery('ambal')
```


## Query Operator
- to_tsquery() mendukung banyak operator
- & untuk AND
- | untuk OR
- ! untuk NOT
- “” untuk semua data

## Mencari dengan Operator
```sql
-- query denga operator
select * from products
where description @@ to_tsquery('!ambal') -- yang gak ada kata ambal nya

select * from products
where description @@ to_tsquery('''gerah banget''') -- gabungan 2 kata yang berdekatan
```

## Tipe Data TSVECTOR
- Kita juga bisa secara otomatis membuat kolom dengan tipe data TSVECTOR
- Secara otomatis kolom tersebut berisi text yang memiliki index Full-Text Search

---

# Table Relationship
## Table Relationship
- Dalam Relational DBMS, salah satu fitur andalan nya adalah table relationship. Yaitu relasi antar tabel
- Kita bisa melakukan relasi dari satu tabel ke tabel lain.
- Dalam kehidupan nyata pun pasti kita akan sering membuat relasi antar tabel
- Misal, saat kita membuat aplikasi penjualan, di laporan penjualan pasti ada data barang. Jika di tabel artinya tabel penjualan akan berelasi dengan tabel barang
- Misal dalam aplikasi kampus, tabel mahasiswa akan berelasi dengan tabel mata kuliah, dan tabel dosen
- Dan lain-lain

## Foreign Key
- Saat membuat relasi tabel, biasanya kita akan membuat sebuah kolom sebagai referensi ke tabel lainnya
- Misal saat kita membuat tabel penjualan, di dalam tabel penjualan, kita akan menambahkan kolom id_produk sebagai referensi ke tabel produk, yang berisi primary key di tabel produk
- Kolom referensi ini di PostgreSQL dinamakan Foreign Key
- Kita bisa menambah satu satu lebih foreign key ke dalam sebuah tabel
- Membuat foreign key sama seperti membuat kolom biasanya, hanya saja kita perlu memberi tahu PostgreSQL bahwa itu adalah foreign key ke tabel lain

## Membuat Table dengan Foreign Key
```sql
-- query membuat foreign key
create table wishlists(
    id serial not null,
    id_product int not null, -- pastikan tipe data nya sama dengan field reference
    description text,
    primary key (id),
    constraint fk_wishlist_product foreign key (id_product) references products (id) -- buat constraint untuk set foreign key id_product dari tabel products & field id
);
```

## Menambah/Menghapus Foreign Key
```sql
-- query hapus constraint
alter table wishlists
    drop constraint fk_wishlist_product;

-- add constraint
alter table wishlists
    add constraint fk_wishlist_product foreign key (id_product) references products (id)
```

## Keuntungan Menggunakan Foreign Key
- Foreign key memastikan bahwa data yang kita masukkan ke kolom tersebut harus tersedia di tabel reference nya
- Selain itu saat kita menghapus data di tabel reference, PostgreSQL akan mengecek apakah id nya digunakan di foreign key di tabel lain, jika digunakan, maka secara otomatis PostgreSQL akan menolak proses delete data di tabel reference tersebut


## Ketika Menghapus Data Berelasi
- Seperti yang sebelumnya dibahas, ketika kita menghapus data yang berelasi, maka secara otomatis PostgreSQL akan menolak operasi delete tersebut
- Kita bisa mengubah fitur ini jika kita mau, ada banyak hal yang bisa dilakukan ketika data berelasi dihapus, defaultnya memang akan ditolak (RESTRICT)

## Behavior Foreign Key
| Behavior    | ON DELETE                 | ON UPDATE                 |
| ----------- | ------------------------- | ------------------------- |
| RESTRICT    | Ditolak                   | Ditolak                   |
| CASCADE     | Data akan dihapus         | Data akan ikut diubah     |
| NO ACTION   | Data dibiarkan            | Data dibiarkan            |
| SET NULL    | Diubah jadi NULL          | Diubah jadi NULL          |
| SET DEFAULT | Diubah jadi Default Value | Diubah jadi Default Value |

- rekomen agar tetap pake restrict agar data nya konsisten

## Mengubah Behavior Menghapus Relasi
```sql
insert into wishlists(id_product, description)
values('1', 'nyiwit coy')

delete from products where id = 1; -- gabisa di hapus/restrict karna id 1 di pake di tabel wishlist

-- ubah behaviour
alter table wishlists
    add constraint fk_wishlist_product foreign key (id_product) references products (id)
    on delete cascade on update cascade -- data yang sedang di pake oleh foreign key bisa di hapus

delete from products where id = 1; -- jadi bisa di hapus
```

---

# Join
## Join
- PostgreSQL mendukung query SELECT langsung ke beberapa tabel secara sekaligus
- Namun untuk melakukan itu, kita perlu melakukan JOIN di SQL SELECT yang kita buat
- Untuk melakukan JOIN, kita perlu menentukan tabel mana yang merupakan referensi ke tabel lain
- Join cocok sekali dengan foreign key, walaupun di PostgreSQL tidak ada aturan kalau JOIN harus ada foreign key
- Join di PostgreSQL bisa dilakukan untuk lebih dari beberapa tabel
- Tapi ingat, semakin banyak JOIN, maka proses query akan semakin berat dan lambat, jadi harap bijak ketika melakukan JOIN
- Idealnya kita melakukan JOIN jangan lebih dari 5 tabel, karena itu bisa berdampak ke performa query yang lambat

## Melakukan JOIN Table
```sql
-- query untuk join wislists dan producs
select * from wishlists
    join products on wishlists.id_product = products.id -- tampilkan data wishlist dan data product

-- query join untuk menampilkan beberapa field saja
select p.id,
       p.name,
       w.description
from wishlists as w
    join products as p on w.id_product = p.id;
```

## Membuat Relasi ke Table Customers
```sql
-- query membuat fk customer id
alter table wishlists
    add column id_customer int;

alter table wishlists
    add constraint fk_customer_id foreign key (id_customer) references customer (id);

insert into wishlists(id_product, description, id_customer)
values(6 , 'mantap coy', 1);
```

## Melakukan JOIN Multiple Table
```sql
-- query join multiple table
select w.id,
       p.name,
       w.description,
       c.email
from wishlists as w
    join products as p on w.id_product = p.id
    join customer as c on w.id_customer = c.id;
```

---

# One to One Relationship
## Jenis-Jenis Relasi Tabel
- Sekarang kita sudah tau untuk melakukan relasi antar tabel, kita bisa menggunakan FOREIGN KEY
- Dan untuk melakukan SELECT beberapa tabel, kita bisa menggunakan JOIN
- Dalam konsep relasi, ada banyak jenis-jenis relasi antar tabel
- Sekarang kita akan bahas dari yang pertama yaitu One to One relationship

## One to One Relationship
- One to One relationship adalah relasi antar tabel yang paling sederhana
- Artinya tiap data di sebuah tabel hanya boleh berelasi ke maksimal 1 data di tabel lainnya
- Tidak boleh ada relasi lebih dari 1 data
- Contoh misal, kita membuat aplikasi toko online yang terdapat fitur wallet, dan 1 customer, cuma boleh punya 1 wallet

## Diagram One to One Relationship
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47068_0_70#slide=id.ga851a47068_0_70](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47068_0_70#slide=id.ga851a47068_0_70)

## Membuat One to One Relationship
- Cara membuat One to One relationship cukup mudah
- Kita bisa membuat kolom foreign key, lalu set kolom tersebut menggunakan UNIQUE KEY, hal ini dapat mencegah terjadi data di kolom tersebut agar tidak duplikat
- Atau cara lainnya, kita bisa membuat tabel dengan primary key yang sama, sehingga tidak butuh lagi kolom untuk FOREIGN KEY

## Membuat Table Wallet
```sql
-- query create table one to one
create table wallet(
    id serial not null,
    id_customer int not null,
    balance bigint not null,
        constraint unique_customer unique (id_customer), -- one to one, 1 wallet hanya boleh :
        constraint fk_customer_id foreign key (id_customer) references customer(id) -- dimiliki oleh 1 customer
)
```


# One to Many Relationship
## One to Many Relationship
- One to many relationship adalah relasi antar tabel dimana satu data bisa digunakan lebih dari satu kali di tabel relasinya
- Berbeda dengan one to one yang cuma bisa digunakan maksimal 1 kali di tabel relasinya, one to many tidak ada batasan berapa banyak data digunakan
- Contoh relasi antar tabel categories dan products, dimana satu category bisa digunakan oleh lebih dari satu product, yang artinya relasinya nya one category to many products
- Pembuatan relasi one to many sebenarnya sama dengan one to one, yang membedakan adalah, kita tidak perlu menggunakan UNIQUE KEY, karena datanya memang bisa berkali-kali ditambahkan di tabel relasi nya

## Diagram One to Many Relationship
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47068_0_98#slide=id.ga851a47068_0_98](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47068_0_98#slide=id.ga851a47068_0_98)

## Membuat Table Category
```sql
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
```

## Mengubah Tabel Product
```sql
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
```

---


# Many to Many Relationship
## Many to Many Relationship
- Many to Many adalah table relationship yang paling kompleks, dan kadang membingungkan untuk pemula
- Many to Many adalah relasi dimana ada relasi antara 2 tabel dimana table pertama bisa punya banyak relasi di table kedua, dan table kedua pun punya banyak relasi di table pertama
- Ini memang sedikit membingungkan, bagaimana caranya bisa relasi kebanyakan secara bolak balik, sedangkan di table kita cuma punya 1 kolom?
- Contoh relasi many to many adalah relasi antara produk dan penjualan, dimana setiap produk bisa dijual berkali kali, dan setiap penjualan bisa untuk lebih dari satu produk

## Diagram Many to Many Relationshi
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47068_0_120#slide=id.ga851a47068_0_120](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47068_0_120#slide=id.ga851a47068_0_120)

## Bagaimana Implementasi Many to Many?
- Sekarang pertanyaannya, bagaimana implementasi many to many?
- Apakah kita harus menambahkan id_order di table products? atau id_product di table orders?

## Id Product di Table Order
- Jika kita menambahkan id_product di table orders, artinya sekarang sudah benar, bahwa 1 product bisa dijual berkali-kali
- Namun masalahnya adalah, berarti 1 order hanya bisa membeli 1 product, karena cuma ada 1 kolom untuk id_product
- Oke kalo gitu kita tambahkan id_product1, id_product2, dan seterusnya. Solusi ini bisa dilakukan, tapi tidak baik, artinya akan selalu ada maksimal barang yang bisa kita beli dalam satu order

## Id Order di Table Product
- Jika kita tambahkan id_order di table products, artinya sekarang 1 order bisa membeli lebih dari 1 product, oke sudah benar
- Tapi sayangnya masalahnya terbalik sekarang, 1 product cuma bisa dijual satu kali, tidak bisa dijual berkali-kali, karena kolom id_order nya cuma 1
- Kalupun kita tambah id_order1, id_order2 dan seterusnya di table product, tetap ada batasan maksimal nya
- Lantas bagaimana solusinya untuk relasi many to many?

## Membuat Table Relasi
- Solusi yang biasa dilakukan jika terjadi relasi many to many adalah, biasanya kita akan menambah 1 tabel ditengahnya
- Tabel ini bertugas sebagai jembatan untuk menggabungkan relasi many to many
- Isi table ini akan ada id dari table pertama dan table kedua, dalam kasus ini adalah id_product dan id_order
- Dengan demikian, kita bisa menambahkan beberapa data ke dalam tabel relasi ini, sehingga berarti satu product bisa dijual beberapa kali di dalam table order, dan satu order bisa membeli lebih dari satu product

## Diagram Many to Many Relationship
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47068_0_146#slide=id.ga851a47068_0_146](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47068_0_146#slide=id.ga851a47068_0_146)

## Membuat Table Order
```sql
-- query create many to many relationship
create table orders(
    id serial not null,
    total int not null,
    order_date timestamp not null default current_timestamp,
    primary key(id)
);
```

## Membuat Table Order Detail
```sql
create table order_details(
    id_product int not null,
    id_order int not null,
    price int not null,
    quantity int not null,
    primary key (id_product, id_order)
);
```

## Membuat Foreign Key
```sql
alter table order_details
    add constraint fk_product_id foreign key (id_product) references products(id);

alter table order_details
    add constraint fk_order_id foreign key (id_order) references orders(id)
```

## Melihat Data Order, Detail dan Product-nya
```sql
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
```

---

# Jenis-Jenis Join
## Jenis-Jenis Join
Sebelumnya kita sudah bahas tentang JOIN table, tapi sebenarnya ada banyak sekali jenis-jenis JOIN table di PostgreSQL, diantaranya :
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL JOIN

## Inner Join
- INNER JOIN adalah mekanisme JOIN, dimana terdapat relasi antara tabel pertama dan tabel kedua
- Jika ada data di tabel pertama yang tidak memiliki relasi di table kedua ataupun sebaliknya, maka hasil INNER JOIN tidak akan ditampilkan
- Ini adalah default JOIN di PostgreSQL
- Jika kita menggunakan JOIN seperti yang sudah kita praktekan sebelumnya, sebenarnya itu akan melakukan INNER JOIN

## Inner Join Diagram
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47433_0_5#slide=id.ga851a47433_0_5](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47433_0_5#slide=id.ga851a47433_0_5)

## Melakukan Inner Join
```sql
--- query inner join 
insert into products(id, name, price, quantity)
values('7', 'bob', 10000, 2);

select * from category as c -- products yang tidak mengandung id_category tidak di tampikan
    inner join products as p on p.id_category = c.id
```

## Left Join
- LEFT JOIN adalah mekanisme JOIN seperti INNER JOIN, namun semua data di table pertama akan diambil juga
- Jika ada yang tidak memiliki relasi di table kedua, maka hasilnya akan NULL

## Left Join Diagram
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47433_0_15#slide=id.ga851a47433_0_15](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47433_0_15#slide=id.ga851a47433_0_15)

## Melakukan Left Join
```sql
-- query left join
insert into category(name)
values('cungpret');

select * from category as c -- semua data category di tampilkan dan table join yang tidak mengandung data relasi kategori gak di tampilin
    left join products as p on p.id_category = c.id
```

## Right Join
- RIGHT JOIN adalah mekanisme JOIN seperti INNER JOIN, namun semua data di table kedua akan diambil juga
- Jika ada yang tidak memiliki relasi di table pertama, maka hasilnya akan NULL

## Right Join Diagram
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47433_0_25#slide=id.ga851a47433_0_25](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47433_0_25#slide=id.ga851a47433_0_25)

## Melakukan Right Join
```sql
-- query right join
select * from category as c -- semua data products di tampilkan tetapi jika ada data products yang gak mengandung data relasi akan di NULL kan
    right join products as p on p.id_category = c.id
```

## Full Join
- Full Join adalah join dimana semua data di tabel pertama dan kedua akan ditampilkan
- Jika tidak ada data join, maka hasilnya akan berisi data Null

## Full Join Diagram
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.g24634f0ad98_0_55#slide=id.g24634f0ad98_0_55](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.g24634f0ad98_0_55#slide=id.g24634f0ad98_0_55)

## Menggunakan Full Outer Join
```sql
-- query full join
select * from category as c -- semua data di kedua tabel akan di tampilkan tetapi jika tidak ada relasi satu sama lain akan di null kan
    full join products as p on p.id_category = c.id
```

---

# Subqueries
## Subquery di WHERE
- PostgreSQL mendukung pencarian data menggunakan WHERE dari hasil SELECT query
- Fitur ini dinamakan Subquery
- Contoh, kita ingin mencari products yang harganya diatas harga rata-rata, artinya kita akan melakukan SELECT dengan WHERE price > harga rata, dimana harga rata-rata perlu kita hitung menggunakan query SELECT lainnya menggunakan aggregate function AVG

## Melakukan Subquery di WHERE Clause
```sql
-- query subqueries where clause
select * from products
where price > (select avg(price) from products); -- hitung dulu rata rata harganya() lalu bandingin dengan operator perbandingan lebih dari >
```

## Subquery di FROM
- Selain di WHERE clause, Subquery juga bisa dilakukan di FROM clause
- Misal kita ingin mencari data dari hasil query SELECT, itu bisa kita lakukan di PostgreSQL

## Melakukan Subquery di FROM Clause
```sql
-- queries subqueries from clause
select max(price) as "Harga Tinggi"
from (select p.price as price
        from category as c
            join products as p on p.id_category = c.id) as contoh; -- filter product yang harga paling tinggi dan memiliki relasi data category
```

---

# Set Operator
## Set Operator
PostgreSQL mendukung operator Set, dimana ini adalah operasi antara hasil dari dua SELECT query. Ada banyak jenis operator Set, yaitu :
- UNION
- UNION ALL
- INTERSECT, dan
- EXCEPT

## Membuat Table Guest Book
```sql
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
      ('bob3@gmail.com', 'nonton kdm', 'petualangan kdm nolong sunda'),
      ('bob4@gmail.com', 'samsu', '');
```

## UNION
- UNION adalah operasi menggabungkan dua buah SELECT query, dimana jika terdapat data yang duplikat, data duplikatnya akan dihapus dari hasil query


## Diagram UNION
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47433_0_114#slide=id.ga851a47433_0_114](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47433_0_114#slide=id.ga851a47433_0_114)

## Melakukan Query UNION
```sql
-- query union
select distinct email from customer
union
select distinct email from guestbooks; -- hapus duplikat email di kedua tabel lalu tampilkan semua email yang sudah tidak duplikat
```

## UNION ALL
- UNION ALL adalah operasi yang sama dengan UNION, namun data duplikat tetap akan ditampilkan di hasil query nya

## Diagram UNION ALL
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47433_0_125#slide=id.ga851a47433_0_125](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47433_0_125#slide=id.ga851a47433_0_125)

## Melakukan Query UNION ALL
```sql
-- query union all
select distinct email from customer
union all
select distinct email from guestbooks; -- tampilkan semua data email di kedua table sekalipun data nya duplikat


select email, count(email)
from (select distinct email from customer
union all
select distinct email from guestbooks) as contoh
group by email; -- menghitung berapa kali 1 email muncul/duplikat
```

## INTERSECT
- INTERSECT adalah operasi menggabungkan dua query, namun yang diambil hanya data yang terdapat pada hasil query pertama dan query kedua
- Data yang tidak hanya ada di salah satu query, kan dihapus di hasil operasi INTERSECT 
- Data nya muncul tidak dalam keadaan duplikat

## Diagram INTERSECT
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47433_0_131#slide=id.ga851a47433_0_131](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47433_0_131#slide=id.ga851a47433_0_131)

## Melakukan Query INTERSECT
```sql
-- query intersect
select distinct email from customer
intersect
select distinct email from guestbooks; -- tampilkan data email yang data nya hanya ada di kedua table
```

## EXCEPT
- EXCEPT adalah operasi dimana query pertama akan dihilangkan oleh query kedua
- Artinya jika ada data di query pertama yang sama dengan data yang ada di query kedua, maka data tersebut akan dihapus dari hasil query EXCEPT

## Diagram EXCEPT
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47433_0_142#slide=id.ga851a47433_0_142](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47433_0_142#slide=id.ga851a47433_0_142)

## Melakukan Query EXCEPT
```sql
-- query except
select distinct email from customer
except
select distinct email from guestbooks; -- tampilkan data email customer yang tidak ada/tidak pernah ada di table guestbooks
```

---

# Transaction
## Kenapa Butuh Transaction?
- Saat membuat aplikasi berbasis database, jarang sekali kita akan melakukan satu jenis perintah SQL per aksi yang dibuat aplikasi
- Contoh, ketika membuat toko online, ketika customer menekan tombol Pesan, banyak yang harus kita lakukan, misal
    - Membuat data pesanan di tabel order
    - Membuat data detail pesanan di tabel order detail
    - Menurunkan quantity di tabel produk
    - Dan yang lainnya
- Artinya, bisa saja dalam satu aksi, kita akan melakukan beberapa perintah sekaligus
- Jika terjadi kesalahan di salah satu perintah, harapannya adalah perintah-perintah sebelumnya dibatalkan, agar data tetap konsisten

## Database Transaction
- Database transaction adalah fitur di DBMS dimana kita bisa memungkinan beberapa perintah dianggap menjadi sebuah kesatuan perintah yang kita sebut transaction
- Jika terdapat satu saja proses gagal di transaction, maka secara otomatis perintah-perintah sebelumnya akan dibatalkan
- Jika sebuah transaction sukses, maka semua perintah akan dipastikan sukses


## Membuat Transaction
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47433_0_191#slide=id.ga851a47433_0_191](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47433_0_191#slide=id.ga851a47433_0_191)

## Membatalkan Transaction
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47433_0_196#slide=id.ga851a47433_0_196](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.ga851a47433_0_196#slide=id.ga851a47433_0_196)

## Transaction di PostgreSQL
| Perintah          | Keterangan                                                                                                |
| ----------------- | --------------------------------------------------------------------------------------------------------- |
| START TRANSACTION | Memulai proses transaksi, proses selanjutnya akan dianggap transaksi sampai perintah COMMIT atau ROLLBACK |
| COMMIT            | Menyimpan secara permanen seluruh proses transaksi                                                        |
| ROLLBACK          | Membatalkan secara permanen seluruh proses transaksi                                                      |

## Yang Tidak Bisa Menggunakan Transaction
- Perintah DDL (Data Definition Language) tidak bisa menggunakan fitur transaction
- DDL adalah perintah-perintah yang digunakan untuk merubah struktur, seperti membuat tabel, menambah kolom, menghapus tabel, menghapus database, dan sejenisnya
- Transaction hanya bisa dilakukan pada perintah DML (Data Manipulation Language), seperti operasi INSERT, UPDATE dan DELETE

```sql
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
```

---

# Locking
## Locking
- Locking adalah proses mengunci data di DBMS
- Proses mengunci data sangat penting dilakukan, salah satunya agar data benar-benar terjamin konsistensinya
- Karena pada kenyataannya, aplikasi yang akan kita buat pasti digunakan oleh banyak pengguna, dan banyak pengguna tersebut bisa saja akan mengakses data yang sama, jika tidak ada proses locking, bisa dipastikan akan terjadi RACE CONDITION, yaitu proses balapan ketika mengubah data yang sama
- Contoh saja, ketika kita belanja di toko online, kita akan balapan membeli barang yang sama, jika data tidak terjaga, bisa jadi kita salah mengupdate stock karena pada saat yang bersamaan banyak yang melakukan perubahan stock barang

## Locking Record
- Saat kita melakukan proses TRANSACTION, lalu kita melakukan prose perubahan data, data yang kita ubah tersebut akan secara otomatis di LOCK
- Hal ini membuat proses TRANSACTION sangat aman
- Oleh karena itu, sangat disarankan untuk selalu menggunakan fitur TRANSACTION ketika memanipulasi data di database, terutama ketika perintah manipulasinya lebih dari satu kali
- Locking ini akan membuat sebuah proses perubahan yang dilakukan oleh pihak lain akan diminta untuk menunggu 
- Data akan di lock sampai kita melakukan COMMIT atau ROLLBACK transaksi tersebut

## Locking Record Manual
- Selain secara otomatis, kadang saat kita membuat aplikasi, kita juga sering melakukan SELECT query terlebih dahulu sebelum melakukan proses UPDATE misalnya.
- Jika kita ingin melakukan locking sebuah data secara manual, kita bisa tambahkan perintah FOR UPDATE di belakang query SELECT
- Saat kita lock record yang kita select, maka jika ada proses lain akan melakukan UPDATE, DELETE atau - SELECT FOR UPDATE lagi, maka proses lain diminta menunggu sampai kita selesai melakukan COMMIT atau ROLLBACK transaction

## Deadlock
- Saat kita terlalu banyak melakukan proses Locking, hati-hati akan masalah yang bisa terjadi, yaitu DEADLOCK
- Deadlock adalah situasi ada 2 proses yang saling menunggu satu sama lain, namun data yang ditunggu dua-duanya di lock oleh proses lainnya, sehingga proses menunggunya ini tidak akan pernah selesai.

## Contoh Deadlock
- Proses 1 melakukan SELECT FOR UPDATE untuk data 001
- Proses 2 melakukan SELECT FOR UPDATE untuk data 002
- Proses 1 melakukan SELECT FOR UPDATE untuk data 002, diminta menunggu karena di lock oleh Proses 2
- Proses 2 melakukan SELECT FOR UPDATE untuk data 001, diminta menunggu karena di lock oleh Proses 1
- Akhirnya Proses 1 dan Proses 2 saling menunggu
- Deadlock terjadi

```sql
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
```

---


# Schema
## Schema
- Diawal, kita mengibaratkan bahwa database adalah sebuah folder, dan table adalah file-file nya
- Di PostgreSQL, terdapat fitur bernama Schema, anggap saja ini adalah folder didalam database
- Saat kita membuat database, secara tidak sadar sebenarnya kita menyimpan semua table kita di schema public
- Kita bisa membuat schema lain, dan pada schema yang berbeda, kita bisa membuat table dengan nama yang sama

## Diagram Schema
[https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.g24634f0ad98_0_108#slide=id.g24634f0ad98_0_108](https://docs.google.com/presentation/d/1OEkr3TlSUwMPSw5g-KjE55nA9H-Y66lo-jKv4QbzlpM/edit?slide=id.g24634f0ad98_0_108#slide=id.g24634f0ad98_0_108)

## Public Schema
- Saat kita membuat database di PostgreSQL, secara otomatis terdapat schema bernama public
- Dan saat kita membuat table, secara otomatis kita akan membuat table tersebut di schema public

## Melihat Schema Saat Ini
```sql
-- query lihat schema saat ini
select current_schema();

show search_path;
```


## Membuat dan Menghapus Schema
```sql
-- query membuat schema baru
create schema contoh;

drop schema contoh;
```

## Pindah Schema
```sql
-- query pindah schema
set search_path to contoh;
show search_path;
select current_schema;
```

## Membuat Table di Schema
- Saat kita membuat table, secara otomatis PostgreSQL akan membuatkan table di schema yang sedang kita pilih
- Jika kita ingin menentukan schema secara manual tanpa menggunakan schema yang sedang dipilih, kita bisa menambahkan prefix nama schema di awal nama table nya
- Misal namaschema.namatable
- Termasuk jika ingin melakukan operasi DML ke table, bisa menggunakan prefix namaschema

## Membuat Table
```sql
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
```

---

# User Management
## Root User
- Secara default, PostgreSQL membuat user utama sebagai super administrator
- Namun best practice nya, saat kita menjalankan PostgreSQL dengan aplikasi yang kita buat, sangat disarankan tidak menggunakan user utama
- Lebih baik kita buat user khusus untuk tiap aplikasi, bahkan kita bisa batasi hak akses user tersebut, seperti hanya bisa melakukan SELECT, dan tidak boleh melakukan INSERT, UPDATE atau DELETE

## Hak Akses dan User
- Dalam user management PostgreSQL, kita akan mengenal istilah Hak Akses dari User

## Membuat/Menghapus User
```sql
-- query user management
create role rio; -- membuat role
create role achyar; -- membuat role

drop role rio;
drop role achyar;
```

## Role Option
- Saat membuat user / role, terdapat banyak opsi yang bisa kita gunakan
- Kita bisa lihat semuanya disini : 
- https://www.postgresql.org/docs/current/sql-createrole.html 
- https://www.postgresql.org/docs/current/sql-alterrole.html 

## Menambah Option ke User
```sql
-- add option
alter role rio login password 'achyar'; -- boleh login
alter role achyar login password 'rio'; -- boleh login
```

## Daftar Hak Akses
- Ada banyak sekali hak akses di PostgreSQL
- Kita bisa melihatnya di daftar tabel yang terdapat di halaman berikut :
- https://www.postgresql.org/docs/current/sql-grant.html 
- Setelah membuat user / role, kita bisa menambahkan hak akses ke user tersebut
- Dan kita juga bisa menghapus hak akses yang sudah kita berikan ke user
- https://www.postgresql.org/docs/current/sql-revoke.html 


## Menambah/Menghapus Hak Akses ke User
```sql
-- query grant access/kasih hak akses ke role
grant insert, update, delete, select on all tables in schema public to rio; -- kasih hak akses input, ubah, hapus, pilih ke semua tabel di public schema kepada role rio

grant insert, update, delete, select on customer to achyar; -- kasih hak akses input, ubah, hapus, pilih ke tabel customer kepada role achyar

revoke insert, update, delete, select on customer from achyar; -- hapus hak akses input, ubah, hapus, pilih ke tabel customer dari role achyar
```

```
psql --host=localhost --port=5432 --dbname=belajar --username=rio --password=achyar
belajar=> select * from contoh.products;
ERROR:  permission denied for schema contoh
LINE 1: select * from contoh.products;


λ psql --host=localhost --port=5432 --dbname=belajar --username=achyar --password
Password:
psql (15.10)
WARNING: Console code page (437) differs from Windows code page (1252)
         8-bit characters might not work correctly. See psql reference
         page "Notes for Windows users" for details.
Type "help" for help.

belajar=> select * from products;
ERROR:  permission denied for table products
belajar=>
```

---

# Backup Database
## Backup Database
- Saat membuat aplikasi menggunakan database, ada baiknya kita selalu melakukan backup data secara reguler
- Untungnya PostgreSQL mendukung proses backup database
- Untuk melakukan backup database, kita tidak menggunakan perintah SQL, melainkan PostgreSQL menyediakan sebuah aplikasi khusus untuk melakukan backup database, namanya adalah pg_dump
- https://www.postgresql.org/docs/current/app-pgdump.html 

## Melakukan Backup Database 
```
pg_dump --host=localhost --port=5432 --dbname=belajar --username=postgres --format=plain --file=C:/Users/owi/pzn-belajar-postgreesql/backup-belajar1.sql
```

contoh file backup :
[backup-belajar1.sql](backup-belajar1.sql)

---

# Restore Database
## Restore Database
- Selain melakukan backup database, di PostgreSQL juga kita bisa melakukan proses restore data dari file hasil backup
- Untuk melakukan restore database, kita bisa menggunakan aplikasi psql dari PostgreSQL

## Membuat Database untuk Restore
```sql
-- query buat db baru untuk restore db
create database belajar_restore;

-- sesudah di restore
select * from products;
```

## Restore Database
```
psql --host=localhost --port=5432 --dbname=belajar_restore --username=postgres --file=C:/Users/owi/pzn-belajar-postgreesql/backup-belajar1.sql
```




Contoh di file :
- [postgree.sql](postgree.sql)



