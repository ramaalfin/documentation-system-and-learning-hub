# Siklus Bisnis NMS Akses Internet — Dokumen Hukum, Pelaporan, Manajemen Pengguna & Penyimpanan

> Dokumentasi perspektif bisnis untuk memahami siklus pembayaran, pelaporan analitik, manajemen pengguna, dan penyimpanan arsip.
> Author: ramaalfin | Modul terkait: 14 modul dari 30 modul yang dikerjakan.

---

## SIKLUS 7: DOKUMEN HUKUM & PEMBAYARAN (3 modul)

### Konteks Bisnis

Setelah site beroperasi dan evaluasi SLA selesai, pertanyaan bisnis utamanya adalah: **"Bagaimana cara memastikan provider mendapat pembayaran yang sesuai dengan kinerja mereka?"**

Siklus ini menjawab pertanyaan tersebut melalui tiga modul:
1. **BA Verifikasi** — dokumen formal bukti verifikasi SLA
2. **Reports — Billing** — perhitungan tagihan provider
3. **Reports — Budget Utilization** — utilisasi anggaran

```
┌─────────────────────────────────────────────────────────────────────┐
│                   DOKUMEN HUKUM & PEMBAYARAN                         │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │              EVALUATION REPORTS (Siklus 6)                  │   │
│  │              Skor SLA per site per bulan                    │   │
│  │              + Evaluation Submission (rekon)                │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │              BA VERIFIKASI                                   │   │
│  │              Dokumen formal verifikasi SLA                  │   │
│  │                                                             │   │
│  │  1. Pilih template BA                                       │   │
│  │  2. Pilih periode verifikasi                                │   │
│  │  3. Sistem generate PDF dari data evaluasi                  │   │
│  │  4. Review → Submit → Final                                 │   │
│  │                                                             │   │
│  │  Output: Dokumen PDF resmi untuk kontrak                    │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │              REPORTS — BILLING                               │   │
│  │              Tagihan provider per bulan                      │   │
│  │                                                             │   │
│  │  1. Hitung biaya berdasarkan SLA & utilisasi               │   │
│  │  2. Generate invoice per provider                           │   │
│  │  3. Export ke Excel untuk proses pembayaran                 │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │              REPORTS — BUDGET UTILIZATION                    │   │
│  │              Penggunaan anggaran per provider/proyek         │   │
│  │                                                             │   │
│  │  1. Bandingkan anggaran vs realisasi                        │   │
│  │  2. Identifikasi deviasi                                    │   │
│  │  3. Forecast sisa anggaran                                  │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

### 7.1 BA Verifikasi — Dokumen Formal Verifikasi SLA

**Modul**: `/ba-verifikasi`

BA Verifikasi adalah singkatan dari **Berita Acara Verifikasi** — dokumen formal yang dihasilkan sebagai bukti bahwa proses verifikasi SLA antara Provider/ISP dan pengelola jaringan (NMT) telah dilaksanakan untuk suatu periode tertentu.

#### Mengapa BA Verifikasi Penting?

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│  Tanpa BA Verifikasi                                                │
│  ┌──────────────────┐                                               │
│  │ Evaluasi SLA     │                                               │
│  │ (hanya angka)    │                                               │
│  └──────────────────┘                                               │
│         │                                                           │
│         │ Tidak ada bukti formal                                    │
│         ▼                                                           │
│  ┌──────────────────┐                                               │
│  │ Sengketa kontrak │  "Siapa yang benar?"                         │
│  │ Tidak ada dasar  │  "Kapan evaluasi dilakukan?"                 │
│  │ hukum            │  "Siapa yang menandatangani?"                │
│  └──────────────────┘                                               │
│                                                                     │
│  Dengan BA Verifikasi                                               │
│  ┌──────────────────┐                                               │
│  │ Evaluasi SLA     │                                               │
│  │ (angka + data)   │                                               │
│  └──────────────────┘                                               │
│         │                                                           │
│         ▼                                                           │
│  ┌──────────────────┐                                               │
│  │ BA Verifikasi    │  Dokumen PDF resmi:                          │
│  │ (dokumen hukum)  │  ├── Periode verifikasi                      │
│  │                  │  ├── Daftar site yang dievaluasi             │
│  │                  │  ├── Skor SLA per site                       │
│  │                  │  ├── Tanda tangan pihak berwenang            │
│  │                  │  └── Timestamp pembuatan                     │
│  └──────────────────┘                                               │
│         │                                                           │
│         ▼                                                           │
│  ┌──────────────────┐                                               │
│  │ Dasar hukum      │  Jika ada sengketa:                          │
│  │ pembayaran       │  "BA ini membuktikan evaluasi sudah           │
│  │                  │   dilakukan pada [tanggal]"                   │
│  └──────────────────┘                                               │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

#### Alur Pembuatan BA

```
┌─────────────────────────────────────────────────────────────────────┐
│                   PEMBUATAN BA VERIFIKASI                            │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  1. PILIH TEMPLATE                                           │   │
│  │     └── Template fisik dokumen (layout, logo, format)        │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  2. KONFIGURASI                                              │   │
│  │     ├── Pilih periode verifikasi (contoh: Januari 2026)     │   │
│  │     ├── Pilih provider                                       │   │
│  │     ├── Pilih kontrak terkait                                │   │
│  │     └── Isi judul/perihal surat                              │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  3. GENERATE PDF                                             │   │
│  │     └── Sistem mengambil data evaluasi dari Siklus 6         │   │
│  │         → Mengisi template dengan data aktual                │   │
│  │         → Menghasilkan file PDF                              │   │
│  │         → Status: Processing → Download File                 │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  4. REVIEW & SUBMIT                                          │   │
│  │     ├── Download PDF → review isinya                         │   │
│  │     ├── Jika OK → Submit                                     │   │
│  │     │   └── Status: Start → Final                            │   │
│  │     └── Jika ada masalah → Edit & Generate Ulang             │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

