---
title: "Designing a Database Like a Senior Engineer (ERD & PRD)"
type: source
created: 2026-12-09
updated: 2026-12-09
tags: [source, database, erd, prd, relationship, primary-key, foreign-key, video-transcript, system-design]
sources:
  - https://www.youtube.com/watch?v=Lim_T_BJ8-s
related:
  - "../concepts/database-design-principles.md"
  - "../concepts/database-relationships.md"
  - "../concepts/sql-vs-nosql.md"
---

# Designing a Database Like a Senior Engineer (ERD & PRD)

**File:** `archives/designing-a-database-like-a-senior-engineer.md` *(transkrip langsung dari user, belum ada file raw asli)*
**Sumber:** YouTube — https://www.youtube.com/watch?v=Lim_T_BJ8-s
**Judul:** Designing a Database Like a Senior Engineer (ERD & PRD)
**Pembicara:** "Jan" (nama dipanggil dalam video; channel tidak teridentifikasi pasti dari transkrip)
**Durasi:** ±37 menit (11 chapter)
**Tipe:** Tutorial praktis desain basis data produksi (ERD + PRD)
**Transkrip:** full transcript diterima dari user, halaman ini diturunkan langsung darinya

---

## 1. Ringkasan

Video mengajarkan cara merancang basis data produksi **dari nol tanpa AI generate buta**. Alur:

1. Definisikan ide → tulis **PRD minimal** (fitur + scope)
2. Deretakan tabel dari PRD → buat **ERD** (Entity Relationship Diagram)
3. Definisikan semua tabel & kolom → optimize penamaan & tipe
4. Tambah **primary key** (surrogate ID, bukan business logic seperti email)
5. Buat **hubungan antar tabel** (1:1, 1:N, M-N via join table)
6. Review & analisis ERD akhir, perbaiki kesalahan FK

Studi kasus: **platform pelacak portfolio saham modern** — users, portfolios, stocks, holdings, transactions, watch list items, AI insights, user preferences (8 tabel).

Inti video: *"Production ready database isn't generated, but rather designed."*

---

## 2. Struktur Bab (mengikuti chapter video)

| Bab | Waktu | Inti |
|-----|-------|------|
| 1 | Intro | Mengapa desain DB tidak boleh diserahkan sepenuhnya ke AI |
| 2 | Turning an Idea into a PRD | PRD minimal untuk platform portfolio saham (8 fitur) |
| 3 | Defining Requirements & Database Tables | 8 tabel diekstraksi dari PRD |
| 4 | Designing the Base Table Structure | users, portfolios + 6 tabel lainnya dibuat di Eraser |
| 5 | Fixing Common Database Design Mistakes & Core Optimizations | penamaan, snake_case, timestamps |
| 6 | Designing Primary Keys the Right Way | surrogate ID, bukan email (business logic) |
| 7 | Understanding Database Relationships | 1:1, 1:N, M-N + foreign key |
| 8 | Implementing Foreign Keys Correctly | FK merujuk PK tabel lain, nama FK tunggal (user_id) |
| 9 | Refining and Improving Database Relationships | perbaiki bug FK holdings (portfolio_id bukan stock_id) |
| 10 | Creating a Proper Junction (Join) Table | watch list items = join table M-N users ↔ stocks |
| 11 | Reviewing and Analyzing the Final ERD | true 1:1 butuh FK unique; ERD akhir lengkap |

---

## 3. PRD Minimal (dari bab 2)

Platform pelacak portfolio saham modern dengan fitur:

1. **Users** — buat akusa, kelola data investasi
2. **Portfolios** — users buat portfolio untuk mengorganisir investasi (long-term, retirement, short-term, play, dst.)
3. **Stocks** — global, shared by everyone (contoh: Apple, Microsoft, Tesla)
4. **Holdings** — saham yang dimiliki di dalam portfolio tertentu (contoh: long-term portfolio punya 10 lembar Apple, 5 lembar Amazon)
5. **Transactions** — catatan beli/jual yang mempengaruhi holding seiring waktu
6. **Watch list items** — ikuti saham yang belum dimiliki tapi mungkin ingin dimiliki
7. **AI insights** — ringkasan & rekomendasi hasil generate berdasarkan komposisi dan performa portfolio
8. **User preferences**

**Tabel yang dibutuhkan:** 8 tabel (users, portfolios, stocks, holdings, transactions, watch list items, AI insights, user preferences).

---

## 4. Delapan Tabel & Kolom (dari bab 4-5)

| Tabel | Kolom utama | Keterangan |
|-------|-------------|------------|
| **users** | id (PK), email, first_name, last_name, password_hash, created_at, updated_at | |
| **portfolios** | id (PK), user_id (FK), name, description, created_at, updated_at | name: short-term, long-term, dst. |
| **stocks** | id (PK), ... | global, shared semua user |
| **holdings** | id (PK), portfolio_id (FK), stock_id (FK), ... | saham di dalam portfolio |
| **transactions** | id (PK), holding_id (FK), ... | beli/jual, riwayat |
| **watch_list_items** | id (PK), user_id (FK), stock_id (FK) | **join table** M-N |
| **ai_insights** | id (PK), portfolio_id (FK), summary, risk_score, generated_at, created_at, updated_at | riwayat insight AI |
| **user_preferences** | id (PK), user_id (FK, unique), ... | 1:1 dengan user |

