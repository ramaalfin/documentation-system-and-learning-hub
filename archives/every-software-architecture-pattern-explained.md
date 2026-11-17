---
title: "Every Software Architecture Pattern Explained (Micro-Frontends, BFF, API Gateway, Event Driven)"
type: source
created: 2026-11-07
tags: [source, architecture, system-design, video, youtube, transcript-unavailable]
---

# Every Software Architecture Pattern Explained (Micro-Frontends, BFF, API Gateway, Event Driven)

**File:** `archives/every-software-architecture-pattern-explained.md` (dipindah setelah ingest)
**Sumber:** YouTube — https://youtu.be/2malNzTrMN0
**Kanal:** [[theseniordev]] (theSeniorDev)
**Judul:** Every Software Architecture Pattern Explained (Micro-Frontends, BFF, API Gateway, Event Driven)
**Tipe:** Video penjelasan pola arsitektur perangkat lunak (software architecture patterns)
**Catatan:** Transkrip penuh tidak tersedia saat ingest (youtube-transcript-api tidak dapat dijalankan di lingkungan ini). Rangkuman di bawah diturunkan dari judul video + pengetahuan umum tentang keempat pola yang disebutkan. Klaim spesifik dari isi video (durasi, chapter, contoh kasus, angka) **belum terverifikasi** — traktur sebagai panduan awal, bukan kutipan langsung.

### Ringkasan umum keempat pola (berdasarkan pengetahuan umum, belum dikonfirmasi dari video)

Video ini menjelaskan empat pola arsitektur yang sering dipakai dalam sistem modern:

1. **Micro-frontends** — membagi front-end monolitik menjadi beberapa aplikasi kecil yang dapat dikembangkan, di-deploy, dan di-scale secara independen oleh tim yang berbeda. Setiap micro-frontend biasanya menangani satu domain/bisnis capability dan disatukan di runtime (via module federation, iframe, atau edge-side include) atau build time.
2. **BFF (Backend for Frontend)** — lapisan backend yang dirancang khusus untuk satu jenis klien (mis. web vs mobile vs SPA), sehingga klien hanya perlu satu panggilan API untuk membutuhkan data yang sudah diformat sesuai kebutuhan UI-nya. Mengurangi over-fetching/under-fetching dan memindahkan logika gabungan data dari klien ke server.
3. **API Gateway** — pintu masuk tunggal untuk semua request klien ke sistem back-end (biasanya microservices). Melakukan routing, autentikasi, rate limiting, SSL termination, dan transformasi request/response. Klien tidak berkomunikasi langsung dengan setiap microservice.
4. **Event Driven** — komponen berkomunikasi lewat event (pesan) melalui message broker/event bus, bukan panggilan sinkron langsung. Produsen mem-publish event, konsumen berlangganan dan merespons secara asinkron. Mendukung loose coupling, skalabilitas tinggi, dan reaktifitas, tapi menambah kompleksitas (eventual consistency, debugging sulit, ordering/duplikasi).

### Hubungan antar pola (rasionil umum)

- **API Gateway** vs **BFF**: gateway adalah entry point umum untuk semua klien; BFF adalah backend khusus per klien. Keduanya boleh dipakai bersama: gateway routing ke BFF per platform.
- **Micro-frontends** biasanya butuh **BFF** atau **API Gateway** untuk menyatukan data dari banyak back-end sebelum dikirim ke front-end yang terpecah.
- **Event Driven** cocok untuk back-end micro-frontends/BFF yang perlu sinkronisasi data lintas domain secara asinkron tanpa blokir UI.

### Relevansi untuk wiki ini

- [[system-design-fundamentals]] — pola arsitektur adalah materi system design interview (load balancing, scaling, trade-off konsistensi).
- [[caching-and-partitioning]] — relevan saat membagi sistem (micro-frontend = partisi front-end; BFF/gateway = titik kontrol caching).
- [[sql-vs-nosql]] — event-driven sering berpasangan dengan NoSQL/message store; partisi data lintas domain.
- [[learning/system-design-interview-prep]] — pola-pola ini adalah topik wawancara sistem skala besar.

### Catatan kritis

- **Konten video tidak terverifikasi secara langsung** — transkrip tidak tersedia; rangkuman di atas adalah representasi umum dari keempat pola, bukan isi video kata demi kata. Jangan kutip contoh kasus atau angka spesifik dari video ini sebagai fakta.
- Durasi, jumlah chapter, dan contoh studi kasus yang dibahas dalam video **tidak diketahui** saat ingest.