#### Status Versioning

| Status | Keterangan | Kapan Digunakan |
|--------|------------|-----------------|
| **Start** | Versi awal, masih bisa direvisi | Saat BA baru dibuat |
| **Final** | Sudah final, tidak bisa diubah | Setelah review dan disetujui |
| **Final Direct** | Langsung final tanpa melalui start | Untuk BA yang sudah pasti benar |

#### Hubungan dengan Siklus Sebelumnya

```
Siklus 6: Evaluasi & Rekonsiliasi
    │
    │ Data evaluasi SLA (skor per site)
    ▼
Siklus 7: BA Verifikasi
    │
    │ Dokumen PDF formal
    ▼
Siklus 7: Billing
    │
    │ Tagihan provider
    ▼
Pembayaran
```

---

### 7.2 Reports — Billing

**Modul**: `/reports/billing`

Modul Billing menghitung **tagihan yang harus dibayarkan kepada provider** berdasarkan kinerja SLA yang sudah dievaluasi.

#### Alur Perhitungan Tagihan

```
┌─────────────────────────────────────────────────────────────────────┐
│                   PERHITUNGAN TAGIHAN                                │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  INPUT                                                       │   │
│  │  ├── Data evaluasi SLA (dari Siklus 6)                      │   │
│  │  ├── Kontrak provider (harga per site, tarif)               │   │
│  │  ├── Utilisasi bandwidth (dari sensor)                       │   │
│  │  └── Periode tagihan                                         │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  KALKULASI                                                   │   │
│  │                                                             │   │
│  │  Tagihan Dasar = Σ (Site × Harga per Site)                 │   │
│  │                                                             │   │
│  │  Penalti = Σ (Site dengan skor rendah × Denda)             │   │
│  │                                                             │   │
│  │  Bonus = Σ (Site dengan skor tinggi × Insentif)            │   │
│  │                                                             │   │
│  │  Tagihan Akhir = Tagihan Dasar - Penalti + Bonus           │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  OUTPUT                                                      │   │
│  │  ├── Invoice per provider                                   │   │
│  │  ├── Rincian per site                                       │   │
│  │  ├── Ringkasan penalti & bonus                              │   │
│  │  └── Export ke Excel untuk proses pembayaran                 │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

#### Komponen Tagihan

| Komponen | Sumber Data | Perhitungan |
|----------|-------------|-------------|
| **Tagihan Dasar** | Kontrak provider | Jumlah site aktif × Harga per site per bulan |
| **Penalti** | Evaluasi SLA | Site dengan uptime < threshold × Denda per site |
| **Bonus** | Evaluasi SLA | Site dengan uptime > target × Insentif per site |
| **Utilisasi** | Sensor bandwidth | Penggunaan aktual vs paket yang dibeli |

---

### 7.3 Reports — Budget Utilization

**Modul**: `/reports/budget-utilization`

Modul ini memantau **penggunaan anggaran** per provider atau proyek, membandingkan antara anggaran yang dialokasikan dengan realisasi pembayaran.

#### Mengapa Budget Utilization Penting?

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│  TANPA Budget Utilization                                           │
│  ┌──────────────────┐                                               │
│  │ Anggaran         │  "Sudah berapa yang dibayar?"                │
│  │ Rp 10 Miliar     │  "Sisa anggaran berapa?"                     │
│  │ (tidak terpantau)│  "Apakah masih cukup sampai akhir tahun?"    │
│  └──────────────────┘                                               │
│         │                                                           │
│         ▼                                                           │
│  ┌──────────────────┐                                               │
│  │ Risiko:          │  ├── Anggaran habis di tengah tahun          │
│  │                  │  ├── Pembayaran terhambat                    │
│  │                  │  └── Tidak ada forecast                      │
│  └──────────────────┘                                               │
│                                                                     │
│  DENGAN Budget Utilization                                          │
│  ┌──────────────────┐                                               │
│  │ Anggaran         │  Realisasi: Rp 7.5 Miliar                    │
│  │ Rp 10 Miliar     │  Sisa: Rp 2.5 Miliar                        │
│  │ (terpantau)      │  Run rate: Rp 750 juta/bulan                 │
│  │                  │  Forecast: cukup sampai Desember             │
│  └──────────────────┘                                               │
│         │                                                           │
│         ▼                                                           │
│  ┌──────────────────┐                                               │
│  │ Keputusan:       │  ├── Tambah anggaran?                        │
│  │                  │  ├── Kurangi site?                           │
│  │                  │  └── Negosiasi ulang kontrak?                │
│  └──────────────────┘                                               │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

#### Tampilan Data

| Kolom | Keterangan |
|-------|------------|
| **Provider** | Nama provider |
| **Kontrak** | Nomor kontrak |
| **Anggaran** | Total anggaran yang dialokasikan |
| **Realisasi** | Sudah dibayarkan |
| **Sisa** | Anggaran tersisa |
| **Persentase** | Realisasi / Anggaran × 100% |
| **Forecast** | Proyeksi sisa anggaran berdasarkan run rate |

---

## SIKLUS 8: PELAPORAN & ANALITIK (7 modul)

### Konteks Bisnis

Setelah siklus operasional berjalan (data master → onboarding → monitoring → gangguan → evaluasi → pembayaran), pertanyaan bisnis utamanya adalah: **"Bagaimana cara memahami pola dan tren dari seluruh data yang terkumpul?"**

Siklus ini menjawab pertanyaan tersebut melalui tujuh modul pelaporan yang masing-masing memiliki sudut pandang berbeda:

```
┌─────────────────────────────────────────────────────────────────────┐
│                   PELAPORAN & ANALITIK                               │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │                    SUMBER DATA                               │   │
│  │                                                             │   │
│  │  Sensor PRTG/Zabbix → Jutaan data point per bulan          │   │
│  │  Evaluasi SLA → Skor per site                               │   │
│  │  Ticket Gangguan → Riwayat penanganan                       │   │
│  │  Data Master → Informasi site & kontrak                     │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  LAPORAN ANALITIK (7 Modul)                                  │   │
│  │                                                             │   │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐     │   │
│  │  │  PRTG Raw    │  │  Recap       │  │  Scoring     │     │   │
│  │  │  (Data       │  │  (Ringkasan  │  │  Breakdown   │     │   │
│  │  │  mentah)     │  │  agregat)    │  │  (Analisis   │     │   │
│  │  │              │  │              │  │  per sensor) │     │   │
│  │  └──────────────┘  └──────────────┘  └──────────────┘     │   │
│  │                                                             │   │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐     │   │
│  │  │  Site Down   │  │  Profiling   │  │  Laporan     │     │   │
│  │  │  (Analisis   │  │  (Pemetaan   │  │  Bulanan     │     │   │
│  │  │  gangguan)   │  │  karakter)   │  │  (Ringkasan  │     │   │
│  │  │              │  │              │  │  resmi)      │     │   │
│  │  └──────────────┘  └──────────────┘  └──────────────┘     │   │
│  │                                                             │   │
│  │  ┌──────────────┐                                          │   │
│  │  │  NMT File    │                                          │   │
│  │  │  System      │                                          │   │
│  │  │  (Arsip)     │                                          │   │
│  │  └──────────────┘                                          │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

