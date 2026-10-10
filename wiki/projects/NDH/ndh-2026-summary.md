---
title: NDH 2026 - Network Data Hub Summary
type: source
created: 2026-09-27
updated: 2026-09-28
tags: [ndh, data-governance, telkomsel, bangunindo, project-summary]
sources: [Proposal NDH 2026.pdf, Pra Kom NDH 2026.pdf]
status: active
priority: high
---

# NDH 2026 — Network Data Hub Summary

> **PT Bangunindo Teknusa Jaya** → **Telkomsel**
> *The Strategic Data Intelligence & Activation Hub*

---

## 1. Project Overview (baca)

NDH (Network Data Hub) adalah platform **data governance** untuk Telkomsel — sebuah pusat kendali untuk mengelola, memahami, dan memanfaatkan seluruh aset data di ekosistem network. 

### Apa itu Data Governance?

Bayangkan sebuah perpustakaan raksasa. Tanpa sistem, buku-buku berserakan, tidak ada katalog, tidak tahu siapa penulisnya, tidak tahu buku mana yang masih dipinjam. **Data governance** adalah sistem perpustakaan itu — mulai dari cara buku didaftarkan, siapa yang bertanggung jawab, bagaimana cara meminjam, hingga bagaimana cara menemukan buku yang tepat.

Dalam konteks Telkomsel, "buku" adalah data (pulsa, kuota, pelanggan, jaringan), dan NDH adalah "sistem perpustakaan" yang memastikan data itu terkelola dengan baik.

### Mengapa NDH Penting? (baca)

Tanpa NDH:
- Tim A dan Tim B bisa punya angka yang berbeda untuk metrik yang sama (misal: Churn Rate)
- Data engineer harus mendaftarkan lineage (jejak data) satu per satu secara manual
- Kalau ada error di dashboard, baru diketahui setelah user komplain
- Business user harus minta tolong data analyst untuk setiap query

Dengan NDH:
- Satu sumber kebenaran (Single Source of Truth) untuk semua metrik
- Lineage terbentuk otomatis dari pipeline yang berjalan
- Business user bisa eksplorasi data sendiri tanpa SQL

### Evolusi NDH

```
NDH 2025 (Foundation)              NDH 2026 (Intelligence)
─────────────────────              ────────────────────────
Data Catalog & Metadata      →     Automated Lineage
Access Control               →     Semantic Layer
Basic Data Lineage           →     AI-Assisted Intelligence
Governance Foundation        →     Self-Service Exploration
```

### Target Outcomes

| Outcome | Artinya | Contoh |
|---------|---------|--------|
| **Trusted** | Data akurat, konsisten, dapat diandalkan | Dashboard menampilkan angka yang benar |
| **Traceable** | Jejak data lengkap dari sumber hingga konsumsi | Tahu dari mana data ini berasal |
| **Understandable** | Konteks data jelas untuk semua role | Business user paham arti setiap kolom |
| **Actionable** | Data siap digunakan untuk keputusan bisnis | Langsung bisa diambil tindakan |

---

## 2. Istilah Teknis (Glossary)

Sebelum masuk ke detail, berikut istilah-istilah yang sering muncul:

| Istilah | Penjelasan Singkat | Analogi |
|---------|-------------------|---------|
| **Lineage** | Jejak perjalanan data — dari mana asalnya, ke mana mengalir, transformasi apa yang dialami | Peta perjalanan paket dari gudang ke rumah |
| **Metadata** | Data tentang data — nama tabel, tipe kolom, siapa pemiliknya, kapan terakhir diupdate | Label pada botol (isi, tanggal kadaluarsa, pabrik) |
| **Data Catalog** | Daftar semua aset data yang ada di organisasi | Katalog barang di gudang |
| **Semantic Layer** | Terjemahan istilah teknis ke bahasa bisnis — misal kolom `churn_flag` menjadi "Pelanggan Berhenti" | Kamus Indonesia-Inggris untuk data |
| **Node** | Unit terkecil dalam graph lineage — bisa berupa tabel, kolom, pipeline, atau datasource | Titik di peta yang terhubung dengan garis |
| **Edge** | Hubungan antar node — misal: tabel A → tabel B (data mengalir dari A ke B) | Garis penghubung antar titik di peta |
| **NiFi** | Apache NiFi — tool untuk mengelola aliran data (ETL pipeline) | Pipa air yang mengalirkan data dari satu tempat ke tempat lain |
| **ETL** | Extract, Transform, Load — proses mengambil data, mengolahnya, lalu menyimpannya | Pabrik yang mengolah bahan mentah menjadi produk jadi |
| **Pipeline** | Serangkaian proses yang mengalirkan data dari source ke destination | Rute perjalanan dari kota A ke kota B |
| **DAG** | Directed Acyclic Graph — struktur data yang hubungannya satu arah dan tidak ada siklus | Pohon cabang — cabang tidak kembali ke akar |
| **OpenLineage** | Standar terbuka untuk mengirim metadata lineage dari pipeline ke platform governance | Bahasa universal agar semua pipeline bisa "berbicara" dengan NDH |
| **Blast Radius** | Jangkauan dampak ketika ada perubahan atau error pada data | Efek domino — satu data rusak, dashboard mana saja yang terpengaruh |
| **Semantic Layer** | Lapisan yang menerjemahkan struktur teknis (tabel/kolom) ke istilah bisnis | Menu restoran — user tidak perlu tahu cara masak, cukup pilih menu |
| **Data Contract** | Perjanjian formal tentang bagaimana data harus dikelola dan dikonsumsi | Kontrak sewa — ada hak dan kewajiban antara provider dan consumer |
| **Steward** | Orang yang bertanggung jawab menjaga kualitas dan konsistensi data | Pustakawan yang menjaga perpustakaan tetap teratur |