---

## 5. Optimasi Desain (bab 5)

| Masalah | Solusi |
|---------|--------|
| Nama tabel uppercase / tunggal (`User`, `PORTFOLIOS`) | **lowercase + plural** (`users`, `portfolios`) — tabel menyimpan banyak record |
| Nama kolom campur (`firstName`, `passwordHash`) | **snake_case** konsisten (`first_name`, `password_hash`) — supaya join & relationship aman |
| Tanpa timestamps | Tambah **created_at + updated_at** pada **setiap tabel** — audit, deteksi bot/spam, future-proofing |
| Email sebagai PK | Ganti dengan **surrogate `id` (string)** — email bisa diubah (tidak stabil), bukan business logic |

**Manfaat timestamps:** knowing when records created (deteksi serangan bot 1 menit), auditability, debugging, analytics, future-proofing.

---

## 6. Primary Key (bab 6)

Syarat PK yang baik:
1. **Unique** — selalu unik
2. **Not null** — selalu terdefinisi
3. **Stable** — tidak bisa berubah (email bisa diubah user → tidak cocok)
4. **Bukan business logic** — email bisa dihapus/ganti nomor telepon → semua PK hilang

**Solusi:** buat kolom baru `id` (string, unique) sebagai PK di **setiap tabel**. Setiap baris harus unik teridentifikasi sebelum hubungan dibuat.

---

## 7. Hubungan Antar Tabel (bab 7-10)

Tiga tipe hubungan:
- **One to One (1:1)** — satu baris tabel A ↔ satu baris tabel B
- **One to Many (1:N)** — satu baris tabel A ↔ banyak baris tabel B
- **Many to Many (M-N)** — banyak ↔ banyak, butuh **join/junction table**

### Daftar hubungan dalam ERD ini

| Dari | Ke | Tipe | FK (di tabel "banyak") |
|------|----|------|------------------------|
| users | user_preferences | **1:1** | `user_preferences.user_id` (unique → true 1:1) |
| users | portfolios | **1:N** | `portfolios.user_id` |
| portfolios | holdings | **1:N** | `holdings.portfolio_id` (perbaikan bug: awalnya salah pakai `stock_id`) |
| stocks | holdings | **1:N** | `holdings.stock_id` |
| holdings | transactions | **1:N** | `transactions.holding_id` |
| portfolios | ai_insights | **1:N** (opsional bisa 1:1) | `ai_insights.portfolio_id` |
| users | watch_list_items | **1:N** | `watch_list_items.user_id` |
| stocks | watch_list_items | **1:N** | `watch_list_items.stock_id` |
| users ↔ stocks | via watch_list_items | **M-N** | join table |

### Aturan FK (bab 8)
- FK merujuk **primary key** tabel lain (bukan email/nama/lainnya)
- Nama FK **tunggal**: `user_id` (bukan `user_ids`)
- Untuk **true 1:1**, tandai FK sebagai **unique** (user_preferences.user_id unique)

### Join table (bab 10)
`watch_list_items` menghubungkan `users` ↔ `stocks` → menghasilkan **many-to-many**: banyak user ikuti banyak stock, banyak stock diikuti banyak user. Tanpa join table tidak bisa direpresentasikan dengan dua garis hubungan langsung.

---

## 8. Kesalahan yang Diperbaiki dalam Video

1. **Nama tabel:** `user` → `users`, `PORTFOLIOS` → `portfolios` (lowercase plural)
2. **Nama kolom:** camelCase → snake_case (`firstName` → `first_name`, `passwordHash` → `password_hash`)
3. **FK holdings:** awalnya `stock_id` yang seharusnya `portfolio_id` (holdings miliki 2 FK: `stock_id` + `portfolio_id`)
4. **True 1:1:** `user_preferences.user_id` ditandai `unique` agar benar-benar 1:1

---

## 9. Relevansi untuk Wiki Ini

- [[database-design-principles]] — alur PRD → ERD → tabel → optimasi → PK → hubungan (elaborasi inti video ini)
- [[database-relationships]] — rincian 1:1, 1:N, M-N, join table, aturan FK, true 1-1 unique
- [[sql-vs-nosql]] — konteks basis data relasional (SQL) yang digunakan video ini; cocok untuk studi kasus relasi + ACID
- Video ini adalah studi kasus **praktis desain relasional** yang melengkapi konsep teoritis SQL vs NoSQL yang sudah ada di wiki.

---

## 10. Catatan Kritis

- Narrator menyebut diri sebagai "Jan" (dan sekali "Chen" — kemungkinan kesalahan ASR); channel YouTube **tidak teridentifikasi pasti** dari transkrip saja. Entity page channel belum dibuat.
- Transkrip diterima langsung dari user (copy-paste), bukan di-fetch otomatis dari YouTube. Potensi segmen ASR salah kecil (contoh: "weight list" seharusnya "watch list", "created ad" = "created at").
- Video menggunakan alat **Eraser** untuk ERD (diagram as code), tapi prinsipnya berlaku untuk alat apa pun.
- Studi kasus (platform portfolio saham) sama dengan proyek video sebelumnya pembicara; disarankan menonton video sebelumnya untuk konteks aplikasi nyata.