### 8.1 Reports — PRTG Raw

**Modul**: `/reports/prtg-raw`

Modul ini menampilkan **data mentah sensor PRTG** tanpa agregasi atau perhitungan — murni data apa adanya dari sistem monitoring.

#### Kapan Digunakan?

- Investigasi insiden spesifik (misal: "Mengapa site X down pada tanggal Y?")
- Verifikasi data mentah sebelum agregasi
- Debugging masalah sensor
- Audit data untuk sengketa kontrak

#### Fitur Utama

| Fitur | Keterangan |
|-------|------------|
| **Filter granular** | Pilih sensor, site, rentang waktu, provider |
| **Data point level** | Setiap baris = satu pembacaan sensor |
| **Export Excel** | Download data mentah untuk analisis di luar sistem |
| **Time-series** | Grafik data mentah dalam rentang waktu tertentu |

---

### 8.2 Reports — Recapitulation

**Modul**: `/reports/recapitulation`

Modul ini menyajikan **ringkasan agregat** dari data monitoring — mengubah jutaan data point menjadi angka-angka yang bisa dipahami manajemen.

#### Hierarki Recapitulation

```
┌─────────────────────────────────────────────────────────────────────┐
│                   HIERARKI RECAPITULATION                            │
│                                                                     │
│  Level 1: NASIONAL                                                  │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  Total site: 10.000 | Up: 8.500 | Down: 1.500             │   │
│  │  Rata-rata uptime: 85% | SQF rata-rata: 75                 │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  Level 2: PROVINSI                                                   │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  Papua: 2.000 site | Up: 1.600 | Down: 400                 │   │
│  │  NTT: 1.500 site | Up: 1.200 | Down: 300                   │   │
│  │  Maluku: 1.000 site | Up: 850 | Down: 150                  │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  Level 3: KABUPATEN                                                   │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  Jayapura: 500 site | Up: 400 | Down: 100                  │   │
│  │  Merauke: 300 site | Up: 250 | Down: 50                    │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

#### Kapan Digunakan?

- Laporan kepada manajemen atas
- Perbandingan kinerja antar wilayah
- Identifikasi area dengan masalah terbanyak
- Dasar pengambilan keputusan strategis

---

### 8.3 Reports — Scoring Breakdown

**Modul**: `/reports/scoring-breakdown`

Modul ini menguraikan **komponen skor SLA** per site — menjelaskan mengapa suatu site mendapat skor tertentu.

#### Komponen Skor

```
┌─────────────────────────────────────────────────────────────────────┐
│                   SKOR SLA = 78.5                                    │
│                                                                     │
│  Breakdown:                                                         │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  Komponen          │ Bobot │ Target │ Aktual │ Skor         │   │
│  │────────────────────│───────│────────│────────│────────────  │   │
│  │  Modem Uptime      │  40%  │  99%   │  95%   │  38.4/40    │   │
│  │  Ping Success      │  20%  │  99%   │  98%   │  19.8/20    │   │
│  │  SQF               │  20%  │  70    │  65    │  18.6/20    │   │
│  │  Traffic           │  10%  │  >0    │  >0    │  10/10      │   │
│  │  DHCP              │  10%  │  100%  │  90%   │  9/10       │   │
│  │────────────────────│───────│────────│────────│────────────  │   │
│  │  TOTAL             │ 100%  │        │        │  78.5/100   │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  Keterangan:                                                        │
│  - SQF di bawah target → pengurangan poin                           │
│  - DHCP 90% → masih dalam batas toleransi                          │
│  - Modem Uptime 95% → sedikit di bawah target 99%                  │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