---

## 3. Problem & Scope per Phase

### Phase 1: Foundation (Bulan 1-3)

> *"Bangun fondasi — hubungkan, temukan, dan jejak data"*

#### Problem

| # | Problem | Dampak |
|---|---------|--------|
| 1 | Lineage masih manual, tidak mengikuti perubahan pipeline | Data out-of-date, susah audit |
| 2 | Tidak ada mekanisme impact analysis | Baru sadar data rusak setelah komplain |
| 3 | Metadata belum lengkap dan tidak terstruktur | Sulit menemukan data yang tepat |

#### Solusi (Scope of Work)

| # | Scope | Apa yang Dikerjakan |
|---|-------|---------------------|
| 01 | **Automated Mapping** | Bangun Legacy Bridge untuk integrasi sistem lama (Quincy, Melody), buat API & Webhook connector, implementasi aturan Data Contract Policy, bangun modul Metadata Scanner & Crawler otomatis |
| 02 | **Field-Level Lineage** | Bangun SQL Parser untuk Postgres & ClickHouse, buat Manual Stitching (drag-and-drop UI) untuk logika transformasi kompleks, implementasi Metadata Completeness Tagging |
| 03 | **Impact Analysis & Alerting** | Bangun Monitoring & Audit Trail, buat Alerting Flow (Email & Telegram Bot), inisiasi Simulation Engine untuk simulasi dampak risiko |

#### FE Relevance

Dari sisi Frontend, Phase 1 membutuhkan:
- **Registration Form** — multi-step wizard untuk mendaftarkan pipeline
- **Agent Status Dashboard** — real-time monitoring status crawling
- **Lineage Visualization** — graph untuk menampilkan hubungan antar data
- **Alerting UI** — tampilan notifikasi dan konfigurasi alert

---

### Phase 2: Action & Insight (Bulan 4-6)

> *"Percepat eksplorasi — buat data lebih mudah dipahami dan digunakan"*

#### Problem

| # | Problem | Dampak |
|---|---------|--------|
| 4 | Informasi teknis dan dokumentasi bisnis terpisah | User non-teknis bingung |
| 5 | Tidak ada self-service exploration | Semua request ke Data Engineer |
| 6 | Lineage rendering belum optimal untuk data kompleks | UI lag, user frustrasi |

#### Solusi (Scope of Work)

| # | Scope | Apa yang Dikerjakan |
|---|-------|---------------------|
| 04 | **Transformation Docs** | Bangun Centralized Registry untuk dokumentasi transformasi, integrasi Business Rules ke dalam sistem lineage |
| 05 | **High-Perf Rendering** | Implementasi SVG/HTML5 Canvas untuk rendering cepat, Lazy Loading untuk data besar, maksimal 9 lapisan koneksi |
| 06 | **Data Exploration** | Bangun Multi-Database Unified Framework, buat Dynamic Query Interface (SQL + GUI),Develop Exploration Workspace & Save Engine, bangun Use Case Categorization Engine |

#### FE Relevance

Dari sisi Frontend, Phase 2 membutuhkan:
- **Graph Canvas** — rendering lineage dengan SVG/HTML5 Canvas, zoom/pan/scroll
- **Query Editor** — SQL editor + GUI builder untuk business user
- **Exploration Workspace** — sandbox untuk eksplorasi data lintas database
- **Use Case Manager** — UI untuk menyimpan dan mengkategorikan hasil eksplorasi

---

