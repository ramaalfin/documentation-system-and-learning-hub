---
title: "Database Relationships (One-to-One, One-to-Many, Many-to-Many, Join Table)"
type: concept
created: 2026-12-09
updated: 2026-12-09
tags: [concept, database, relationship, one-to-one, one-to-many, many-to-many, join-table, foreign-key, system-design, relational]
sources:
  - https://www.youtube.com/watch?v=Lim_T_BJ8-s
related:
  - "../sources/designing-a-database-like-a-senior-engineer.md"
  - "../concepts/database-design-principles.md"
  - "../concepts/sql-vs-nosql.md"
---

# Database Relationships

Setiap tabel sudah punya **primary key** (`id`). Baru saat itunya hubungan antar tabel bisa dibuat. Tiga tipe hubungan dalam basis data relasional.

## 1. Tiga Tipe Hubungan

| Tipe | Arti | Contoh |
|------|------|--------|
| **One to One (1:1)** | Satu baris tabel A ↔ satu baris tabel B | applicant ↔ role (satu pelamar, satu peran) |
| **One to Many (1:N)** | Satu baris tabel A ↔ banyak baris tabel B | company ↔ contacts (satu perusahaan banyak kontak, tiap kontak milik satu perusahaan) |
| **Many to Many (M-N)** | Banyak baris A ↔ banyak baris B | deals ↔ companies (banyak deal terkait banyak perusahaan, sebaliknya juga) |

**M-N tidak bisa dibuat dengan dua garis hubungan langsung.** Butuh tabel perantara bernama **join table / junction table / bridge table** yang berisi foreign key ke kedua tabel asli.

---

## 2. Aturan Foreign Key (FK)

- FK merujuk **primary key** tabel lain (bukan email/nama/kolom bisnis lain)
- Nama FK **tunggal** (singular): `user_id`, `portfolio_id`, `stock_id`, `holding_id` (bukan `user_ids`)
- FK ditempatkan di tabel "banyak" sisi hubungan
- Untuk **true 1:1**, tandai kolom FK sebagai **unique**

---

## 3. Studi Kasus: Platform Portfolio Saham

Dari video, delapan tabel dan hubungannya:

### a. users ↔ user_preferences → **1:1**

Satu user punya satu preferensi, satu preferensi milik satu user.

FK di `user_preferences`:
- `user_id` (string, FK → `users.id`) + **unique** → benar-benar 1:1

Tanpa `unique`, ini hanya 1:N (satu user bisa punya banyak preferensi).

### b. users ↔ portfolios → **1:N**

Satu user bisa buat banyak portfolio (long-term, retirement, dst.), tiap portfolio milik satu user.

FK di `portfolios`:
- `user_id` (string, FK → `users.id`)

### c. portfolios ↔ holdings → **1:N**

Satu portfolio punya banyak holdings. Tiap holding milik satu portfolio.

FK di `holdings`:
- `portfolio_id` (string, FK → `portfolios.id`)

> **Catatan perbaikan bug dalam video:** awalnya FK di holdings salah ditetapkan `stock_id`; diperbaiki jadi `portfolio_id`. Holdings akhirnya punya **dua FK**: `stock_id` (ke stocks) dan `portfolio_id` (ke portfolios).

### d. stocks ↔ holdings → **1:N**

Satu stock muncul di banyak holdings (banyak portfolio). Tiap holding milik satu stock.

FK di `holdings`:
- `stock_id` (string, FK → `stocks.id`)

### e. holdings ↔ transactions → **1:N**

Satu holding punya banyak transaksi (riwayat beli/jual). Tiap transaksi milik satu holding.

FK di `transactions`:
- `holding_id` (string, FK → `holdings.id`)

### f. portfolios ↔ ai_insights → **1:N** (opsional)

Satu portfolio punya banyak AI insight (riwayat). Bisa juga dijadikan 1:1 jika hanya ingin satu insight per portfolio — tergantung aplikasi.

FK di `ai_insights`:
- `portfolio_id` (string, FK → `portfolios.id`)

### g. users ↔ watch_list_items ↔ stocks → **M-N** (via join table)

Banyak user mengikuti banyak stock. Banyak stock diikuti banyak user.

Tabel perantara: `watch_list_items`
- `user_id` (FK → `users.id`)
- `stock_id` (string, FK → `stocks.id`)

Hubungan realised:
- users → watch_list_items: 1-N
- stocks → watch_list_items: 1-N
- users ↔ stocks melalui watch_list_items: **M-N**

---

## 4. Alur Membuat Hubungan

1. Pastikan setiap tabel sudah punya PK (`id`)
2. Mulai dari `users` (tabel paling penting)
3. Untuk setiap pasangan tabel, tanyakan: tipe hubungan apa? (1:1, 1-N, atau M-N?)
4. Buat FK di tabel "banyak" yang merujuk PK tabel "satu"
5. Jika M-N, buat join table dengan 2 FK (satu ke setiap tabel)
6. Jika butuh true 1:1, tandai FK sebagai `unique`

---

## 5. Relevansi untuk Wiki Ini

- [[database-design-principles]] — tahap sebelumnya: PRD → ERD → tabel → optimasi → PK
- [[sources/designing-a-database-like-a-senior-engineer]] — sumber video lengkap dengan ERD studi kasus
- [[sql-vs-nosql]] — konteks basis data relasional; hubungan & FK adalah ciri khas SQL

---

## 6. Pitfall

| Pitfall | Solusi |
|---------|--------|
| Buat hubungan sebelum PK ada di semua tabel | PK dulu (`id` setiap tabel), baru relasi |
| Pakai email/nama bisnis sebagai FK | FK harus merujuk PK (`id`) |
| Nama FK jamak (`user_ids`) | Gunakan tunggal (`user_id`) |
| M-N dengan dua garis langsung | Buat join table (contoh: `watch_list_items`) |
| Ingin 1:1 tapi lupa `unique` pada FK | Tandai FK `unique` agar benar-benar 1:1 |

---

## 7. Quick Reference

- 1:1 → satu ↔ satu, FK di sisi satu dengan `unique`
- 1:N → satu ↔ banyak, FK di tabel banyak
- M-N → banyak ↔ banyak, butuh join table dengan 2 FK
- FK selalu merujuk PK, nama tunggal (`user_id` bukan `user_ids`)
- True 1-1 butuh constraint `unique` pada FK
