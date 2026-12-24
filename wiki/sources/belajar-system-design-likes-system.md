---
title: "Belajar System Design: Likes System!"
type: source
created: 2026-12-11
updated: 2026-12-11
tags: [source, system-design, redis, counter, eventual-consistency, interview, video, code-kyra]
sources: [https://youtu.be/1CUAHuIspZY]
related:
  - "../entities/code-kyra.md"
  - "../concepts/high-concurrency-counters.md"
  - "../concepts/caching-and-partitioning.md"
  - "../concepts/system-design-fundamentals.md"
  - "../learning/system-design-interview-prep.md"
---

# Belajar System Design: Likes System!

**File:** `archives/Belajar System Design - Likes System (Code Kyra).md`
**Sumber:** YouTube — https://youtu.be/1CUAHuIspZY
**Kanal:** [[code-kyra]] (Code Kyra)
**Durasi:** 8:12
**Upload:** 2026-02-14
**Tipe:** Studi kasus system design (bukan tutorial coding) — seri "Belajar System Design"

> Transkrip dari auto-caption Indonesia. Banyak istilah salah dengar:
> "sistem desain" = **system design** (bukan design system), "ready" = **Redis**,
> "asing worker" = **async worker**, "right direct" = **write direct**,
> "strikency" = **strict consistency**, "high affiliability" = **high availability**.

---

## 1. Ringkasan

Studi kasus pertama dari seri system design: **mendesain fitur likes** untuk
aplikasi sosial seperti Instagram/TikTok. Video memulai dari solusi naif
(`UPDATE post SET likes = likes + 1`) yang mati saat konten viral, lalu
membangun solusi dua lapis:

1. **Redis sebagai buffer** — `INCR post:{id}:likes` di memory, bukan langsung
   menulis ke database.
2. **Worker async** — setiap ±10 detik mengambil akumulasi counter dan
   mem-flush-nya ke database dalam satu `UPDATE`, lalu me-reset counter.

Hasilnya: database tidak lagi menerima 10.000 write/detik, melainkan **satu
write per 10 detik per post**. Konsekuensinya adalah **eventual consistency** —
angka like di cache dan database bisa berbeda beberapa detik.

Pesan utama: **system design adalah seni trade-off**. Untuk likes, kita
mengorbankan strict consistency demi availability dan performance; untuk saldo
bank, trade-off yang sama tidak boleh diambil.

---

## 2. Alur masalah → solusi

### 2.1 Masalah: viral content & hot row

- Fitur like terlihat sepele: tambah angka +1.
- Pada skala kecil (ratusan user), `UPDATE` langsung ke database aman.
- Pada skala viral: **10.000 like/detik** ke **satu row yang sama**.
- Database relasional (PostgreSQL/MySQL) menjamin **ACID**, sehingga update ke
  row yang sama harus **mengunci row** (row locking) dan transaksi lain antre.
- Antrean panjang → CPU database 100%, koneksi timeout, sistem down.

**Kesimpulan:** jangan write langsung ke database untuk counter dengan
konkurensi tinggi.

### 2.2 Solusi 1: Redis buffer

Alih-alih menyentuh database, increment dilakukan di **in-memory store**:

```text
User klik like
   │
   ▼
API ──► Redis: INCR post:123:likes
   │
   ▼
Response sukses ke user (UI langsung +1)
```

- Redis punya operasi atomik **INCR** yang sangat cepat — disebut mampu
  menangani **±100.000 operasi/detik**.
- API tidak menunggu database; latency ke user rendah.
- Database sama sekali tidak tersentuh pada saat like masuk.

**Masalah baru:** Redis menyimpan data di **RAM**. Kalau server Redis mati
sebelum data di-flush, like yang belum tersimpan **hilang** — database masih
menunjukkan angka lama.

### 2.3 Solusi 2: worker sebagai jembatan Redis → database

Tambahkan **async worker** yang menjalankan siklus berkala:

```text
Setiap ±10 detik:
1. Worker baca counter dari Redis (mis. post:123 = 5.000)
2. Worker UPDATE posts SET likes = likes + 5000 WHERE id = 123
3. Worker reset counter Redis untuk post tersebut
```

- Database hanya di-hit **sekali per 10 detik per post**, bukan 10.000 kali
  per detik.
- Berapa pun lonjakan like dalam 10 detik, semuanya diakumulasi di memory
  terlebih dahulu.
- Tidak perlu update tiap detik — itu hanya memindahkan masalah, bukan
  menyelesaikannya.

### 2.4 Konsekuensi: eventual consistency

- Selama jendela flush, Redis dan database bisa berbeda.
- User A melihat 10.000 like; user B bisa melihat 9.995 — selisih kecil selama
  beberapa detik.
- Ini disebut **eventual consistency**: data akan konsisten setelah worker
  selesai, tapi tidak harus konsisten setiap saat.
- Untuk likes, selisih 10–20 like beberapa detik **tidak masalah** bagi user.
- Untuk saldo bank, selisih Rp10 **tidak boleh** — di sana strict consistency
  lebih penting daripada availability.

### 2.5 Jawaban interview

Jika ditanya *"bagaimana menangani konten viral?"*:

> Buffer increment di memory (Redis), lalu flush ke database secara batch
> lewat async worker dalam interval tetap. Database tidak dihantam ribuan kali
> per detik; kita menerima eventual consistency demi availability dan
> performance.

---

## 3. Angka & klaim

| Klaim | Konteks | Catatan |
|---|---|---|
| 10.000 like/detik | Skenario viral | Angka ilustrasi, bukan benchmark |
| Redis ±100.000 operasi/detik | Kemampuan INCR | Bergantung hardware, jaringan, ukuran payload |
| Flush tiap ±10 detik | Interval worker | Trade-off latency vs beban DB; belum ada pembahasan tuning |
| Database 1 write/10 detik/post | Hasil buffering | Hanya benar jika satu worker per post dan tidak ada race |

---

## 4. Yang belum dibahas (celah untuk didalami)

Video ini adalah pengantar; beberapa hal penting sengaja/tidak sengaja
dilewati:

- **Idempotensi & duplikasi like** — bagaimana mencegah satu user like berkali-kali?
  Biasanya butuh unique constraint `(user_id, post_id)` dan operasi like/unlike
  yang idempoten.
- **Crash recovery** — jika Redis mati sebelum flush, data hilang. Perlu Redis
  persistence (AOF/RDB), replika, atau pendekatan write-behind yang tahan gagal.
- **Race antar worker** — dua worker bisa membaca counter yang sama; perlu
  `GETSET`/Lua script atau mekanisme lock agar tidak double-count.
- **Read path** — UI membaca like dari mana? Cache, DB, atau gabungan
  (cache + delta yang belum di-flush)?
- **Hot key** — satu counter untuk post yang sangat viral bisa menjadi hotspot
  Redis; perlu sharding counter atau local aggregation.
- **Exactly-once vs at-least-once** — worker yang retry bisa menambah dua kali
  jika tidak idempoten.
- **Like vs unlike** — decrement, dan bagaimana menangani like yang dibatalkan
  sebelum sempat di-flush.

---

## 5. Kaitan dengan wiki

- [[high-concurrency-counters]] — konsep yang diekstrak: hot row, write
  buffering, batch flush, eventual consistency, checklist desain counter.
- [[caching-and-partitioning]] — dasar caching & strategi write; video ini
  adalah penerapan "write-back" untuk counter.
- [[system-design-fundamentals]] — CAP theorem & trade-off consistency vs
  availability yang menjadi dasar argumen video.
- [[sql-vs-nosql]] — ACID dan row locking yang menjelaskan kenapa database
  relasional gagal pada hot row.
- [[system-design-interview-prep]] — jalur belajar; studi kasus ini menjadi
  latihan end-to-end pertama.
- [[code-kyra]] — entity kanal.

---

## 6. Kutipan inti

> "Jangan langsung write direct di DB karena tidak scalable untuk high
> concurrency counter."

> "Di system design, kuncinya adalah trade-off."

> "Kita mengorbankan strict consistency demi high availability dan performance."
