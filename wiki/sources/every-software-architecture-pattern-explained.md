---
title: "Every Software Architecture Pattern Explained (Micro-Frontends, BFF, API Gateway, Event Driven)"
type: source
created: 2026-11-07
updated: 2026-11-07
tags: [source, architecture, system-design, video, youtube, micro-frontend, bff, api-gateway, event-driven]
sources:
  - https://youtu.be/2malNzTrMN0
related:
  - "../entities/theseniordev.md"
  - "../concepts/software-architecture-patterns.md"
  - "../concepts/system-design-fundamentals.md"
  - "../concepts/caching-and-partitioning.md"
  - "../concepts/sql-vs-nosql.md"
  - "../learning/system-design-interview-prep.md"
---
# Every Software Architecture Pattern Explained (Micro-Frontends, BFF, API Gateway, Event Driven)

**File:** `archives/every-software-architecture-pattern-explained.md`
**Sumber:** YouTube — https://youtu.be/2malNzTrMN0
**Kanal:** [[theseniordev]] (theSeniorDev)
**Tipe:** Video penjelasan pola arsitektur perangkat lunak (software architecture patterns)
**Catatan:** Transkrip penuh tidak tersedia saat ingest. Rangkuman diturunkan dari judul video + pengetahuan umum keempat pola. Klaim spesifik dari isi video belum terverifikasi.

### Summary

Video ini membahas empat pola arsitektur yang umum dipakai dalam sistem perangkat lunak modern, terutama di era microservices dan front-end yang kompleks:

1. **Micro-frontends** — pecah front-end monolitik menjadi aplikasi kecil yang dapat dikembangkan dan di-deploy independen per tim/domain.
2. **BFF (Backend for Frontend)** — lapisan backend khusus per klien (web/mobile/SPA) yang menyiapkan data siap pakai untuk UI, mengurangi over-fetching.
3. **API Gateway** — pintu masuk tunggal untuk semua request klien ke back-end; menangani routing, autentikasi, rate limiting, transformasi.
4. **Event Driven** — komponen berkomunikasi lewat event asinkron melalui message broker, bukan panggilan sinkron langsung; mendukung loose coupling dan skalabilitas tinggi.

### Keempat pola secara detail (rangkuman umum, belum dikonfirmasi dari video)

#### 1. Micro-frontends

Front-end monolitik dibagi menjadi beberapa micro-frontend, masing-masing milik satu tim dan berfokus pada satu capability bisnis. Setiap micro-frontend dapat menggunakan stack yang berbeda, di-deploy secara independen, dan digabungkan di runtime (module federation, iframe, edge-side include) atau build time.

- **Kelebihan:** tim bekerja independen (tidak saling blokir), deploy kecil & cepat, scale per domain, teknologi bervariasi per kebutuhan.
- **Kekurangan:** duplikasi kode/dependency, ukuran bundle lebih besar jika tidak diatur, konsistensi UX sulit dijaga, integrasi runtime kompleks.
- **Kapan cocok:** organisasi besar dengan banyak tim front-end, domain yang jelas terpisah, kebutuhan deploy independen.

#### 2. BFF (Backend for Frontend)

Satu lapisan backend yang dirancang untuk satu jenis klien tertentu. Klien (mis. SPA web atau aplikasi mobile) hanya melakukan satu panggilan ke BFF-nya, dan BFF bertanggung jawab mengambil dan menggabungkan data dari banyak microservices lalu mengirimkannya dalam format yang pas untuk UI.

- **Kelebihan:** klien sederhana (satu endpoint), data siap pakai untuk UI, mengurangi over-fetching/under-fetching, logika gabungan data dipindahkan dari klien ke server.
- **Kekurangan:** banyak BFF yang harus di-maintain (satu per platform), potensi duplikasi logika antar BFF, menjadi titik tunggal gagal per platform.
- **Kapan cocok:** banyak platform klien dengan kebutuhan data berbeda, front-end kompleks yang perlu data dari banyak layanan.

#### 3. API Gateway

Pintu masuk tunggal untuk semua request klien menuju back-end (biasanya sekelompok microservices). Gateway menangani cross-cutting concern: routing ke layanan tujuan, autentikasi/otorisasi, rate limiting, SSL termination, dan transformasi request/response.

- **Kelebihan:** klien tidak perlu tahu struktur back-end dalam, satu titik kontrol keamanan & monitoring, mudah menambahkan/mengubah layanan tanpa mengubah klien.
- **Kekurangan:** menjadi bottleneck & titik tunggal gagal, latency tambahan (satu lompatan lebih), konfigurasi kompleks saat banyak layanan.
- **Kapan cocok:** sistem microservices dengan banyak klien, kebutuhan keamanan terpusat, banyak versi API yang harus dikelola.

#### 4. Event Driven

Komponen berkomunikasi lewat event (pesan) yang dipublish ke message broker/event bus. Produsen tidak menunggu konsumen; konsumen berlangganat event yang relevan dan merespons secara asinkron.

- **Kelebihan:** loose coupling (produsen tidak tahu konsumen), skalabilitas tinggi, sistem tetap responsif (tidak blokir), mudah menambahkan konsumen baru.
- **Kekurangan:** eventual consistency (data tidak segera konsisten), debugging & pelacakan alur lebih sulit, risiko pesan duplikat & urutan event, operasi broker tambahan.
- **Kapan cocok:** sistem yang butuh reaktifitas tinggi, alur bisnis yang bisa dipecah menjadi event, banyak konsumen yang merespons satu peristiwa.

### Hubungan antar pola

| Pola | Peran utama | Biasa dipakai bersama |
|---|---|---|
| API Gateway | Entry point umum ke back-end | BFF, microservices |
| BFF | Backend khusus per klien | API Gateway (routing ke BFF) |
| Micro-frontends | Front-end yang terpecah per domain | BFF / API Gateway (penggabung data) |
| Event Driven | Komunikasi asinkron lintas domain | Micro-frontends back-end, BFF |

Contoh: klien mengakses **API Gateway** → gateway route ke **BFF** yang spesifik untuk platform ts → BFF mengumpulkan data dari beberapa layanan back-end yang berkomunikasi lewat **Event Driven** → hasil dikirim ke **micro-frontend** yang sesuai.

### Relevansi untuk wiki ini

- [[system-design-fundamentals]] — pola arsitektur adalah materi inti system design interview (scaling, trade-off konsistensi, load balancing).
- [[caching-and-partitioning]] — micro-frontend adalah partisi front-end; BFF/gateway adalah titik kontrol caching data.
- [[sql-vs-nosql]] — event-driven sering berpasangan dengan NoSQL/message store; partisi data lintas domain memengaruhi pilihan database.
- [[learning/system-design-interview-prep]] — keempat pola ini adalah topik wawancara sistem skala besar.

### Catatan kritis

- **Konten video tidak terverifikasi secara langsung** — transkrip tidak tersedia saat ingest; rangkuman di atas adalah representasi umum dari keempat pola, bukan isi video kata demi kata. Jangan kutip contoh kasus, durasi, atau angka spesifik dari video ini sebagai fakta.
- Durasi, jumlah chapter, dan contoh studi casus yang dibahas dalam video **tidak diketahui** saat ingest.
- [[theseniordev]] memiliki gaya framing angka tanpa sumber data (lihat catatan di entity-nya); terapkan hal yang sama pada video ini bila isinya mengandung angka/statistik.