#### Kapan Digunakan?

- Investigasi mengapa skor site rendah
- Identifikasi komponen yang perlu diperbaiki
- Dasar untuk activity approval (-provider tunjukkan perbaikan)
- Negosiasi kontrak (buktikan komponen mana yang bermasalah)

---

### 8.4 Reports — Site Down

**Modul**: `/reports/site-down`

Modul ini menganalisis **polik gangguan** — site mana yang sering down, berapa lama, dan kapan.

#### Analisis yang Tersedia

| Analisis | Keterangan |
|----------|------------|
| **Site Down Frequency** | Seberapa sering suatu site mengalami gangguan |
| **Duration Distribution** | Berapa lama rata-rata gangguan berlangsung |
| **Time Pattern** | Kapan gangguan paling sering terjadi (jam, hari, bulan) |
| **Provider Comparison** | Perbandingan frekuensi gangguan antar provider |
| **Regional Heatmap** | Peta sebaran gangguan per wilayah |

#### Kapan Digunakan?

- Identifikasi site "chronic" (sering bermasalah)
- Evaluasi kinerja provider berdasarkan frekuensi gangguan
- Perencanaan preventive maintenance (site yang sering down → jadwal PM lebih sering)
- Dasar eskalasi ke manajemen

---

### 8.5 Reports — Profiling

**Modul**: `/reports/profiling`

Modul ini menyajikan **pemetaan karakter site** — mengelompokkan site berdasarkan berbagai atribut untuk pemahaman distribusi.

#### Dimensi Profiling

```
┌─────────────────────────────────────────────────────────────────────┐
│                   PROFILING SITE                                     │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  BERDASARKAN TEKNOLOGI                                      │   │
│  │  ├── VSAT: 60%                                              │   │
│  │  ├── Fiber: 25%                                             │   │
│  │  ├── Radio: 10%                                             │   │
│  │  └── Lainnya: 5%                                            │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  BERDASARKAN TIPE LOKASI                                    │   │
│  │  ├── BMN (Bangunan Milik Negara): 70%                      │   │
│  │  └── Layanan: 30%                                           │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  BERDASARKAN WILAYAH                                        │   │
│  │  ├── Indonesia Timur: 60%                                   │   │
│  │  ├── Indonesia Tengah: 25%                                  │   │
│  │  └── Indonesia Barat: 15%                                   │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  BERDASARKAN PROVIDER                                       │   │
│  │  ├── Provider A: 40%                                        │   │
│  │  ├── Provider B: 30%                                        │   │
│  │  └── Provider C: 30%                                        │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

#### Kapan Digunakan?

- Perencanaan strategis (distribusi site per teknologi/wilayah)
- Evaluasi beban kerja provider
- Dasar pengambilan keputusan investasi
- Laporan kepada regulator

---

### 8.6 Laporan Bulanan

**Modul**: `/laporan-bulanan`

Modul ini menghasilkan **laporan resmi bulanan** yang dikirimkan kepada stakeholder — merupakan ringkasan eksekutif dari seluruh aktivitas operasional.

#### Komponen Laporan Bulanan

```
┌─────────────────────────────────────────────────────────────────────┐
│                   LAPORAN BULANAN — JANUARI 2026                    │
│                                                                     │
│  1. RINGKASAN EKSEKUTIF                                             │
│  ├── Total site aktif                                              │
│  ├── Rata-rata uptime nasional                                     │
│  ├── Jumlah gangguan dan resolusi                                   │
│  └── Skor SLA rata-rata                                            │
│                                                                     │
│  2. PERKEMBANGAN DATA MASTER                                        │
│  ├── Site baru yang ditambahkan                                     │
│  ├── Site yang direlokasi                                           │
│  └── Site yang non-aktif                                            │
│                                                                     │
│  3. PERKEMBANGAN ONBOARDING                                         │
│  ├── BA Integrasi baru                                              │
│  └── Site yang mulai masuk SLA                                      │
│                                                                     │
│  4. MONITORING & GANGGUAN                                           │
│  ├── Jumlah site down dan durasi                                    │
│  ├── Penanganan gangguan (resolve vs close)                         │
│  └── Ticket aging                                                   │
│                                                                     │
│  5. EVALUASI SLA                                                    │
│  ├── Skor per provider                                              │
│  ├── Skor per wilayah                                               │
│  └── Tren perbandingan bulan sebelumnya                             │
│                                                                     │
│  6. PEMBAYARAN                                                      │
│  ├── Total tagihan bulan ini                                        │
│  ├── Penalti dan bonus                                              │
│  └── Status pembayaran                                              │
│                                                                     │
│  7. REKOMENDASI                                                     │
│  ├── Situasi yang perlu perhatian khusus                             │
│  ├── Usulan perbaikan                                               │
│  └── Rencana tindak lanjut                                          │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

