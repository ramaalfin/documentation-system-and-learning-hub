---
title: "Database Design Principles (PRD → ERD → Tables → Optimization → Relationships)"
type: concept
created: 2026-12-09
updated: 2026-12-09
tags: [concept, database, erd, prd, primary-key, foreign-key, timestamp, naming-convention, system-design, relational]
sources:
  - https://www.youtube.com/watch?v=Lim_T_BJ8-s
related:
  - "../sources/designing-a-database-like-a-senior-engineer.md"
  - "../concepts/database-relationships.md"
  - "../concepts/sql-vs-nosql.md"
---

# Database Design Principles

Alur merancang basis data produksi **dari nol secara disengaja**, bukan di-generate AI buta. Dasarnya: *production ready database isn't generated, but rather designed*.

## 1. Kenapa Butuh Desain Sengaja?

AI bisa generate tabel, tapi **tidak bisa berpikir untukmu**. Mengandalkan generate → copy-paste = mengoutsourcing salah satu keputusan arsitektur terpenting produk. Tanpa desain sengaja:

- Tabel tidak teridentifikasi (tanpa PK) → tidak tahu baris mana yang mana
- Nama kolom tidak konsisten → join & relationship error
- Tidak ada timestamps → tidak bisa audit, deteksi spam/bot, atau debugging production
- PK dipilih dari business logic (email) → berubah/hapus → semua hubungan rusak

---

## 2. Alur Desain (5 Tahap)

Berdasarkan studi kasus platform pelacak portfolio saham (8 tabel).

### Tahap 1: Ide → PRD Minimal

Tulis **PRD singkat** yang mencakup:
- Fitur apa yang akan dibangun?
- Scope umum proyek (apa di dalam, apa di luar)

Contoh PRD platform portfolio saham: users, portfolios, stocks, holdings, transactions, watch list items, AI insights, user preferences → **8 tabel**.

> PRD tidak perlu panjang/rumit. Cukup gambaran umum + daftar kebutuhan & fitur.

### Tahap 2: PRD → ERD (Entity Relationship Diagram)

Dari 8 fitur PRD, deretakan 8 tabel. Buat ERD menggunakan alat apa pun (Eraser, draw.io, dst.). Pada tahap ini belum perlu hubungan — fokus definisi tabel & kolom dulu.

### Tahap 3: Tabel & Kolom

Definisikan properti setiap tabel. Contoh `users`:

| Kolom | Tipe |
|-------|------|
| email | string |
| first_name | string |
| last_name | string |
| password_hash | string |

### Tahap 4: Optimasi (Sebelum Hubungan)

Ada 4 optimasi wajib:

#### a. Nama tabel: lowercase + plural

Salah: `User`, `PORTFOLIOS`, `userPreferences`
Benar: `users`, `portfolios`, `user_preferences`

**Alasan:** tabel menyimpan banyak record, bukan satu record. Nama plural mencerminkan isi koleksi.

#### b. Nama kolom: snake_case konsisten

Salah: `firstName`, `passwordHash` (campur camelCase)
Benar: `first_name`, `password_hash`

**Alasan:** konsistensi menghindari kebingungan saat membuat join & relationship nanti.

#### c. Timestamps pada setiap tabel

Tambah `created_at` + `updated_at` pada **semua tabel**, meski awalnya belum diperlukan.

Manfaat:
- Deteksi sumber data (mis. spam signup dalam window 1 menit via `created_at`)
- Auditability, debugging, analytics
- Future-proofing (sulit menambah timestamps nanti jika tidak ada dari awal)

#### d. Primary key: surrogate ID, bukan business logic

Buat kolom `id` (string, unique) di setiap tabel sebagai PK.

**Kenapa tidak email sebagai PK?** Email bisa diubah user (tidak stabil) dan bisa dihapus/ganti (business logic) → semua PK & hubungan hancur.

Syarat PK baik: unique, not null, stable, bukan business logic.

---

## 3. Delapan Tabel Studi Kasus

| Tabel | Kolom contoh | Catatan |
|-------|--------------|---------|
| users | id(PK), email, first_name, last_name, password_hash, created_at, updated_at | |
| portfolios | id(PK), user_id(FK), name, description, created_at, updated_at | name: long-term, retirement, short-term, play |
| stocks | id(PK), ... | global, shared semua user |
| holdings | id(PK), portfolio_id(FK), stock_id(FK), ... | saham dalam portfolio tertentu |
| transactions | id(PK), holding_id(FK), ... | beli/jual, riwayat |
| watch_list_items | id(PK), user_id(FK), stock_id(FK) | **join table** M-N |
| ai_insights | id(PK), portfolio_id(FK), summary, risk_score, generated_at, ... | riwayat insight AI |
| user_preferences | id(PK), user_id(FK, unique), ... | 1:1 dengan user |

---

## 4. Relevansi untuk Wiki Ini

- [[database-relationships]] — lanjutan langsung setelah tabel didefinisikan: 1:1, 1-N, M-N, join table, aturan FK
- [[sql-vs-nosql]] — konteks basis data relasional (SQL); studi kasus ini adalah implementasi praktis relasional
- [[sources/designing-a-database-like-a-senior-engineer]] — sumber video lengkap dengan chapter & transkrip

---

## 5. Pitfall

| Pitfall | Solusi |
|---------|--------|
| Generate tabel via AI tanpa memahami | Desain sengaja dari PRD dulu |
| Nama tabel tunggal/uppercase | lowercase + plural |
| Nama kolom campur camelCase | snake_case konsisten |
| Email sebagai PK | surrogate `id` string |
| Tanpa timestamps | created_at + updated_at setiap tabel |
| Buat hubungan sebelum PK ada | PK dulu, baru relasi |

---

## 6. Quick Reference

- PRD minimal → daftar fitur + scope → tabel
- Tabel: lowercase, plural (`users`, `portfolios`)
- Kolom: snake_case (`first_name`, `password_hash`)
- Setiap tabel: `created_at` + `updated_at`
- PK: `id` surrogate (string, unique), bukan business logic
- Hubungan dibuat setelah PK siap di setiap tabel
