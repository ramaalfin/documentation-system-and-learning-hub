---
title: "I ACED my Technical Interviews knowing these System Design Basics"
type: source
created: 2026-10-12
updated: 2026-10-12
tags: [source, system-design, interview, distributed-systems, load-balancing, caching, database]
sources: [https://www.youtube.com/watch?v=FxAom29OEKE]
related:
  - "../entities/kikis-bytes.md"
  - "../concepts/system-design-fundamentals.md"
  - "../concepts/caching-and-partitioning.md"
  - "../concepts/sql-vs-nosql.md"
  - "../learning/system-design-interview-prep.md"
  - "../career/frontend-developer.md"
---

## I ACED my Technical Interviews knowing these System Design Basics

**File:** `archives/I ACED my Technical Interviews knowing these System Design Basics.md`
**Sumber:** YouTube video (transcript) — https://www.youtube.com/watch?v=FxAom29OEKE
**Author:** [[kikis-bytes]]
**Published:** 2024-09-10
**Tipe:** Crash course / interview prep (bukan tutorial coding)

### Summary

Crash course system design lewat satu studi kasus: membangun social media
platform dari **satu server + satu database** menjadi arsitektur scalable.
Video berjalan berurutan mengikuti bottleneck yang muncul — tiap masalah
diselesaikan dengan konsep berikutnya: load balancing → caching → pilihan
database → indexing → partitioning. Ditujukan untuk persiapan technical
interview (system design round) maupun pemahaman umum cara kerja big tech.

### Alur video (masalah → solusi)

| # | Bottleneck | Konsep yang diperkenalkan | Halaman wiki |
|---|---|---|---|
| 1 | Satu server tak scale | Distributed system: scalability, reliability, availability, efficiency, CAP theorem | [[system-design-fundamentals]] |
| 2 | Beban tak merata antar server | Load balancing: least connection, round robin, IP hash; LB redundancy | [[system-design-fundamentals]] |
| 3 | Query sama diulang ke DB | Caching + CDN; write-through/around/back; eviction LRU/FIFO/LFU | [[caching-and-partitioning]] |
| 4 | Schema kaku vs data fleksibel | SQL vs NoSQL (4 tipe), ACID, kapan pakai mana | [[sql-vs-nosql]] |
| 5 | Query lambat (full table scan) | Indexing: primary, secondary, composite; trade-off read vs write | [[sql-vs-nosql]] |
| 6 | DB tak bisa scale vertikal lagi | Data partitioning: horizontal, vertical, directory-based; consistent hashing | [[caching-and-partitioning]] |

### Key Claims / angka penting

- **Availability "nines":** 99.9% = maks 8,76 jam downtime/tahun; 99.99% = maks
  52,6 menit/tahun.
- **CAP theorem:** system terdistribusi hanya menjamin 2 dari 3 — Consistency,
  Availability, Partition tolerance.
- **Load balancer itu sendiri bisa jadi SPOF** → perlu standby LB (failover).
- **Index mempercepat read, memperlambat write** (tiap insert/update/delete
  harus update index juga) → buat index secara sadar/tertarget.
- **Consistent hashing** meminimalkan redistribusi data saat server
  ditambah/dihapus (hanya sebagian kecil data yang perlu dipindah).
- **ACID** (Atomicity, Consistency, Isolation, Durability) = jaminan SQL;
  NoSQL sering mengorbankan sebagian demi performa & skala.

### Resource links (dari deskripsi video)

- Distributed system: [Splunk](https://www.splunk.com/en_us/blog/learn/distributed-systems.html),
  [ByteByteGo crash course](https://blog.bytebytego.com/p/a-crash-course-on-distributed-systems)
- CAP theorem: [Wikipedia](https://en.wikipedia.org/wiki/CAP_theorem),
  [ScyllaDB glossary](https://www.scylladb.com/glossary/cap-theorem/)
- Load balancing: [AWS ELB docs](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/introduction.html)
- Cache/Redis: [IBM Redis overview](https://www.ibm.com/topics/redis)
- SQL: [SolarWinds SQL glossary](https://www.solarwinds.com/resources/it-glossary/sql-database)
- NoSQL: [ScyllaDB NoSQL guide](https://www.scylladb.com/learn/nosql/)

### Relevance untuk wiki ini

- 3 halaman konsep baru: [[system-design-fundamentals]],
  [[caching-and-partitioning]], [[sql-vs-nosql]].
- Jalur belajar baru: [[system-design-interview-prep]] — materi interview round
  yang selama ini belum tercakup di [[frontend-developer]] (gap: backend/infra
  knowledge untuk senior-level interviews).

### Catatan kritis

- Materi **tingkat dasar/pengantar** — video sendiri bilang "introductory
  overview"; interview round nyata butuh kedalaman tambahan (replication,
  sharding strategies, message queues, CAP dalam praktik).
- Ditujukan untuk interview umum, bukan spesifik front-end; nilainya sebagai
  pelengkap pemahaman backend/infra seorang full-stack-adjacent engineer.