#### Kapan Digunakan?

- Laporan bulanan kepada manajemen atas
- Laporan kepada regulator (BRTI, Kemenkominfo)
- Dokumentasi historis operasional
- Dasar pengambilan keputusan strategis

---

## SIKLUS 9: MANAJEMEN PENGGUNA (4 modul)

### Konteks Bisnis

Dalam sistem NMS Akses Internet, terdapat berbagai jenis pengguna dengan **level akses dan tanggung jawab berbeda**. Siklus ini menjawab pertanyaan: **"Siapa yang boleh melakukan apa dalam sistem?"**

```
┌─────────────────────────────────────────────────────────────────────┐
│                   MANAJEMEN PENGGUNA                                 │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  HIERARKI PENGGUNA                                           │   │
│  │                                                             │   │
│  │  ┌─────────────────────────────────────────────────────┐   │   │
│  │  │  SUPER ADMIN                                         │   │   │
│  │  │  ├── Akses penuh ke seluruh modul                   │   │   │
│  │  │  ├── Manajemen user, role, group                     │   │   │
│  │  │  └── Konfigurasi sistem                              │   │   │
│  │  └─────────────────────────────────────────────────────┘   │   │
│  │                         │                                   │   │
│  │  ┌─────────────────────┴─────────────────────────────┐     │   │
│  │  │  MANAGER / PMU                                     │     │   │
│  │  │  ├── Activity approval                            │     │   │
│  │  │  ├── TTR approval                                 │     │   │
│  │  │  ├── Warning letter                               │     │   │
│  │  │  └── Review evaluasi                              │     │   │
│  │  └─────────────────────────────────────────────────────┘   │   │
│  │                         │                                   │   │
│  │  ┌─────────────────────┴─────────────────────────────┐     │   │
│  │  │  ADMIN / OPERATOR                                  │     │   │
│  │  │  ├── Input data master                             │     │   │
│  │  │  ├── Buat tiket gangguan                           │     │   │
│  │  │  ├── Generate laporan                              │     │   │
│  │  │  └── Export data                                   │     │   │
│  │  └─────────────────────────────────────────────────────┘   │   │
│  │                         │                                   │   │
│  │  ┌─────────────────────┴─────────────────────────────┐     │   │
│  │  │  PROVIDER / ISP                                    │     │   │
│  │  │  ├── Isi aktivitas di lapangan                     │     │   │
│  │  │  ├── Upload foto dokumentasi                       │     │   │
│  │  │  ├── Update password AP                            │     │   │
│  │  │  └── Lihat data site sendiri                       │     │   │
│  │  └─────────────────────────────────────────────────────┘   │   │
│  │                                                             │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

### 9.1 Manager — User

**Modul**: `/manager/user`

Modul ini mengelola **akun pengguna** — dari pembuatan hingga penghapusan.

#### Alur Lifecycle Akun

```
┌─────────────────────────────────────────────────────────────────────┐
│                   LIFECYCLE AKUN PENGGUNA                            │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  1. ADD USER                                                │   │
│  │     ├── Isi data: nama, email, telepon                      │   │
│  │     ├── Pilih role (Admin, Manager, Provider, dll)          │   │
│  │     ├── Pilih group                                         │   │
│  │     └── Status: Inactive                                    │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  2. USER ACTIVATION                                          │   │
│  │     ├── Aktivasi akun                                       │   │
│  │     ├── Kirim undangan (email)                              │   │
│  │     └── Status: Active                                      │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  3. UPDATE PROFILE                                           │   │
│  │     ├── Ubah data profil                                    │   │
│  │     ├── Ganti role                                          │   │
│  │     ├── Pindah group                                        │   │
│  │     └── Reset password                                      │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  4. DEACTIVATE / DELETE                                      │   │
│  │     ├── Non-aktifkan akun (tidak bisa login)                │   │
│  │     └── Hapus akun permanen (jika sudah tidak diperlukan)   │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

#### Fitur Utama

| Fitur | Keterangan |
|-------|------------|
| **Filter** | Cari user berdasarkan nama, email, role, group |
| **Bulk actions** | Aktivasi/deaktivasi banyak user sekaligus |
| **Role assignment** | Tetapkan role yang menentukan akses modul |
| **Group assignment** | Tetapkan group untuk akses berbasis wilayah/provider |

---

### 9.2 Manager — User Activation

**Modul**: `/manager/user-activation`

Modul ini menangani **proses aktivasi akun** — memastikan user baru bisa mulai menggunakan sistem.

#### Alur Aktivasi

