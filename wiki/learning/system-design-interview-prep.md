---
title: "System Design Interview Prep"
type: learning
created: 2026-10-12
updated: 2026-12-11
tags: [learning, system-design, interview, career, distributed-systems]
status: active
priority: medium
sources: [../sources/i-aced-technical-interviews-system-design-basics.md]
related:
  - "../sources/i-aced-technical-interviews-system-design-basics.md"
  - "../concepts/system-design-fundamentals.md"
  - "../concepts/caching-and-partitioning.md"
  - "../concepts/sql-vs-nosql.md"
  - "../concepts/high-concurrency-counters.md"
  - "../sources/belajar-system-design-likes-system.md"
  - "../career/frontend-developer.md"
---

# System Design Interview Prep

Jalur belajar system design untuk technical interview (system design round) —
melengkapi gap karir di [[frontend-developer]] yang selama ini fokus
framework/UI tanpa materi backend/infra.

## Goals

- [x] Paham dasar distributed system, CAP, load balancing
- [x] Paham caching strategies (write-through/around/back, eviction)
- [x] Paham SQL vs NoSQL, ACID, indexing
- [x] Paham partitioning + consistent hashing
- [ ] Latihan mendesain 3 sistem end-to-end (URL shortener, news feed, chat)
- [x] Studi kasus pertama: Likes System (hot row → Redis buffer → eventual consistency)
- [ ] Baca 1 sumber mendalam (ByteByteGo crash course)
- [ ] Mock interview system design

## Skills

### Distributed Systems & CAP
- Level: Beginner → Intermediate
- Progress: 60%
- Resources: [[system-design-fundamentals]]
- Notes: "Scalability/reliability/availability/efficiency, nines, CAP CP vs AP, LB algorithms + SPOF. Perlu latihan framing requirement."

### Caching
- Level: Beginner
- Progress: 50%
- Resources: [[caching-and-partitioning]]
- Notes: "Paham strategi write & eviction; belum praktik Redis langsung."

### Databases (SQL vs NoSQL + Indexing)
- Level: Beginner → Intermediate
- Progress: 55%
- Resources: [[sql-vs-nosql]]
- Notes: "Paham perbandingan, ACID, index trade-off; perlu latihan memilih DB dari requirement."

### Partitioning & Consistent Hashing
- Level: Beginner
- Progress: 40%
- Resources: [[caching-and-partitioning]]
- Notes: "Konsep jelas (hash ring); perlu gambar/diagram sendiri dari ingatan."

### End-to-end Design Practice
- Level: Beginner
- Progress: 15%
- Resources: [[belajar-system-design-likes-system]], [[high-concurrency-counters]]
- Notes: "Likes System selesai dibaca; sudah bisa menjelaskan hot row, Redis INCR, worker flush, dan trade-off eventual consistency. Perlu latihan menulis jawaban sendiri + menambah idempotensi/crash recovery."

## Milestones

- [x] Milestone 1: Selesai 3 halaman konsep dasar system design (2026-10-12)
- [ ] Milestone 2: Baca ByteByteGo crash course + catat versi sendiri (Target: 2026-10-26)
- [ ] Milestone 3: Desain 3 sistem klasik tertulis (Target: 2026-11-09)
- [ ] Milestone 4: Mock interview / jelaskan desain ke orang lain (Target: 2026-11-23)

## Resources

### Dari source ini
- [[i-aced-technical-interviews-system-design-basics]] — video utama (transcript)
- [ByteByteGo: crash course on distributed systems](https://blog.bytebytego.com/p/a-crash-course-on-distributed-systems)
- [Splunk: distributed systems](https://www.splunk.com/en_us/blog/learn/distributed-systems.html)
- [Wikipedia: CAP theorem](https://en.wikipedia.org/wiki/CAP_theorem)
- [ScyllaDB: CAP theorem glossary](https://www.scylladb.com/glossary/cap-theorem/)
- [AWS: Elastic Load Balancing](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/introduction.html)
- [IBM: Redis overview](https://www.ibm.com/topics/redis)
- [ScyllaDB: NoSQL guide](https://www.scylladb.com/learn/nosql/)

### Wiki
- [[system-design-fundamentals]] — distribusi, CAP, load balancing
- [[caching-and-partitioning]] — cache + partitioning + consistent hashing
- [[sql-vs-nosql]] — pilihan DB, ACID, indexing
- [[high-concurrency-counters]] — counter panas: Redis buffer + batch flush + eventual consistency
- [[belajar-system-design-likes-system]] — studi kasus Likes System (Code Kyra)

## Progress Log

### 2026-12-11
- Ingest studi kasus Likes System dari Code Kyra (2026-02-14)
- Menambah konsep high-concurrency-counters: hot row, Redis INCR, worker batch flush, eventual consistency, checklist production
- Latihan end-to-end pertama dimulai (progress 15%)

### 2026-10-12
- Ingest source video Kiki's Bytes (2024-09-10)
- Membuat 3 halaman konsep: system-design-fundamentals, caching-and-partitioning, sql-vs-nosql
- Alur studi kasus dikuasai: single server → LB → cache → DB choice → index → partitioning
- Sisa: latihan end-to-end + sumber mendalam

## Notes

Video bersifat pengantar ("introductory overview") — cukup untuk fondasi dan
jawaban interview tingkat dasar, tapi perlu sumber tambahan untuk round
serius (replication, message queues, sharding dalam praktik). Interview round
system design menilai **trade-off reasoning**, bukan hafalan komponen.

## Related

- [[frontend-developer]] — karir yang butuh gap ini (senior-level interviews)
- [[i-aced-technical-interviews-system-design-basics]] — source materi
- [[askvue-vue-roadmap]] — jalur belajar lain yang sedang berjalan