### Phase 3: Intelligence & Governance (Bulan 7-9)

> *"Aktifkan intelligence — data bisa bertindak sendiri"*

#### Problem

| # | Problem | Dampak |
|---|---------|--------|
| 7 | Tidak ada korelasi otomatis antar departemen | Insight terisolasi |
| 8 | User tidak paham istilah teknis | Kesalahan interpretasi data |
| 9 | Platform belum teradopsi secara optimal | Fitur sudah jadi tapi tidak dipakai |

#### Solusi (Scope of Work)

| # | Scope | Apa yang Dikerjakan |
|---|-------|---------------------|
| 07 | **Governed Lineage** | Implementasi Health Monitoring, buat Semantic Lineage dan Business Lineage |
| 08 | **Semantic Layer** | Bangun AI Auto Deskripsi Metadata, Centralized Metrics Definitions, Virtual Business Data Model, integrasi IBM Security Verify |
| 09 | **Application Adoption** | Update dokumentasi, sosialisasi ke user, sharing session, knowledge transfer |

#### FE Relevance

Dari sisi Frontend, Phase 3 membutuhkan:
- **Semantic Layer UI** — interface untuk manage business glossary dan metrics
- **AI Assistant** — chatbot untuk query data dengan bahasa natural
- **Dashboard Kesehatan** — monitoring lineage health dan SLA
- **Adoption Dashboard** — track penggunaan platform oleh user

---

## 4. Layer Architecture

### Overview

Arsitektur NDH terdiri dari 4 layer, dari data mentah hingga insight cerdas:

```
┌─────────────────────────────────────────────────────────┐
│                    AI LAYER                              │
│         "Otak" yang memahami dan merekomendasikan        │
├─────────────────────────────────────────────────────────┤
│                    CORE LAYER                            │
│         "Jantung" — tempat semua data dan logika         │
├─────────────────────────────────────────────────────────┤
│                 EXTRACTION LAYER                         │
│         "Tangan" — mengambil data dari berbagai sumber   │
├─────────────────────────────────────────────────────────┤
│                   SOURCES LAYER                          │
│         "Sumber" — tempat data asli berada               │
└─────────────────────────────────────────────────────────┘
```

### Layer 1: Sources (Sumber Data)

Ini adalah tempat data asli berada — database, pipeline ETL, aplikasi legacy, dan tools BI.

**Contoh di Telkomsel:**
- **Database**: Postgres, ClickHouse
- **Pipeline**: Apache NiFi, Kafka
- **Legacy Apps**: Quincy, Melody
- **BI Tools**: Tableau, Power BI

**Yang perlu diwaspadai:** Setiap sumber data punya format dan cara akses yang berbeda. NDH harus bisa "berbicara" dengan semua sumber ini.

### Layer 2: Extraction (Pengambilan Data)

Layer ini bertugas mengambil metadata dari Sources dan memprosesnya.

**Komponen:**
- **Scheduler** — menjadwalkan kapan crawling dilakukan
- **Worker** — memproses data yang sudah diambil
- **Crawler** — mengambil metadata dari sumber data
- **Agents** — koneksi langsung ke tools (NiFi agent, dbt agent, dll)

**Yang perlu diwaspadai:** NiFi punya arsitektur yang kompleks (deep nesting, process group di dalam process group). Crawling harus hati-hati agar tidak timeout.

### Layer 3: Core (Inti Aplikasi)

Ini adalah jantung NDH — tempat semua metadata disimpan, diproses, dan ditampilkan.

**Komponen:**
- **Frontend** — UI yang kamu pakai (ini bagianmu!)
- **Backend** — logika bisnis, API
- **Database** — penyimpanan metadata (PostgreSQL + JSONB)
- **Semantic Layer** — penerjemah istilah teknis ke bahasa bisnis

**Yang perlu diwaspadai:** Frontend harus bisa menampilkan graph lineage yang kompleks dengan performa baik. Gunakan lazy loading dan virtual scroll.

### Layer 4: AI (Kecerdasan Buatan)

Layer ini menambahkan "otak" ke NDH — mulai dari auto-generate deskripsi hingga korelasi lintas departemen.

**Komponen:**
- **AI Assistant** — natural language query
- **AI Processing** — analisis dan enrichmen metadata
- **AI Insights** — rekomendasi dan deteksi anomali

**Yang perlu diwaspadai:** AI tidak selalu benar. Perlu mekanisme "human-in-the-loop" untuk verifikasi.

### Interaksi Antar Layer

```
Sources → Extraction → Core → AI
              │          │       │
              │          │       └── Rekomendasi, korelasi, anomaly
              │          └── Metadata tersimpan, lineage terbentuk
              └── Metadata diambil dari berbagai sumber
```