```
┌─────────────────────────────────────────────────────────────────────┐
│                   PROSES AKTIVASI                                    │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  Admin membuat user baru                                    │   │
│  │  Status: Inactive                                            │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  Sistem mengirim undangan via email                         │   │
│  │  ├── Link aktivasi                                          │   │
│  │  ├── Instruksi setup password                               │   │
│  │  └── Deadline aktivasi                                      │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  User klik link → setup password                            │   │
│  │  Status: Active                                              │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

### 9.3 Manager — Role

**Modul**: `/manager/role`

Modul ini mengelola **role** — definisi kombinasi hak akses yang bisa ditetapkan ke user.

#### Contoh Role

| Role | Akses Modul | Keterangan |
|------|-------------|------------|
| **Super Admin** | Semua modul | Akses penuh |
| **Manager** | Evaluasi, Tiket, Laporan | Pengawasan operasional |
| **Admin** | Data Master, Tiket, Laporan | Eksekusi operasional |
| **Provider** | Tiket (write), Aktivitas | Provider/ISP |
| **BPK** | Tiket (read-only) | Auditor eksternal |

#### Hierarki Role

```
┌─────────────────────────────────────────────────────────────────────┐
│                   HIERARKI ROLE                                       │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  Role: Super Admin                                          │   │
│  │  Akses: 100% semua modul                                    │   │
│  │  Contoh: Administrator sistem                               │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                              │                                      │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  Role: Manager                                              │   │
│  │  Akses: 70% (evaluasi, tiket, laporan)                      │   │
│  │  Contoh: PMU, Manajer operasional                           │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                              │                                      │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  Role: Admin                                                │   │
│  │  Akses: 50% (data master, tiket dasar)                      │   │
│  │  Contoh: Operator, staff admin                              │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                              │                                      │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  Role: Provider                                             │   │
│  │  Akses: 20% (tiket, aktivitas lapangan)                     │   │
│  │  Contoh: Teknisi provider/ISP                               │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

### 9.4 Manager — Group

**Modul**: `/manager/group`

Modul ini mengelola **group** — pengelompokan user berdasarkan wilayah, provider, atau fungsi.

#### Mengapa Group Penting?

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│  TANPA Group                                                        │
│  ┌──────────────────┐                                               │
│  │ User A           │  Akses ke SEMUA site di seluruh Indonesia    │
│  │ (Admin Jakarta)  │  Termasuk site di Papua yang tidak dikelola  │
│  └──────────────────┘                                               │
│         │                                                           │
│         ▼                                                           │
│  ┌──────────────────┐                                               │
│  │ Risiko:          │  ├── User salah edit data site orang lain    │
│  │                  │  ├── Data sensitif terpapar                  │
│  │                  │  └── Sulit audit siapa yang mengakses apa    │
│  └──────────────────┘                                               │
│                                                                     │
│  DENGAN Group                                                        │
│  ┌──────────────────┐                                               │
│  │ User A           │  Hanya akses site di wilayah Jakarta         │
│  │ Group: Jakarta   │  Group ditetapkan oleh Super Admin           │
│  └──────────────────┘                                               │
│         │                                                           │
│         ▼                                                           │
│  ┌──────────────────┐                                               │
│  │ Manfaat:         │  ├── Isolasi data per wilayah/provider       │
│  │                  │  ├── Audit trail per group                    │
│  │                  │  └── Manajemen akses terstruktur             │
│  └──────────────────┘                                               │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

#### Contoh Group

| Group | Jenis | Anggota | Akses |
|-------|-------|---------|-------|
| **Jakarta** | Wilayah | Admin Jakarta | Site di DKI Jakarta |
| **Papua** | Wilayah | Admin Papua | Site di Papua |
| **Provider Telkom** | Provider | User Telkom | Site yang dilayani Telkom |
| **Manager** | Fungsi | PMU, Manajer | Semua site (read) |

---

## SIKLUS 10: PENYIMPANAN & ARSIP (2 modul)

### Konteks Bisnis

Dalam operasional jaringan yang berlangsung bertahun-tahun, terakumulasi **jutaan file dokumen** — foto dokumentasi, laporan aktivitas, dokumen kontrak, template, dan berbagai file pendukung lainnya. Siklus ini menjawab pertanyaan: **"Di mana semua file ini disimpan dan bagaimana cara mengaksesnya?"**

