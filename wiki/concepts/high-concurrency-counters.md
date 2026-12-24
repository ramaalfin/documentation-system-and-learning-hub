---
title: "High-Concurrency Counters: Redis Buffer & Eventual Consistency"
type: concept
created: 2026-12-11
updated: 2026-12-11
tags: [concept, system-design, redis, counter, hot-row, eventual-consistency, write-buffering, interview]
sources:
  - "https://youtu.be/1CUAHuIspZY"
related:
  - "../sources/belajar-system-design-likes-system.md"
  - "../concepts/caching-and-partitioning.md"
  - "../concepts/system-design-fundamentals.md"
  - "../concepts/sql-vs-nosql.md"
  - "../learning/system-design-interview-prep.md"
---

# High-Concurrency Counters: Redis Buffer & Eventual Consistency

Pola untuk menangani **counter yang menerima write sangat banyak ke satu row**
(likes, views, reaction, counter share) tanpa mematikan database. Dasar:
studi kasus [[belajar-system-design-likes-system]] dari [[code-kyra]].

Inti pola: **jangan increment di database secara langsung; akumulasi di
memory, flush berkala ke database, dan terima eventual consistency.**

---

## 1. Masalah: hot row dan row locking

Solusi naif:

```sql
UPDATE posts SET likes = likes + 1 WHERE id = 123;
```

Aman untuk ratusan user. Gagal saat:

- satu post viral → **10.000 like/detik** ke row yang sama;
- database relasional menjamin **ACID**, sehingga update ke row yang sama
  saling mengunci (**row locking**);
- transaksi lain antre → CPU naik, koneksi habis, timeout, sistem down.

Ini contoh **hot row / hot key**: bukan database-nya kurang besar, tapi satu
titik menerima beban yang tidak proporsional.

## 2. Pola solusi

### Lapis 1 — buffer di memory

```text
Client ──► API ──► Redis INCR post:123:likes
                     │
                     └──► response sukses (UI +1)
```

- `INCR` atomik dan cepat; Redis dapat menangani puluhan–ratusan ribu operasi
  per detik tergantung deployment.
- Database tidak disentuh saat like masuk.
- Latency ke user rendah.

### Lapis 2 — async worker flush

```text
Setiap interval (mis. 10 detik):
  1. Baca counter  : GET post:123:likes  → 5000
  2. Update DB     : UPDATE posts SET likes = likes + 5000 WHERE id = 123
  3. Reset counter : SET post:123:likes 0   (atau DECRBY 5000)
```

- Database hanya menerima **satu write per interval per post**.
- Lonjakan sebesar apa pun di dalam interval tetap terakumulasi di memory.

### Alur lengkap

```text
        like (x10.000/detik)
                │
                ▼
          ┌──────────┐
          │   API    │
          └────┬─────┘
               │ INCR
               ▼
          ┌──────────┐        setiap 10 dtk      ┌────────────┐
          │  Redis   │ ─────────────────────────► │   Worker   │
          │ counter  │ ◄──── reset counter ────── │  (async)   │
          └──────────┘                            └─────┬──────┘
                                                      │ batch UPDATE
                                                      ▼
                                                ┌────────────┐
                                                │  Database  │
                                                └────────────┘
```

## 3. Kenapa ini trade-off, bukan solusi gratis

### Eventual consistency

Selama interval flush, cache dan database berbeda:

| Waktu | Redis | Database | Yang dilihat user |
|---|---|---|---|
| t=0 | 10.000 | 9.000 | Bisa 10.000 atau 9.000 tergantung read path |
| t=10s | 0 (setelah flush) | 10.000 | Konsisten |

User A dan user B bisa melihat selisih kecil selama beberapa detik. Untuk
likes, ini **acceptable**; untuk saldo bank, **tidak**.

### Tabel keputusan

| Domain | Konsistensi yang dibutuhkan | Pola |
|---|---|---|
| Likes, views, reaction | Eventual | Buffer + batch flush |
| Stok flash sale | Kuat (jangan oversell) | Reservasi/atomic decrement, bukan buffer buta |
| Saldo bank/ledger | Kuat | Transaksi ACID, idempotensi ketat |
| Analytics/telemetry | Eventual | Buffer/queue, boleh loss sebagian |

Prinsip dari [[system-design-fundamentals]]: sistem terdistribusi memilih
trade-off; CAP bukan "pilih semua".

## 4. Yang harus ditambahkan agar production-ready

Video sumber berhenti di pola dasar. Implementasi nyata butuh:

1. **Idempotensi per user** — unique constraint `(user_id, post_id)` atau set
   di Redis; like kedua tidak boleh menambah counter.
2. **Like/unlike** — decrement dan pembatalan sebelum flush; pastikan counter
   tidak negatif.
3. **Crash recovery** — Redis persistence (AOF/RDB) + replika; atau terima
   kehilangan sebagian dan rekonsiliasi dari event log.
4. **Race antar worker** — gunakan `GETDEL`, Lua script, atau `DECRBY` atomik
   agar dua worker tidak mem-flush counter yang sama dua kali.
5. **Retry idempoten** — flush yang gagal dan diulang tidak boleh
   double-count; simpan batch ID atau gunakan operasi absolut yang aman.
6. **Read path** — tentukan sumber angka di UI: DB, cache, atau
   `DB + delta belum flush`; konsistensi persepsi user lebih penting daripada
   konsistensi internal.
7. **Hot key sharding** — untuk post luar biasa viral, pecah counter menjadi
   N shard (`post:123:likes:0..N`) lalu jumlahkan saat read/flush.
8. **Backpressure & monitoring** — ukur lag flush, ukuran counter, error
   worker; alarm jika lag melewati ambang.
9. **Batas kehilangan data** — tentukan RPO yang dapat diterima; buffer di
   memory berarti data bisa hilang saat crash.

## 5. Kerangka jawaban interview

1. **Klarifikasi requirement** — berapa QPS, apakah like harus real-time,
   apakah boleh eventual, apakah like bisa dibatalkan.
2. **Sebut bottleneck** — hot row + row locking pada database relasional.
3. **Usulkan solusi** — Redis `INCR` sebagai buffer, worker batch flush.
4. **Sebut konsekuensi** — eventual consistency, jendela stale beberapa detik.
5. **Bandingkan alternatif** — write-behind queue (Kafka), sharded counter,
   atomic DB update dengan retry, atau kombinasi.
6. **Tutup dengan trade-off** — untuk likes, availability + performance >
   strict consistency; untuk saldo, sebaliknya.

## 6. Pitfall

| Pitfall | Akibat | Perbaikan |
|---|---|---|
| Flush tiap detik | Beban DB tetap tinggi | Interval lebih panjang / batch |
| Tidak ada idempotensi | Like ganda menambah counter | Unique constraint / dedup |
| Reset counter sebelum update sukses | Like hilang | Update dulu, baru reset; atau `GETDEL` |
| Dua worker mengambil counter sama | Double count | Lock/atomik ambil-reset |
| Menganggap Redis selalu hidup | Data hilang saat crash | Persistence + replika |
| Buffer untuk data kritis | Oversell/saldo salah | Gunakan transaksi kuat |

## 7. Tautan silang

- [[belajar-system-design-likes-system]] — studi kasus sumber.
- [[caching-and-partitioning]] — dasar cache, write-back, eviction.
- [[system-design-fundamentals]] — CAP, availability, trade-off.
- [[sql-vs-nosql]] — ACID, row locking, kapan relational DB tetap dipakai.
- [[system-design-interview-prep]] — latihan end-to-end.