**Untuk Frontend Engineer:** Kamu bekerja di **Core Layer** (Frontend) tapi perlu memahami semua layer karena UI-mu akan menampilkan data dari semua layer.

---

## 5. Technical Deep Dive (Simplified)

### Bagaimana Lineage Terbentuk?

```
1. Pipeline berjalan (misal: Airflow job)
       │
       ▼
2. Pipeline mengirim event ke NDH (OpenLineage format)
       │
       ▼
3. NDH menerima event, menyimpan sebagai node dan edge
       │
       ▼
4. Frontend menampilkan graph lineage
```

**Analogi:** Seperti GPS yang melacak perjalanan paket. Setiap kali paket berpindah gudang, GPS mengirim update. NDH melakukan hal yang sama untuk data.

### Apa itu Graph DAG?

```
Tabel A ────► Tabel B ────► Tabel C
  │                              │
  └──────────► Tabel D ◄─────────┘
```

- **Node** = Titik (tabel, kolom, pipeline)
- **Edge** = Garis penghubung (arah data mengalir)
- **DAG** = Arah garis tidak ada siklus (A→B→C, bukan A→B→A)

**Mengapa DAG?** Karena data mengalir satu arah — dari source ke destination. Tidak mungkin data dari A ke B lalu kembali ke A (itu akan membuat data ganda).

### Bagaimana NiFi Crawling Bekerja?

NiFi punya struktur yang kompleks:

```
Process Group Level 1
├── Process Group Level 2
│   ├── Processor A
│   ├── Processor B
│   └── Process Group Level 3
│       ├── Processor C
│       └── Processor D
└── Processor E
```

**Crawling Algorithm:**
1. **Hierarchical Discovery** — DFS (Depth-First Search) untuk menemukan semua node di semua level
2. **Port Stitching** — Hubungkan node antar level
3. **Pipeline Isolation** — Pisahkan pipeline yang saling terhubung
4. **Classification** — Tentukan mana source, target, dan proses

**Untuk Frontend:** Kamu tidak perlu implement algoritma ini (backend yang kerja), tapi perlu memahami bahwa data yang ditampilkan bisa sangat kompleks dan berlapis.

### Bagaimana Semantic Layer Bekerja?

```
Tanpa Semantic Layer:
├── User: "Berapa Churn Rate bulan lalu?"
├── Analyst: Buka SQL editor, tulis query manual
└── Hasil: Angka bisa beda tergantung query

Dengan Semantic Layer:
├── User: Klik "Churn Rate" di dashboard
├── System: Ambil rumus dari Semantic Layer
└── Hasil: Angka konsisten di semua dashboard
```

**Mengapa Penting?** Karena tanpa Semantic Layer, setiap orang bisa menulis query yang berbeda untuk metrik yang sama. Dengan Semantic Layer, rumusnya sudah ditentukan dan terpusat.

---

## 6. Tugas Rama (FE Analysis)

Dua fitur utama yang menjadi tanggung jawab Frontend:

### 6.1 Registration Data Contract Policy

#### Apa ini?

Flow di mana pipeline/ETL/tools didaftarkan ke NDH. User mengisi informasi pipeline, agent mencoba crawling otomatis, dan jika gagal, user bisa daftar manual via API/Webhook.

#### Flow

```
User isi form → Agent crawling → [Berhasil] → Kontrak ditandatangani
                                → [Gagal]   → Daftar manual via API/Webhook
```

#### Yang Harus Dibangun (FE)

| Component | Fungsi |
|-----------|--------|
| **Registration Form** | Multi-step wizard — input nama pipeline, tipe, connection string, credential |
| **Agent Status Dashboard** | Real-time status crawling via WebSocket/SSE |
| **Contract Summary** | Review kontrak sebelum ditandatangani |
| **API/Webhook Template** | Tampilkan template API + akses Webhook |
| **Policy Config UI** | Konfigurasi aturan Data Contract Policy |

#### FE Challenges

| Challenge | Solusi |
|-----------|--------|
| Multi-step form kompleks | Wizard pattern dengan progress indicator |
| Real-time status | WebSocket/SSE untuk live update |
| Agent gagal | Fallback UI ke manual registration |
| Credential security | Jangan store plaintext, gunakan vault |
| Contract state | State machine (draft → pending → active) |

#### Component Structure

```
pages/registration/
├── index.vue              # Registration form
├── [id]/
│   ├── status.vue         # Agent status dashboard
│   ├── contract.vue       # Contract summary
│   └── webhook.vue        # Webhook configuration
└── components/
    ├── PipelineForm.vue
    ├── AgentStatus.vue
    ├── ContractCard.vue
    └── PolicyConfig.vue
```