```
┌─────────────────────────────────────────────────────────────────────┐
│                   PENYIMPANAN & ARSIP                                │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  JENIS FILE YANG DISIMPAN                                    │   │
│  │                                                             │   │
│  │  ├── Foto dokumentasi lapangan (aktivitas PM & troubleshoot)│   │
│  │  ├── Dokumen BA (PDF verifikasi, integrasi)                 │   │
│  │  ├── Template dokumen (layout BA, format laporan)           │   │
│  │  ├── Lampiran action request (bukti pendukung)              │   │
│  │  ├── Export file (Excel, laporan bulanan)                   │   │
│  │  └── File pendukung lainnya                                 │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                              │                                      │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  DUA SISTEM PENYIMPANAN                                      │   │
│  │                                                             │   │
│  │  ┌─────────────────────────────────────────────────────┐   │   │
│  │  │  NMT FILE SYSTEM                                     │   │   │
│  │  │  Penyimpanan terstruktur berbasis hierarki folder   │   │   │
│  │  │  ├── /site/{site-id}/dokumentasi/                   │   │   │
│  │  │  ├── /ba-verifikasi/{periode}/                      │   │   │
│  │  │  ├── /templates/{jenis-template}/                   │   │   │
│  │  │  └── /export/{request-id}/                          │   │   │
│  │  └─────────────────────────────────────────────────────┘   │   │
│  │                                                             │   │
│  │  ┌─────────────────────────────────────────────────────┐   │   │
│  │  │  MANAGER BEAM                                        │   │   │
│  │  │  Pengelolaan beam satelit (antena)                   │   │   │
│  │  │  ├── Mapping beam → site                             │   │   │
│  │  │  ├── Status beam                                     │   │   │
│  │  │  └── Konfigurasi beam                                │   │   │
│  │  └─────────────────────────────────────────────────────┘   │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

### 10.1 NMT File System

**Modul**: `/nmt-file-system`

Modul ini mengelola **sistem file terstruktur** untuk menyimpan berbagai dokumen operasional.

#### Hierarki Folder

```
┌─────────────────────────────────────────────────────────────────────┐
│                   HIERARKI FOLDER NMT                                │
│                                                                     │
│  /nmt-file-system/                                                  │
│  │                                                                   │
│  ├── /site/                                                         │
│  │   ├── /site-001/                                                 │
│  │   │   ├── /dokumentasi/                                          │   │
│  │   │   │   ├── foto-aktivitas-2026-01-15.jpg                     │   │
│  │   │   │   ├── foto-aktivitas-2026-01-20.jpg                     │   │
│  │   │   │   └── laporan-insiden-2026-01-25.pdf                    │   │
│  │   │   └── /lampiran/                                             │   │
│  │   │       └── bukti-perbaikan.pdf                                │   │
│  │   ├── /site-002/                                                 │   │
│  │   │   └── /dokumentasi/                                          │   │
│  │   │       └── foto-pm-2026-01-10.jpg                             │   │
│  │   └── ...                                                        │
│  │                                                                   │
│  ├── /ba-verifikasi/                                                │
│  │   ├── /januari-2026/                                             │   │
│  │   │   └── ba-verifikasi-jan-2026.pdf                             │   │
│  │   ├── /februari-2026/                                            │   │
│  │   │   └── ba-verifikasi-feb-2026.pdf                             │   │
│  │   └── ...                                                        │
│  │                                                                   │
│  ├── /templates/                                                    │
│  │   ├── /ba-integrasi/                                             │   │
│  │   │   └── template-ba-integrasi.docx                             │   │
│  │   ├── /ba-verifikasi/                                            │   │
│  │   │   └── template-ba-verifikasi.docx                            │   │
│  │   └── /laporan-bulanan/                                          │
│  │       └── template-laporan-bulanan.docx                          │
│  │                                                                   │
│  └── /export/                                                       │
│      ├── /req-001/                                                  │
│      │   └── site-export-2026-01-15.xlsx                            │
│      └── /req-002/                                                  │
│          └── evaluation-export-2026-01-20.xlsx                      │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

#### Fitur Utama

| Fitur | Keterangan |
|-------|------------|
| **Browse** | Navigasi hierarki folder |
| **Upload** | Upload file ke folder yang tepat |
| **Download** | Download file yang disimpan |
| **Search** | Cari file berdasarkan nama atau metadata |
| **Delete** | Hapus file (dengan konfirmasi) |
| **Permission** | Akses terbatas berdasarkan role dan group |

---

### 10.2 Manager — Beam

**Modul**: `/manager/beam`

Modul ini mengelola **beam satelit** — antena yang melayani sekelompok site dalam area cakupan tertentu.

#### Apa itu Beam?

```
┌─────────────────────────────────────────────────────────────────────┐
│                   KONSEP BEAM                                         │
│                                                                     │
│  Satelit                                                            │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │                                                             │   │
│  │  Beam 1 (Cakupan: Papua)                                    │   │
│  │  ┌─────────────────────────────────────────────────────┐   │   │
│  │  │  Site A  │  Site B  │  Site C  │  Site D            │   │   │
│  │  └─────────────────────────────────────────────────────┘   │   │
│  │                                                             │   │
│  │  Beam 2 (Cakupan: NTT)                                     │   │
│  │  ┌─────────────────────────────────────────────────────┐   │   │
│  │  │  Site E  │  Site F  │  Site G                       │   │   │
│  │  └─────────────────────────────────────────────────────┘   │   │
│  │                                                             │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  PENTINGNYA Beam Management:                                        │
│  ├── Jika Beam 1 gangguan → SEMUA site di beam terdampak          │
│  ├── Perlu mapping yang akurat: beam mana melayani site mana       │
│  └── Monitoring beam = monitoring kesehatan kelompok site          │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

#### Data Beam

| Kolom | Keterangan |
|-------|------------|
| **Beam ID** | Identitas unik beam |
| **Beam Name** | Nama beam (contoh: "Beam Papua Selatan") |
| **Satellite** | Satelit yang membawa beam |
| **Frequency** | Frekuensi operasional |
| **Polarization** | Polarisasi sinyal |
| **Coverage** | Area cakupan (provinsi/kabupaten) |
| **Total Sites** | Jumlah site yang dilayani |
| **Status** | Aktif / Non-aktif |

#### Kapan Digunakan?

- Investigasi gangguan massal (banyak site down secara bersamaan → cek beam)
- Perencanaan expansi (beam mana yang perlu ditambah kapasitas)
- Monitoring kesehatan beam (SQF rendah di semua site beam → masalah beam)
- Rekonsiliasi data site (pastikan semua site ter-mapping ke beam yang benar)

---

## KONEKSI ANTAR SIKLUS 7-10

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│  Siklus 6: Evaluasi & Rekonsiliasi                                  │
│  (Skor SLA + Rekon dengan provider)                                 │
│         │                                                           │
│         ▼                                                           │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  SIKLUS 7: DOKUMEN HUKUM & PEMBAYARAN                       │   │
│  │                                                             │   │
│  │  BA Verifikasi → Billing → Budget Utilization               │   │
│  │  (Dokumen formal)  (Tagihan)  (Anggaran)                    │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  SIKLUS 8: PELAPORAN & ANALITIK                             │   │
│  │                                                             │   │
│  │  PRTG Raw → Recapitulation → Scoring Breakdown             │   │
│  │  (Data mentah)  (Ringkasan)   (Analisis skor)              │   │
│  │                                                             │   │
│  │  Site Down → Profiling → Laporan Bulanan                   │   │
│  │  (Gangguan)  (Karakter)  (Ringkasan resmi)                 │   │
│  │                                                             │   │
│  │  NMT File System (Arsip dokumen)                            │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  SIKLUS 9: MANAJEMEN PENGGUNA                               │   │
│  │                                                             │   │
│  │  User → User Activation → Role → Group                     │   │
│  │  (Akun)  (Aktivasi)        (Hak akses) (Pengelompokan)     │   │
│  │                                                             │   │
│  │  Berjalan PARALEL dengan siklus lainnya                    │   │
│  │  (Diperlukan sepanjang waktu)                               │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │  SIKLUS 10: PENYIMPANAN & ARSIP                             │   │
│  │                                                             │   │
│  │  NMT File System → Manager Beam                             │   │
│  │  (File terstruktur)  (Beam satelit)                         │   │
│  │                                                             │   │
│  │  Berjalan PARALEL dengan siklus lainnya                    │   │
│  │  (Diperlukan sepanjang waktu)                               │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

## RINGKASAN SIKLUS 7-10

| Siklus | Sifat | Menjawab Pertanyaan | Output |
|--------|-------|---------------------|--------|
| **Siklus 7: Dokumen Hukum & Pembayaran** | Administratif | *"Bagaimana cara memastikan provider mendapat pembayaran yang sesuai?"* | BA Verifikasi, Invoice, Budget Report |
| **Siklus 8: Pelaporan & Analitik** | Analitis | *"Bagaimana cara memahami pola dan tren dari seluruh data?"* | 7 jenis laporan analitik |
| **Siklus 9: Manajemen Pengguna** | Tata Kelola | *"Siapa yang boleh melakukan apa dalam sistem?"* | User, Role, Group terkelola |
| **Siklus 10: Penyimpanan & Arsip** | Infrastruktur | *"Di mana semua file disimpan dan bagaimana mengaksesnya?"* | File terstruktur, Beam terkelola |

### Sifat Siklus 7-10

- **Siklus 7** berjalan **setelah evaluasi selesai** — tidak bisa dilakukan sebelum Siklus 6
- **Siklus 8** berjalan **sepanjang waktu** — bisa diakses kapan saja untuk analisis
- **Siklus 9** berjalan **sepanjang waktu** — manajemen user diperlukan kapan saja
- **Siklus 10** berjalan **sepanjang waktu** — penyimpanan file diperlukan kapan saja

---

## SELURUH SIKLUS BISNIS (1-10)

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│  SIKLUS 1-3: PERSIAPAN                                              │
│  Data Master → Onboarding → Monitoring                              │
│  "Apa yang dipantau?" → "Kapan mulai?" → "Bagaimana kondisinya?"   │
│         │                                                           │
│         ▼                                                           │
│  SIKLUS 4-5: OPERASIONAL                                            │
│  Gangguan (Reaktif) + Preventif (Proaktif)                          │
│  "Site down, perbaiki!" + "Jangan sampai down!"                     │
│         │                                                           │
│         ▼                                                           │
│  SIKLUS 6: EVALUASI                                                 │
│  Evaluasi SLA + Rekonsiliasi                                        │
│  "Apakah provider memenuhi janji?"                                  │
│         │                                                           │
│         ▼                                                           │
│  SIKLUS 7: PEMBAYARAN                                               │
│  BA Verifikasi → Billing → Budget                                   │
│  "Bagaimana cara bayar yang benar?"                                 │
│         │                                                           │
│         ▼                                                           │
│  SIKLUS 8: ANALITIK                                                 │
│  7 jenis laporan + Laporan Bulanan                                  │
│  "Apa yang terjadi dan mengapa?"                                    │
│         │                                                           │
│         ▼                                                           │
│  SIKLUS 9-10: TATA KELOLA                                           │
│  Manajemen Pengguna + Penyimpanan                                   │
│  "Siapa yang boleh apa?" + "Di mana filenya?"                       │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

*Dokumentasi ini merupakan bagian dari seri siklus bisnis NMS Akses Internet.*
*Author: ramaalfin*