---

### 6.2 Basic Simulation Engine

#### Apa ini?

Fitur untuk mensimulasikan dampak risiko sebelum perubahan data dilakukan. Misal: "Apa yang terjadi jika kolom X dihapus?" — sistem akan menampilkan semua aset yang terdampak.

#### Flow

```
User pilih skenario → Konfigurasi parameter → Run simulation
                                                    │
                                                    ▼
                                            Lihat hasil:
                                            ├── Blast Radius Map
                                            ├── Affected Assets
                                            ├── Risk Score
                                            └── Recommendation
```

#### Yang Harus Dibangun (FE)

| Component | Fungsi |
|-----------|--------|
| **Simulation Dashboard** | Visualisasi blast radius & impact |
| **What-If Builder** | Form untuk konfigurasi skenario simulasi |
| **Impact Result Viewer** | Tabel + graph + severity indicator |
| **Risk Score Card** | Skor risiko (Critical/High/Low) dengan color coding |
| **Affected Assets List** | Daftar aset terdampak, sortable & filterable |

#### FE Challenges

| Challenge | Solusi |
|-----------|--------|
| Graph visualization kompleks | D3.js / vis.js / sigma.js |
| Real-time simulation | Async processing dengan loading state |
| Large dependency graph | Lazy loading, pagination, virtual scroll |
| What-if scenario | State machine untuk simulasi flow |
| Risk scoring UI | Color-coded components, accessible |

#### Component Structure

```
pages/simulation/
├── index.vue                 # Simulation dashboard
├── [scenario]/
│   ├── configure.vue         # Scenario configuration
│   ├── results.vue           # Simulation results
│   └── blast-radius.vue      # Visual blast radius
└── components/
    ├── BlastRadiusGraph.vue
    ├── WhatIfBuilder.vue
    ├── ImpactTable.vue
    ├── RiskScoreCard.vue
    └── SimulationTimeline.vue
```

---

### 6.3 Analisa: Phase 1 atau Phase 3?

#### Registration Data Contract Policy

**Status di document:** Phase 1 — Automated Mapping (SOW 01)

**Analisa:**
- ✅ **Masuk Phase 1** — ini benar karena Registration adalah fondasi. Tanpa pipeline terdaftar, tidak ada data yang bisa di-lineage. Ini harus dibangun duluan.

#### Basic Simulation Engine

**Status di document:** Phase 1 — Impact Analysis & Alerting (SOW 03)

**Analisa:**
- ⚠️ **Seharusnya Phase 2 atau 3** — berikut argumennya:

**Mengapa bukan Phase 1?**
1. Simulation Engine membutuhkan **lineage yang sudah matang** — tanpa lineage lengkap, simulasi tidak akurat
2. Fitur ini **bukan fondasi** — ini adalah fitur lanjutan yang bergantung pada data dari Phase 1
3. **Complexity tinggi** — blast radius visualization + risk scoring membutuhkan waktu implementasi yang signifikan

**Seharusnya:**
- **Monitoring & Audit Trail** → Phase 1 ✅ (ini memang fondasi)
- **Alerting Flow** → Phase 1 ✅ (notifikasi dasar perlu ada di awal)
- **Simulation Engine** → **Phase 2** (setelah lineage matang)
- **Blast Radius + Risk Scoring** → **Phase 3** (fitur intelligent, butuh AI)

**Kesimpulan:**
> Registration Data Contract Policy **masuk Phase 1** — sudah tepat.
> Basic Simulation Engine **seharusnya Phase 2/3** — document menempatkan di Phase 1, tapi secara teknis membutuhkan lineage yang sudah matang terlebih dahulu.

---

## Summary

NDH 2026 adalah proyek **enterprise-scale data governance** untuk Telkomsel. Dari perspektif Frontend Engineer:

1. **Phase 1** — Registration form, agent status dashboard, lineage visualization basic
2. **Phase 2** — Graph canvas (SVG/HTML5), query editor, exploration workspace
3. **Phase 3** — Semantic layer UI, AI assistant, adoption dashboard

Tugas utama Rama:
- **Registration Data Contract Policy** (Phase 1) — multi-step wizard, real-time status, contract management
- **Simulation Engine** (seharusnya Phase 2/3) — blast radius visualization, what-if scenario, risk scoring

Kedua fitur membutuhkan **form handling**, **real-time updates**, dan **advanced graph visualization**.

---

*Last updated: 2026-09-28*
*Sources: Proposal NDH 2026, Pra Kom NDH 2026*
