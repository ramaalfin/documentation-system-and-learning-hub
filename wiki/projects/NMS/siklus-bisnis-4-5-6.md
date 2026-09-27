# Siklus Bisnis NMS Akses Internet — Penanganan Gangguan, Pemeliharaan Preventif & Evaluasi

> Dokumentasi perspektif bisnis untuk memahami alur penanganan gangguan (reaktif), pemeliharaan preventif (proaktif), dan evaluasi kinerja SLA.
> Author: ramaalfin | Modul terkait: 3 modul inti dari 30 modul yang dikerjakan.

---

## SIKLUS 4: PENANGANAN GANGGUAN (REAKTIF) (1 modul)

### Konteks Bisnis

Dalam operasional jaringan internet nasional, gangguan adalah keniscayaan. Modem mati, sinyal satelit terganggu cuaca, perangkat rusak karena petir, atau kendala akses geografis di wilayah 3T. Yang membedakan pengelola jaringan yang baik dari yang buruk adalah **seberapa cepat dan terstruktur** gangguan tersebut ditangani.

Modul Troubleshoot Ticket adalah **pusat koordinasi penanganan gangguan** yang menghubungkan empat pihak dalam satu alur kerja terstruktur:
- **Sistem Monitoring** — mendeteksi gangguan secara otomatis melalui sensor PRTG/Zabbix
- **PMU** — mengawasi, menyetujui/menolak tindakan, mengeluarkan surat peringatan
- **Provider/ISP** — mengeksekusi perbaikan di lapangan, mengisi laporan aktivitas
- **Administrator/Operator** — mengelola tiket, melakukan action request, resolve tiket

---

### Flowchart Lengkap — Seluruh Proses Penanganan Gangguan

```
╔═══════════════════════════════════════════════════════════════════════════╗
║                    FASE 1: DETEKSI & PEMBUATAN TIKET                      ║
╠═══════════════════════════════════════════════════════════════════════════╣
║                                                                           ║
║  ┌─────────────────────────────────┐    ┌─────────────────────────────┐  ║
║  │     SUMBER DETEKSI #1           │    │     SUMBER DETEKSI #2       │  ║
║  │     Sistem Monitoring Otomatis  │    │     Manual oleh PMU         │  ║
║  │                                 │    │                             │  ║
║  │  Sensor PRTG/Zabbix mendeteksi: │    │  PMU/Admin menerima:        │  ║
║  │  ├── Modem tidak merespons Ping │    │  ├── Laporan dari lapangan  │  ║
║  │  ├── Uptime modem = 0%          │    │  ├── Keluhan pengguna       │  ║
║  │  ├── SQF di bawah threshold     │    │  └── Temuan inspeksi        │  ║
║  │  ├── Traffic = 0 (padahal normal)│    │                             │  ║
║  │  └── AP1/AP2 Down               │    │                             │  ║
║  └──────────────┬──────────────────┘    └──────────────┬──────────────┘  ║
║                 │                                      │                  ║
║                 └──────────────────┬───────────────────┘                  ║
║                                    ▼                                      ║
║                    ┌───────────────────────────────┐                      ║
║                    │   TIKET GANGGUAN DIBUAT       │                      ║
║                    │                               │                      ║
║                    │  Tipe Tiket:                  │                      ║
║                    │  ├── Auto (dari sistem)       │                      ║
║                    │  └── Manual (dari PMU/Admin)  │                      ║
║                    │                               │                      ║
║                    │  Data Tiket:                  │                      ║
║                    │  ├── Site ID & Site Name      │                      ║
║                    │  ├── Provider (ISP)           │                      ║
║                    │  ├── Contract Number          │                      ║
║                    │  ├── Tipe Data (V2/V3/V4)     │                      ║
║                    │  ├── Kriteria Problem         │                      ║
║                    │  └── Deskripsi Problem        │                      ║
║                    └───────────────┬───────────────┘                      ║
║                                    ▼                                      ║
║                    ┌───────────────────────────────┐                      ║
║                    │   STATUS: OPEN                 │                      ║
║                    │   Tiket aktif, menunggu       │                      ║
║                    │   penanganan dari Provider     │                      ║
║                    └───────────────┬───────────────┘                      ║
║                                    │                                      ║
╚════════════════════════════════════╪══════════════════════════════════════╝
                                     │
                                     ▼
╔═══════════════════════════════════════════════════════════════════════════╗
║                    FASE 2: INVESTIGASI & UPDATE AKTIVITAS                 ║
╠═══════════════════════════════════════════════════════════════════════════╣
║                                                                           ║
║  ┌───────────────────────────────────────────────────────────────────┐   ║
║  │              PROVIDER MELAKUKAN INVESTIGASI DI LAPANGAN          │   ║
║  │                                                                   │   ║
║  │  Langkah:                                                         │   ║
║  │  1. Buka tab "List" → cari tiket berdasarkan Site Uniq ID        │   ║
║  │  2. Klik "Manage Ticket" → masuk halaman detail                  │   ║
║  │  3. Lihat "Log Aktivitas" untuk histori sebelumnya               │   ║
║  │  4. Turun ke lapangan → investigasi penyebab pasti               │   ║
║  │  5. Isi formulir aktivitas:                                       │   ║
║  │     ├── Action Taken (tindakan yang diambil)                     │   ║
║  │     ├── Kriteria Problem (kategori masalah)                      │   ║
║  │     ├── Problem (deskripsi detail)                               │   ║
║  │     └── Lampiran (foto perangkat, bukti kerja)                   │   ║
║  │  6. Submit aktivitas                                             │   ║
║  └───────────────────────────────────┬───────────────────────────────┘   ║
║                                      │                                    ║
║                                      ▼                                    ║
║  ┌───────────────────────────────────────────────────────────────────┐   ║
║  │              STATUS BERUBAH: OPEN → (menunggu approval)          │   ║
║  └───────────────────────────────────┬───────────────────────────────┘   ║
║                                      │                                    ║
╚══════════════════════════════════════╪════════════════════════════════════╝
                                       │
                                       ▼
╔═══════════════════════════════════════════════════════════════════════════╗
║                    FASE 3: ACTIVITY APPROVAL                              ║
║                    (Persetujuan Aktivitas)                                ║
╠═══════════════════════════════════════════════════════════════════════════╣
║                                                                           ║
║  ┌───────────────────────────────────────────────────────────────────┐   ║
║  │              TAB "ACTIVITY APPROVAL"                              │   ║
║  │                                                                   │   ║
║  │  PMU atau Administrator membuka tab ini:                          │   ║
║  │  ├── Melihat daftar permohonan approval dari Provider            │   ║
║  │  ├── Status: "Waiting for Approval"                               │   ║
║  │  ├── Buka lampiran untuk melihat bukti dokumen                   │   ║
║  │  └── Review & putuskan                                           │   ║
║  │                                                                   │   ║
║  │                    ┌──────────┴──────────┐                       │   ║
║  │                    ▼                     ▼                       │   ║
║  │           ┌─────────────────┐   ┌─────────────────┐             │   ║
║  │           │    APPROVE      │   │     REJECT      │             │   ║
║  │           │                 │   │                 │             │   ║
║  │           │ Aktivitas       │   │ Aktivitas       │             │   ║
║  │           │ disetujui       │   │ ditolak         │             │   ║
║  │           │                 │   │                 │             │   ║
║  │           │ Provider bisa   │   │ Wajib isi:      │             │   ║
║  │           │ lanjut proses   │   │ Rejection Note  │             │   ║
║  │           │                 │   │ (alasan         │             │   ║
║  │           │                 │   │  penolakan)     │             │   ║
║  │           └─────────────────┘   └─────────────────┘             │   ║
║  │                                                                   │   ║
║  │  Catatan:                                                         │   ║
║  │  - Aktivitas yang ditolak → Provider harus perbaiki & submit     │   ║
║  │    ulang (siklus bisa berulang)                                  │   ║
║  │  - Aktivitas yang disetujui → lanjut ke langkah berikutnya       │   ║
║  └───────────────────────────────────────────────────────────────────┘   ║
║                                                                           ║
╚═══════════════════════════════════════════════════════════════════════════╝
                                       │
                                       ▼
╔═══════════════════════════════════════════════════════════════════════════╗
║                    FASE 4: MONITORING TTR (TIME TO RESOLVE)               ║
║                    Batas Waktu Penyelesaian Gangguan                      ║
╠═══════════════════════════════════════════════════════════════════════════╣
║                                                                           ║
║  TTR adalah batas waktu penyelesaian gangguan yang diatur dalam kontrak. ║
║  Jika provider tidak bisa menyelesaikan dalam batas waktu → konsekuensi: ║
║  ├── Surat Peringatan (SP1 → SP2 → SP3)                                 ║
║  ├── Denda penalti SLA                                                   ║
║  └── Eskalasi ke manajemen                                               ║
║                                                                           ║
║  ┌───────────────────────────────────────────────────────────────────┐   ║
║  │              CEK STATUS TTR                                       │   ║
║  │                                                                   │   ║
║  │  ┌─────────────────────────────────────────────────────┐         │   ║
║  │  │ TTR masih cukup?                                    │         │   ║
║  │  │   ├── YA → Lanjutkan investigasi & perbaikan       │         │   ║
║  │  │   └── TIDAK → Provider harus ajukan Perpanjangan   │         │   ║
║  │  └─────────────────────────────────────────────────────┘         │   ║
║  └───────────────────────────────────┬───────────────────────────────┘   ║
║                                      │                                    ║
║                          ┌───────────┴───────────┐                       ║
║                          ▼                       ▼                       ║
║              ┌──────────────────────┐  ┌────────────────────────────┐   ║
║              │  TTR CUKUP           │  │  TTR TIDAK CUKUP           │   ║
║              │  (Provider selesaikan│  │  (Provider ajukan          │   ║
║              │   perbaikan normal)  │  │   perpanjangan TTR)        │   ║
║              └──────────┬───────────┘  └─────────────┬──────────────┘   ║
║                         │                            │                    ║
║                         │                            ▼                    ║
║                         │              ┌──────────────────────────────┐  ║
║                         │              │  PERPANJANGAN TTR            │  ║
║                         │              │                              │  ║
║                         │              │  Provider mengajukan:        │  ║
║                         │              │  ├── Remark (alasan)         │  ║
║                         │              │  └── Dokumen pendukung       │  ║
║                         │              │      (bukti kendala lapangan)│  ║
║                         │              │                              │  ║
║                         │              │  Status: "Waiting for       │  ║
║                         │              │          Approval"           │  ║
║                         │              │                              │  ║
║                         │              │  PMU/Admin review:           │  ║
║                         │              │  ├── Approve → TTR          │  ║
║                         │              │  │   diperpanjang            │  ║
║                         │              │  └── Reject → Wajib isi     │  ║
║                         │              │      Rejection Note         │  ║
║                         │              │                              │  ║
║                         │              │  Data auto-refresh: 10 detik│  ║
║                         │              └──────────────┬───────────────┘  ║
║                         │                             │                   ║
║                         └──────────────┬──────────────┘                   ║
║                                        │                                  ║
╚════════════════════════════════════════╪══════════════════════════════════╝
                                         │
                                         ▼
╔═══════════════════════════════════════════════════════════════════════════╗
║                    FASE 5: RESOLUSI & PENUTUPAN TIKET                     ║
╠═══════════════════════════════════════════════════════════════════════════╣
║                                                                           ║
║  ┌───────────────────────────────────────────────────────────────────┐   ║
║  │              SITE KEMBALI ONLINE                                  │   ║
║  │                                                                   │   ║
║  │  Sensor PRTG mendeteksi:                                          │   ║
║  │  ├── Modem merespons Ping lagi                                   │   ║
║  │  ├── Uptime modem > 0%                                           │   ║
║  │  ├── SQF kembali di atas threshold                               │   ║
║  │  └── Traffic kembali normal                                      │   ║
║  │                                                                   │   ║
║  │  Sistem mencatat "Actual Online" = tanggal site kembali aktif     │   ║
║  └───────────────────────────────────┬───────────────────────────────┘   ║
║                                      │                                    ║
║                                      ▼                                    ║
║  ┌───────────────────────────────────────────────────────────────────┐   ║
║  │              DUA JALUR PENUTUPAN TIKET                            │   ║
║  │                                                                   │   ║
║  │  ┌─────────────────────────────┐  ┌─────────────────────────────┐│   ║
║  │  │  JALUR 1: AUTO-RESOLVE     │  │  JALUR 2: MANUAL RESOLVE    ││   ║
║  │  │                             │  │                             ││   ║
║  │  │  Sistem otomatis mendeteksi │  │  Admin/PMU手动 menutup      ││   ║
║  │  │  site sudah online →        │  │  tiket:                     ││   ║
║  │  │  tiket otomatisResolved     │  │  ├── Klik "Resolve Ticket"  ││   ║
║  │  │                             │  │  │   (bisa bulk/multiple)    ││   ║
║  │  │  Status by System:          │  │  ├── Atau via Action Request ││   ║
║  │  │  OPEN → RESOLVED            │  │  │   (close/change_close_date)││  ║
║  │  │                             │  │  └── Isi catatan penutupan  ││   ║
║  │  │                             │  │                             ││   ║
║  │  │                             │  │  Status by PMU:             ││   ║
║  │  │                             │  │  OPEN → CLOSED              ││   ║
║  │  └─────────────────────────────┘  └─────────────────────────────┘│   ║
║  │                                                                   │   ║
║  │  Catatan:                                                         │   ║
║  │  - Resolve Ticket TIDAK tersedia untuk grup BPK (hanya baca)     │   ║
║  │  - Bulk resolve: centang beberapa tiket sekaligus → Resolve      │   ║
║  └───────────────────────────────────────────────────────────────────┘   ║
║                                                                           ║
╚═══════════════════════════════════════════════════════════════════════════╝
```

---

### Flowchart Alternatif: Action Request (Jalur Administratif Khusus)

Selain jalur normal di atas, ada **jalur administratif khusus** untuk tindakan yang memerlukan pencatatan atau persetujuan khusus:

```
╔═══════════════════════════════════════════════════════════════════════════╗
║                    ACTION REQUEST — JALUR ADMINISTRATIF                    ║
╠═══════════════════════════════════════════════════════════════════════════╣
║                                                                           ║
║  ┌───────────────────────────────────────────────────────────────────┐   ║
║  │  SIAPA YANG BISA MELAKUKAN?                                      │   ║
║  │  ├── Administrator                                                │   ║
║  │  └── Operator                                                     │   ║
║  │                                                                   │   ║
║  │  SYARAT:                                                          │   ║
║  │  └── Tiket harus terhubung ke kontrak aktif                      │   ║
║  └───────────────────────────────────┬───────────────────────────────┘   ║
║                                      │                                    ║
║                                      ▼                                    ║
║  ┌───────────────────────────────────────────────────────────────────┐   ║
║  │  PILIHAN TIPE ACTION:                                             │   ║
║  │                                                                   │   ║
║  │  ┌───────────────────────┬──────────────────────────────────────┐│   ║
║  │  │ archive               │ Mengarsipkan tiket                   ││   ║
║  │  │ (Tiket tersembunyi    │ (tetap ada di database,              ││   ║
║  │  │  dari daftar utama)   │  tidak ditampilkan di tab List)      ││   ║
║  │  ├───────────────────────┼──────────────────────────────────────┤│   ║
║  │  │ show                  │ Menampilkan kembali tiket            ││   ║
║  │  │ (Membatalkan arsip)   │ yang sudah di-arsipkan               ││   ║
║  │  ├───────────────────────┼──────────────────────────────────────┤│   ║
║  │  │ close                 │ Menutup tiket secara definitif       ││   ║
║  │  │ (Memerlukan Action    │ Memerlukan Action Date               ││   ║
║  │  │  Date)                │ (tanggal penutupan resmi)            ││   ║
║  │  ├───────────────────────┼──────────────────────────────────────┤│   ║
║  │  │ change_close_date     │ Mengubah tanggal penutupan           ││   ║
║  │  │ (Koreksi tanggal)     │ yang sudah ditetapkan sebelumnya     ││   ║
║  │  └───────────────────────┴──────────────────────────────────────┘│   ║
║  └───────────────────────────────────┬───────────────────────────────┘   ║
║                                      │                                    ║
║                                      ▼                                    ║
║  ┌───────────────────────────────────────────────────────────────────┐   ║
║  │  WAJIB LAMPIRAN DOKUMEN:                                          │   ║
║  │                                                                   │   ║
║  │  Setiap action request **wajib** dilampiri bukti dokumen:         │   ║
║  │  ├── PDF                                                          │   ║
║  │  ├── DOCX                                                         │   ║
║  │  ├── Gambar (JPG, PNG)                                           │   ║
║  │  └── Video                                                        │   ║
║  │                                                                   │   ║
║  │  Tanpa lampiran → submit ditolak oleh sistem                     │   ║
║  └───────────────────────────────────┬───────────────────────────────┘   ║
║                                      │                                    ║
║                                      ▼                                    ║
║  ┌───────────────────────────────────────────────────────────────────┐   ║
║  │  RIWAYAT → TAB "ACTION REQUEST LOG"                              │   ║
║  │                                                                   │   ║
║  │  Semua action request tercatat di tab ini:                        │   ║
║  │  ├── Siapa yang melakukan                                        │   ║
║  │  ├── Kapan (timestamp)                                           │   ║
║  │  ├── Tipe action (archive/show/close/change_close_date)          │   ║
║  │  ├── Lampiran dokumen                                            │   ║
║  │  └── Status (berhasil/ditolak)                                   │   ║
║  └───────────────────────────────────────────────────────────────────┘   ║
║                                                                           ║
╚═══════════════════════════════════════════════════════════════════════════╝
```

---

### Flowchart: Pengelolaan Filter & Ekspor Data

```
╔═══════════════════════════════════════════════════════════════════════════╗
║                    FILTER & EKSPOR DATA                                   ║
╠═══════════════════════════════════════════════════════════════════════════╣
║                                                                           ║
║  ┌───────────────────────────────────────────────────────────────────┐   ║
║  │  FILTER GRANULAR (Tab List)                                       │   ║
║  │                                                                   │   ║
║  │  Filter tersedia:                                                 │   ║
║  │  ├── Provider, Site Name, Site Uniq ID, Ticket ID                │   ║
║  │  ├── Status by PMU, Status by System                             │   ║
║  │  ├── Action Taken, LC Type                                       │   ║
║  │  ├── Status Warning / Surat Type                                 │   ║
║  │  ├── Rentang tanggal (online/buka/tutup)                         │   ║
║  │  ├── Ticket Aging range                                          │   ║
║  │  ├── Tipe Data (V2/V3/V4)                                        │   ║
║  │  ├── Site dalam Renovasi Gedung                                  │   ║
║  │  ├── Provinsi, Technology                                        │   ║
║  │  ├── Archived, kategori kontrak                                  │   ║
║  │  ├── Contract Date                                               │   ║
║  │  └── Use Autofill Rules (Administrator/Operator)                 │   ║
║  │                                                                   │   ║
║  │  Filter di tab List = Filter di tab Export (SHARED)              │   ║
║  └───────────────────────────────────┬───────────────────────────────┘   ║
║                                      │                                    ║
║                                      ▼                                    ║
║  ┌───────────────────────────────────────────────────────────────────┐   ║
║  │  EXPORT EXCEL (Tab Export)                                        │   ║
║  │                                                                   │   ║
║  │  1. Pasang filter di tab List (atau langsung di tab Export)      │   ║
║  │  2. Klik tombol "Request" di panel filter                        │   ║
║  │  3. Sistem membuat background job async                           │   ║
║  │  4. Tabel riwayat menampilkan:                                    │   ║
║  │     ├── Task ID (ID unik proses)                                 │   ║
║  │     ├── Parameters (filter yang digunakan)                       │   ║
║  │     ├── Status (Processing → Completed / Error)                  │   ║
║  │     └── Download File (tombol unduh saat selesai)                │   ║
║  │  5. Klik "Download File" → Excel siap digunakan                  │   ║
║  └───────────────────────────────────────────────────────────────────┘   ║
║                                                                           ║
╚═══════════════════════════════════════════════════════════════════════════╝
```

---

### Flowchart: Ticket Aging & Monitoring SLA

```
╔═══════════════════════════════════════════════════════════════════════════╗
║                    TICKET AGING — MONITORING SLA                          ║
╠═══════════════════════════════════════════════════════════════════════════╣
║                                                                           ║
║  Header Summary (Chip) menampilkan distribusi tiket berdasarkan umur:    ║
║                                                                           ║
║  ┌─────────────┬───────────────┬──────────────────────────────────────┐  ║
║  │  Rentang    │  Warna Chip   │  Arti                               │  ║
║  ├─────────────┼───────────────┼──────────────────────────────────────┤  ║
║  │  < 30 hari  │  Hijau        │  Normal — masih dalam batas SLA     │  ║
║  ├─────────────┼───────────────┼──────────────────────────────────────┤  ║
║  │  30-60 hari │  Kuning       │  Waspada — mulai mendekati batas    │  ║
║  ├─────────────┼───────────────┼──────────────────────────────────────┤  ║
║  │  60-90 hari │  Oranye       │  Kritis — sudah melampaui batas     │  ║
║  ├─────────────┼───────────────┼──────────────────────────────────────┤  ║
║  │  > 90 hari  │  Merah        │  Sangat Kritis — eskalasi tinggi    │  ║
║  └─────────────┴───────────────┴──────────────────────────────────────┘  ║
║                                                                           ║
║  Mengapa Aging Penting?                                                   ║
║  ├── Semakin tua tiket → semakin besar risiko pelanggaran kontrak       ║
║  ├── Aging > 90 hari → berpotensi kena denda penalti SLA                ║
║  ├── Aging jadi bahan evaluasi kinerja provider                          ║
║  └── Aging dijadikan dasar eskalasi ke manajemen / BPK                  ║
║                                                                           ║
╚═══════════════════════════════════════════════════════════════════════════╝
```

---

### 4.1 Troubleshoot Ticket — Manajemen Tiket Gangguan

**Modul**: `/ticket/troubleshoot-ticket`

#### Apa itu?

Sistem manajemen gangguan layanan internet di NMT. Setiap tiket merepresentasikan **satu kejadian site down** yang perlu ditangani, diinvestigasi, dan diselesaikan secara terstruktur melibatkan beberapa pihak: sistem otomatis, PMU, Provider/ISP, dan Administrator.

#### Tipe Data Tiket

| Tipe | Kondisi | Keterangan |
|---|---|---|
| **V2** | Site Down > 5 hari | Gangguan berat — prioritas tinggi, potensi denda besar |
| **V3** | Site Down > 2 hari | Gangguan sedang — perlu penanganan cepat |
| **V4** | Site Down > 2 hari (khusus AP) | Gangguan access point — fokus pada WiFi, teknologi berbeda |

#### Siapa yang Terlibat & Peran Masing-Masing

| Peran | Fungsi | Akses Modul |
|---|---|---|
| **Sistem Monitoring** | Membuka tiket otomatis saat sensor mendeteksi site down | Otomatis (tanpa intervensi manusia) |
| **PMU** | Membuka tiket manual, menyetujui/menolak aktivitas, mengawasi SLA, menerbitkan SP1/SP2/SP3 | Full akses + Approval |
| **Provider/ISP** | Menginvestigasi di lapangan, mengisi aktivitas, mengajukan perpanjangan TTR | Isi aktivitas + Ajukan perpanjangan |
| **Administrator** | Mengelola tiket, melakukan action request, resolve tiket | Full akses + Action Request + Resolve |
| **Operator** | Membantu pengelolaan tiket, melakukan action request | Action Request + Resolve |
| **BPK** | Hanya melihat (auditor eksternal) | Read-only (Resolve tidak tersedia) |

---

#### Tab 1 — List (Daftar Tiket)

Tabel utama berisi seluruh tiket gangguan dengan kolom:

| Kolom | Keterangan Bisnis |
|---|---|
| Ticket ID / Ticket ID (New) | Identitas tiket dari sistem lama dan alias baru |
| Site Status | Status kondisi site saat ini (Up/Down/Warning) |
| Provider | ISP yang bertanggung jawab atas site |
| Contract Number | Nomor kontrak yang terkait |
| Site Uniq ID | ID unik site — bisa diklik untuk melihat grafik sensor history |
| Status by System | Status menurut monitoring otomatis (OPEN / RESOLVED) |
| Status by PMU | Status menurut penilaian PMU (OPEN / CLOSED) |
| Action Taken | Tindakan yang sudah diambil oleh provider |
| Kriteria Problem | Kategori jenis masalah |
| Problem | Deskripsi lengkap masalah |
| Status Peringatan | Surat peringatan yang sudah diterbitkan (SP1/SP2/SP3) |
| Actual Online | Tanggal site kembali online (jika sudah pulih) |
| Ticket Aging | Berapa hari tiket sudah berjalan |
| Provinsi / Technology | Lokasi dan teknologi site |

#### Expandable Row

Setiap baris bisa di-expand untuk melihat informasi tambahan:
- Modem uptime, AP uptime
- Detail problem
- Eskalasi
- Deskripsi utama

#### Aksi di Tabel

| Aksi | Keterangan | Siapa yang Bisa |
|---|---|---|
| **Manage Ticket** | Masuk ke halaman detail pengelolaan tiket | Semua (kecuali BPK untuk aksi tulis) |
| **Action Request** | Mengajukan permintaan tindakan khusus | Administrator, Operator (tiket harus terhubung kontrak) |
| **Resolve Ticket** | Menutup tiket secara manual (bisa bulk) | Administrator, PMU (tidak tersedia untuk BPK) |

#### Filter

Filter tersedia sangat granular untuk kebutuhan operasional:
- Provider, Site Name, Site Uniq ID, Ticket ID
- Status by PMU, Status by System
- Action Taken, LC Type
- Status Warning / Surat Type
- Rentang tanggal online/buka/tutup
- Ticket Aging range
- Tipe Data (V2/V3/V4)
- Site dalam Renovasi Gedung
- Provinsi, Technology
- Archived, kategori kontrak (dengan/tanpa kontrak, dummy)
- Contract Date
- Use Autofill Rules (Administrator/Operator)

---

#### Tab 2 — Export Excel

Pengguna bisa meminta generate file Excel dari daftar tiket sesuai filter yang dipasang.

**Fitur kritis:**
- Filter di tab ini **shared** dengan tab List — filter yang sama berlaku untuk keduanya
- Klik tombol **Request** di panel filter untuk mengirim permintaan export
- Tabel riwayat export menampilkan semua request beserta statusnya dan tombol download

---

#### Tab 3 — Activity Approval *(Administrator, PMU, Provider)*

Tab ini menampilkan daftar permohonan approval aktivitas tiket yang diajukan oleh Provider/ISP.

**Alur Detail:**
```
Provider mengajukan laporan aktivitas
(misalnya konfirmasi perbaikan, penggantian perangkat)
        ↓
Permintaan masuk ke tab ini dengan status "Waiting for Approval"
        ↓
PMU atau Administrator mereview:
  ├── Buka lampiran untuk melihat bukti dokumen
  ├── Evaluasi kecukupan bukti
  └── Putuskan:
        ├── Approve → Aktivitas disetujui, lanjut proses
        └── Reject → Wajib isi Rejection Note sebagai alasan penolakan
            → Provider harus perbaiki & submit ulang (siklus berulang)
```

---

#### Tab 4 — Perpanjangan TTR *(Opsional, dikontrol flag IS_SHOW_TTR)*

TTR adalah **Time to Resolve** — batas waktu penyelesaian gangguan yang diatur dalam kontrak.

**Mengapa perlu perpanjangan?**
Ketika provider tidak bisa menyelesaikan gangguan dalam batas waktu yang ditetapkan (misalnya karena kendala cuaca, akses geografis, atau keterbatasan sparepart), mereka mengajukan perpanjangan TTR untuk menghindari denda penalti.

**Alur Detail:**
```
Provider mengajukan permohonan perpanjangan
dengan remark (alasan) dan dokumen pendukung (bukti kendala lapangan)
        ↓
Permintaan masuk dengan status "Waiting for Approval"
        ↓
PMU atau Administrator mereview:
  ├── Buka lampiran untuk verifikasi alasan
  └── Putuskan:
        ├── Approve → TTR diperpanjang, batas waktu baru ditetapkan
        └── Reject → Wajib isi Rejection Note
            → Provider tetap harus menyelesaikan dalam TTR asal
```

Data di tab ini auto-refresh setiap 10 detik.

---

#### Halaman Manage Tiket (`/ticket/troubleshoot-ticket/manage/[id]`)

Halaman detail per tiket dengan dua area utama:

**Area Kiri — Log Aktivitas:**
- Timeline kronologis semua aktivitas yang pernah terjadi pada tiket ini
- Ditampilkan seperti bubble chat — pesan dari user login muncul di kanan, dari orang lain di kiri
- Setiap bubble mencatat: siapa yang melakukan, kapan, dan apa yang berubah
- Berguna untuk melacak riwayat penanganan dari awal hingga saat ini

**Area Kanan — Detail Tiket:**
- Status by System dan Status by PMU saat ini
- Tombol **Resolve Ticket** — untuk menutup tiket secara manual (tidak tersedia untuk grup BPK)
- Detail site, kontrak, masalah, dan tindakan yang sudah diambil

---

#### Halaman Action Request (`/ticket/troubleshoot-ticket/action-request/[id]`)

Halaman khusus untuk mengajukan permintaan tindakan administratif pada tiket.

**Tipe aksi yang tersedia:**

| Aksi | Keterangan | Memerlukan Action Date |
|---|---|---|
| `archive` | Mengarsipkan tiket (tersembunyi dari daftar utama) | Tidak |
| `show` | Menampilkan kembali tiket yang tersembunyi | Tidak |
| `close` | Menutup tiket secara definitif | Ya |
| `change_close_date` | Mengubah tanggal penutupan yang sudah ada | Ya |

**Aturan:**
- Setiap action request **wajib** dilampiri bukti dokumen (PDF, DOCX, gambar, atau video)
- Tanpa lampiran → submit ditolak sistem
- Riwayatnya dapat dilihat di tab **Action Request Log**

---

#### Ringkasan Alur Bisnis Utuh

```
┌─────────────────────────────────────────────────────────────────────────┐
│                                                                         │
│  FASE 1: DETEKSI                                                        │
│  ┌──────────────┐      ┌──────────────┐                                │
│  │ Sensor PRTG  │      │ Laporan PMU  │                                │
│  │ (Otomatis)   │      │ (Manual)     │                                │
│  └──────┬───────┘      └──────┬───────┘                                │
│         └──────────┬──────────┘                                         │
│                    ▼                                                    │
│         ┌─────────────────────┐                                         │
│         │  TIKET DIBUAT      │                                         │
│         │  Status: OPEN       │                                         │
│         └──────────┬──────────┘                                         │
│                    │                                                    │
│  FASE 2: INVESTIGASI                                                    │
│                    ▼                                                    │
│         ┌─────────────────────┐                                         │
│         │  Provider turun     │                                         │
│         │  ke lapangan        │                                         │
│         │  Investigasi &      │                                         │
│         │  isi aktivitas      │                                         │
│         └──────────┬──────────┘                                         │
│                    │                                                    │
│  FASE 3: APPROVAL                                                       │
│                    ▼                                                    │
│         ┌─────────────────────┐                                         │
│         │  Activity Approval  │                                         │
│         │  PMU/Admin review   │                                         │
│         │  Approve / Reject   │                                         │
│         └──────────┬──────────┘                                         │
│                    │                                                    │
│  FASE 4: MONITORING TTR                                                 │
│                    ▼                                                    │
│         ┌─────────────────────┐                                         │
│         │  Cek TTR            │                                         │
│         │  Cukup? ──YA──▶ Selesaikan normal                           │
│         │    │                                                         │
│         │    TIDAK                                                      │
│         │    │                                                         │
│         │    ▼                                                         │
│         │  Perpanjangan TTR ──▶ PMU/Admin approve/reject              │
│         └──────────┬──────────┘                                         │
│                    │                                                    │
│  FASE 5: RESOLUSI                                                       │
│                    ▼                                                    │
│         ┌───────────────────────────────┐                               │      
│         │  Site Kembali Online          │                               │
│         │  (Auto / Manual)              │                               │
│         │  Status: RESOLVED (By System) │                               │      │         │  / CLOSED (By PMU)            │                               │      │         │                               │                               │
│         └───────────────────────────────┘                               │
│                                                                         │
└─────────────────────────────────────────────────────────────────────────┘
```

#### Ticket Aging — Indikator SLA

| Rentang | Keterangan | Urgensi | Tindakan |
|---|---|---|---|
| **< 30 hari** | Tiket masih dalam batas normal | Normal | Monitor rutin |
| **30-60 hari** | Mulai mendekati batas SLA | Waspada | Percepat penanganan |
| **60-90 hari** | Sudah melampaui batas normal | Kritis | Eskalasi ke manajemen |
| **> 90 hari** | Sangat kritis — risiko pelanggaran kontrak | Eskalasi tinggi | Siapkan surat peringatan / klaim penalti |

Chip aging di header sangat penting untuk memantau SLA — semakin tua tiket, semakin besar risiko pelanggaran kontrak dan denda finansial.

---

### Mengapa Status Tiket "Resolved" (System) vs "Closed" (PMU)?

Dalam modul Troubleshoot Ticket, terdapat **dua status penutupan** yang tampak mirip namun memiliki makna bisnis yang sangat berbeda. Pemisahan ini bukan kebetulan — ini adalah **desain arsitektur status berlapis** yang merupakan pola ITIL Incident Management.

#### Perbedaan Fundamental

| | Resolved (by System) | Closed (by PMU) |
|---|---|---|
| **Siapa yang menentukan?** | Sistem monitoring otomatis (PRTG/Zabbix) | Manusia (PMU/Admin) |
| **Apa yang diukur?** | **Kondisi teknis** — apakah perangkat sudah berfungsi? | **Kondisi administratif** — apakah proses penanganan sudah selesai? |
| **Sifat** | Objektif, berbasis data sensor | Subjektif, berbasis penilaian manusia |
| **Kapan terjadi?** | Saat modem merespons Ping lagi, SQF di atas threshold | Setelah PMU review seluruh aktivitas dan yakin penanganan memadai |
| **Perspektif** | *"Site sudah online"* | *"Tiket ini sudah selesai ditangani dan terdokumentasi"* |

#### Analogi Sederhana

Bayangkan sebuah gedung yang terjadi kebakaran:

- **"Resolved"** = Api sudah padam (kondisi teknis teratasi)
- **"Closed"** = Tim pemadam sudah selesai beres-beres, laporan sudah ditulis, asuransi sudah diklaim, gedung sudah dinyatakan layak pakai oleh instansi terkait (proses administratif selesai)

Api padam belum tentu gedung bisa langsung dipakai — masih ada proses verifikasi, dokumentasi, dan persetujuan.

#### Dalam Konteks NMS Akses Internet

```
Site Down
    │
    ▼
Provider perbaiki perangkat di lapangan
    │
    ▼
Sensor PRTG mendeteksi: modem merespons ping lagi
    │
    ▼
┌─────────────────────────────────────────────┐
│  STATUS: RESOLVED (by System)               │
│                                             │
│  "Secara teknis, perangkat sudah berfungsi" │
│  "Modem sudah online, SQF bagus"            │
│                                             │
│  TAPI:                                      │
│  ├── Apakah provider sudah isi laporan      │
│  │   aktivitas dengan lengkap?              │
│  ├── Apakah ada dokumen pendukung?          │
│  ├── Apakah kriteria problem sudah benar?   │
│  ├── Apakah ada tindakan lanjutan yang      │
│  │   belum diselesaikan?                    │
│  └── Apakah PMU sudah review & setuju?      │
└─────────────────────────────────────────────┘
    │
    ▼
PMU review → "Penanganan ini memadai"
    │
    ▼
┌─────────────────────────────────────────────┐
│  STATUS: CLOSED (by PMU)                    │
│                                             │
│  "Secara administratif, tiket ini selesai"  │
│  "Seluruh proses sudah terdokumentasi"      │
│  "Tidak ada tindakan lanjutan yang tertinggal"│
│  "Tiket bisa diarsipkan"                    │
└─────────────────────────────────────────────┘
```

#### Mengapa Penting Dipisah?

**1. Accountability & Audit Trail**
- "Resolved" membuktikan **kapan teknis selesai** — site kembali online
- "Closed" membuktikan **kapan administrasi selesai** — proses penanganan tuntas
- Selisih waktu antara Resolved → Closed = **efisiensi birokrasi** provider/PMU

**2. Mencegah Penutupan Prematur**
- Jika hanya ada satu status "Closed", ada risiko tiket ditutup oleh sistem sebelum PMU sempat review
- Dengan pemisahan ini, PMU **tetap memiliki gate terakhir** sebelum tiket benar-benar selesai

**3. Dukungan SLA & Penalti**
- **SLA teknis**: diukur dari tiket dibuka → **Resolved** (berapa hari site down)
- **SLA administratif**: diukur dari Resolved → **Closed** (berapa hari proses selesai)
- Jika Resolved cepat tapi Closed lambat → masalah di **proses administrasi**, bukan teknis

**4. Mendukung Dua Mode Penutupan**
- **Auto-resolve**: Sistem otomatis mark "Resolved" saat site online → tapi PMU masih bisa review sebelum "Closed"
- **Manual resolve**: Admin/PMU langsung "Resolve" + "Closed" sekaligus untuk kasus tertentu

#### Peta Status Lengkap

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│  Status by System          Status by PMU                            │
│  (Otomatis)                (Manual)                                 │
│                                                                     │
│  ┌──────────┐              ┌──────────┐                             │
│  │  OPEN    │─────────────▶│  OPEN    │  Tiket baru dibuat          │
│  └──────────┘              └──────────┘                             │
│       │                         │                                   │
│       │ Sensor mendeteksi       │ PMU mulai review                  │
│       │ site down               │                                   │
│       ▼                         ▼                                   │
│  ┌──────────┐              ┌──────────┐                             │
│  │  OPEN    │              │  OPEN    │  Provider investigasi       │
│  └──────────┘              └──────────┘                             │
│       │                         │                                   │
│       │ Site kembali online     │ PMU setelah review:               │
│       │                         │ "Penanganan memadai"              │
│       ▼                         ▼                                   │
│  ┌──────────┐              ┌──────────┐                             │
│  │ RESOLVED │─────────────▶│ CLOSED   │  Tiket selesai              │
│  └──────────┘              └──────────┘                             │
│       │                                                         │
│       │ PMU belum review / ada catatan                        │
│       │                                                         │
│       ▼                                                         │
│  ┌──────────┐                                                   │
│  │ RESOLVED │  Site online tapi proses administratif belum tuntas│
│  └──────────┘                                                   │
│                                                                  │
└─────────────────────────────────────────────────────────────────────┘
```

#### Kesimpulan

Pemisahan "Resolved" (System) dan "Closed" (PMU) adalah **mekanisme pengendalian internal** yang memastikan:

1. Keputusan teknis (site sudah online) dipisah dari keputusan administratif (penanganan memadai)
2. PMU tetap memiliki otoritas sebagai **gatekeeper terakhir**
3. Setiap tahapan terdokumentasi dan bisa diaudit
4. Metrik SLA bisa diukur secara lebih granular (teknis vs administratif)

---

## SIKLUS 5: PEMELIHARAAN PREVENTIF (PROAKTIF) (1 modul)

### Konteks Bisnis

Berbeda dari Troubleshoot Ticket yang **reaktif** (menangani gangguan yang sudah terjadi), Preventive Maintenance bersifat **proaktif** — dijalankan untuk mencegah atau menindaklanjuti potensi masalah di lapangan secara terjadwal dan terdokumentasi.

**Analogi sederhana:**
- Troubleshoot = dokter gawat darurat (menangani pasien yang sudah jatuh sakit)
- Preventive Maintenance = dokter umum untuk check-up berkala (memastikan pasien tetap sehat)

```
┌─────────────────────────────────────────────────────────────────────┐
│                   PEMELIHARAAN PREVENTIF (PROAKTIF)                 │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │              TIKET PM DIBUAT                                │   │
│  │              (Oleh Admin/Internal)                           │   │
│  │                                                             │   │
│  │  Pilih: Site + Provider + Root Cause                        │   │
│  │  Status: "open"                                             │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │              PENYEDIA ISI FORM DI LAPANGAN                  │   │
│  │                                                             │   │
│  │  Form bersifat DINAMIS (dikonfigurasi Admin)                │   │
│  │  Field standar:                                             │   │
│  │  ├── Waktu Kedatangan (kapan teknisi tiba)                 │   │
│  │  ├── Waktu Penyelesaian (kapan pekerjaan selesai)          │   │
│  │  ├── Foto dokumentasi                                      │   │
│  │  └── Data teknis sesuai config form                         │   │
│  │                                                             │   │
│  │  Dua aksi:                                                  │   │
│  │  ├── SAVE → Simpan progress (status tidak berubah)          │   │
│  │  └── SUBMIT → Kirim ke tahap review (status: "review")     │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │              ADMIN REVIEW DI ACTIVITY LOG                    │   │
│  │                                                             │   │
│  │  ┌──────────────┐  ┌──────────────┐                        │   │
│  │  │ APPROVE PM   │  │ REJECT PM    │                        │   │
│  │  │              │  │              │                        │   │
│  │  │ Status:      │  │ Status:      │                        │   │
│  │  │ "approved"   │  │ "revision"   │                        │   │
│  │  │              │  │              │                        │   │
│  │  │ Download     │  │ Penyedia     │                        │   │
│  │  │ Report PDF   │  │ Perbaiki &   │                        │   │
│  │  │              │  │ Submit Ulang  │                        │   │
│  │  │              │  │ (siklus bisa  │                        │   │
│  │  │              │  │  berulang)    │                        │   │
│  │  └──────────────┘  └──────────────┘                        │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

### 5.1 Preventive Maintenance — Sistem Dokumentasi & Pengendalian Kualitas

**Modul**: `/ticket/preventive-maintenance`

#### Apa itu?

Sistem pengelolaan kegiatan pemeliharaan preventif di lokasi site jaringan internet. Melibatkan tiga pihak utama:
- **Admin/Internal** — membuat dan mereview tiket
- **Penyedia/Teknisi** — mengisi laporan di lapangan
- **Sistem** — mencatat setiap aktivitas sebagai bukti tertulis

#### Hak Akses per Grup

| Grup | Akses |
|---|---|
| **Admin / Internal** | Buat tiket baru, review, approve/reject, export, config form, bulk import |
| **Penyedia (Vendor/Teknisi)** | Isi dan submit form laporan — tidak bisa akses Bulk Import, Config Form, Export Tickets, Add New |
| **Viewer** | Hanya baca — form tidak bisa diedit |

---

#### Tab 1 — Dashboard PM

Tabel daftar semua tiket PM dengan kolom:

| Kolom | Keterangan |
|---|---|
| Site Unique ID | ID unik site yang di-PM |
| PM ID | Nomor urut PM (pm_sequence) |
| Provider | Nama penyedia layanan |
| Root Cause | Penyebab masalah yang dicatat saat buat tiket |
| Status | Status approval tiket (lihat di bawah) |
| Form Submission | Tombol langsung ke halaman form isian |
| Action | Tombol ke halaman Activity Log |

**Status tiket PM:**

| Status | Keterangan |
|---|---|
| **Open** | Tiket baru dibuat, menunggu pengisian dari Penyedia |
| **Review** | Penyedia sudah submit form, menunggu review dari Admin |
| **Revision** | Admin menolak, Penyedia harus perbaiki dan submit ulang |
| **Approved** | Admin menyetujui, proses selesai dan laporan bisa didownload |

**Aksi Admin dari tab ini:**
- **Add New** — membuat tiket PM baru (pilih Site, Provider, isi Root Cause)
- **Export Tickets** — download semua tiket PM ke Excel sesuai filter aktif
- **Filter** — filter berdasarkan Site (multi), Provider (multi), PM ID, dan Status

---

#### Tab 2 — Bulk Import *(Admin saja)*

Untuk membuat banyak tiket PM sekaligus via file Excel.

**Alur:**
```
1. Export template Excel
   (bisa difilter per Site & Provider agar data pre-filled)
        ↓
2. Isi data di template
   (kolom wajib: Site ID, Provider ID, Root Cause)
        ↓
3. Upload file → sistem validasi header dan sel wajib
        ↓
4. Preview tabel 200 baris pertama ditampilkan untuk konfirmasi
        ↓
5. Klik "Start Import" → backend proses secara async
        ↓
6. Sistem polling otomatis tiap 5 detik sampai status DONE
        ↓
7. Hasil import (termasuk baris yang gagal) didownload
   otomatis sebagai Excel
```

**Jika ada baris tidak valid:**
- Tabel error ditampilkan lengkap dengan nomor baris, nama kolom, dan pesan errornya

---

#### Tab 3 — Config Form *(Admin saja)*

Halaman konfigurasi schema form yang akan diisi Penyedia di lapangan. **Form PM bersifat dinamis** — Admin bisa menambah, mengedit, mengubah urutan, dan menghapus field tanpa perlu deployment ulang.

**Struktur form:** Hierarki Group → Field (bisa juga Group → Array → Kolom).

**Tipe field yang bisa dikonfigurasi:**

| Tipe | Contoh Penggunaan |
|---|---|
| Free Text | Nama teknisi, keterangan singkat |
| Date Time | Waktu kedatangan, waktu penyelesaian |
| Dropdown | Pilihan kondisi perangkat (Baik/Rusak/Perlu Perbaikan) |
| Date | Tanggal inspeksi |
| Attachment | Foto dokumentasi, bukti foto |
| Text Area | Deskripsi detail temuan |
| Integer | Jumlah perangkat, jumlah user |
| Float | Nilai pengukuran (dBm, MHz) |

**Pengaturan per field:**
- Label yang tampil ke user
- Nama kolom di database (`db_field_name`)
- Satuan (jam, meter, dBm, dll.)
- Tipe field
- Opsi dropdown (jika tipe dropdown)
- Apakah field tersebut wajib diisi

Perubahan config langsung berlaku untuk semua pengisian form PM berikutnya.

---

#### Halaman Form Isian (`/ticket/preventive-maintenance/form?pm_id=X`)

Halaman yang diakses Penyedia/Teknisi untuk mengisi laporan PM di lapangan.

**Field standar yang selalu ada:**
- **Waktu Kedatangan** — kapan teknisi tiba di site
- **Waktu Penyelesaian** — kapan pekerjaan selesai

**Validasi bisnis penting:**

| Aturan | Konsekuensi |
|---|---|
| Waktu kedatangan harus diisi sebelum waktu penyelesaian | Field penyelesaian diblokir sampai kedatangan terisi |
| Waktu penyelesaian tidak boleh lebih awal dari kedatangan | Sistem otomatis mengosongkan field dan menampilkan peringatan |
| Seluruh field wajib harus terisi | Submit diblokir sampai semua terisi |
| Attachment harus format yang valid | File tidak valid ditolak |
| Tombol Save/Submit diblokir selama ada file yang masih upload | Tidak ada data yang hilang |

**Dua aksi utama (hanya Penyedia):**

| Aksi | Keterangan |
|---|---|
| **Save** | Menyimpan progress tanpa mengubah status. Aman untuk dicek oleh Admin tanpa mengganggu alur review |
| **Submit** | Mengirim form ke tahap review (hanya bisa dari status `open` atau `revision`) |

**Fitur keamanan data:**
- Setiap kali file/foto berhasil diupload, form otomatis tersimpan ke backend — teknisi tidak akan kehilangan data meskipun tiba-tiba menutup halaman
- Form menjadi read-only begitu status tiket sudah `approved`

---

#### Halaman Activity Log (`/ticket/preventive-maintenance/activity-log/[id]`)

Halaman detail satu tiket PM, dibagi menjadi dua area:

**Area Kiri (70%) — Log Aktivitas:**
- Timeline percakapan berisi semua aktivitas yang pernah terjadi
- Ditampilkan seperti bubble chat — pesan dari user yang sedang login muncul di kanan, dari orang lain di kiri
- Setiap bubble menampilkan: nama user, chip status saat aktivitas itu terjadi, catatan/notes, dan timestamp

**Area Kanan (30%) — Detail Site:**
- Site Unique ID, Site Name, Provider Name
- Lokasi: Provinsi, Kabupaten, Kecamatan, Kelurahan
- Root Cause saat ini
- Waktu dibuat dan diperbarui
- **Peta interaktif** menampilkan posisi site secara visual

Admin (non-Penyedia) bisa mengedit Root Cause langsung dari halaman ini jika ada koreksi tanpa harus membuat ulang tiket.

**Panel Review** (muncul di bagian bawah hanya jika Admin dan status = `review`):
- Field **Notes** (wajib diisi sebagai dokumentasi keputusan)
- Tombol **Reject PM** → status berubah ke `revision`, Penyedia harus perbaiki
- Tombol **Approve PM** → status berubah ke `approved`, proses selesai

Jika tiket sudah `approved`, tombol **Download Report** muncul di header untuk mendownload laporan PDF resmi hasil kegiatan PM.

---

#### Ringkasan Alur Bisnis

```
Admin Buat Tiket PM
(Site + Provider + Root Cause)
        ↓
  Status: "open"
        ↓
Penyedia Buka Form Submission
Isi form lapangan: waktu kedatangan,
waktu penyelesaian, foto, data teknis
        ↓
Penyedia Klik Submit
        ↓
  Status: "review"
        ↓
Admin Review di Activity Log
        ↓
    ┌───────────┬───────────┐
    ↓           ↓
 Approve PM   Reject PM
    ↓           ↓
"approved"   "revision"
    ↓           ↓
Download     Penyedia Perbaiki
Report PDF   & Submit Ulang
             (siklus bisa berulang)
```

---

## SIKLUS 6: EVALUASI & REKONSILIASI (2 modul)

### Konteks Bisnis

Setelah site beroperasi selama satu periode (biasanya bulanan), pertanyaan bisnis utamanya adalah: **"Apakah provider memenuhi SLA yang dijanjikan?"**

Siklus ini menjawab pertanyaan tersebut melalui dua modul:
1. **Evaluation Reports** — menghitung skor SLA berdasarkan data sensor telemetri
2. **Evaluation Submission** — merekonsiliasi hasil evaluasi dengan tanggapan provider

```
┌─────────────────────────────────────────────────────────────────────┐
│                   EVALUASI & REKONSILIASI                            │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │              DATA SENSOR TELEMETRI                          │   │
│  │              (Bulan yang sedang dievaluasi)                  │   │
│  │                                                             │   │
│  │  Modem Uptime, Ping, SQF, Traffic, DHCP, AP1/AP2           │   │
│  │  ↓                                                          │   │
│  │  Jutaan data point dari ribuan site                         │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │              EVALUATION REPORTS                             │   │
│  │              (Modul Analitis Utama)                         │   │
│  │                                                             │   │
│  │  1. Konfigurasi formula perhitungan                         │   │
│  │     (Granularity, Date Range, Koefisien)                    │   │
│  │  2. Filter site (Provider, Wilayah, Teknologi)              │   │
│  │  3. Kalkulasi per site:                                     │   │
│  │     ├── Sensor → Average → Evaluasi → Hasil → Rekomendasi  │   │
│  │     └── Export bulk ke Excel (async)                        │   │
│  │  4. Auto Approval (untuk periode rutin)                     │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │              EVALUATION SUBMISSION                          │   │
│  │              (Rekonsiliasi Dua Arah)                        │   │
│  │                                                             │   │
│  │  Provider menerima hasil evaluasi → lalu:                   │   │
│  │  1. Tinjau utilisasi penggunaan internet                   │   │
│  │  2. Berikan tanggapan & analisis teknis                    │   │
│  │  3. Update password AP (AP1 & AP2)                         │   │
│  │  4. Upload via Import Excel (bulk)                          │   │
│  │                                                             │   │
│  │  Output: Data valid & rekonsiliasi selesai                  │   │
│  │  → Siap masuk siklus BA Verifikasi & Billing                │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

### 6.1 Evaluation Reports — Mesin Analitis & Audit SLA

**Modul**: `/reports/evaluation`

#### Apa itu?

Mesin evaluasi kinerja analitis dan audit performa jaringan (Data Mart Engine). Memproses data telemetri mentah dari ribuan sensor dan mengubahnya menjadi **metrik kepatuhan SLA, skor performa, indikator kelaikan, serta rekomendasi teknis**.

#### Peran Strategis

1. **Menilai apakah provider memenuhi SLA** yang dijanjikan dalam kontrak
2. **Menjadi data dasar** sebelum penerbitan BA Verifikasi dan proses billing
3. **Mendeteksi anomali operasional** untuk tindakan preventif atau perbaikan

---

#### Tab 1 — Display Data

**Summary di Header (Site Chips):**

| Kelompok | Metrik |
|---|---|
| **All Sites** | Total, Up (Hijau), Others (Kuning), Down (Merah) |
| **Satria Sites** | Total, Up, Others, Down |
| **Non-Satria Sites** | Total, Up, Others, Down |

**Tabel Daftar Site:**

| Kolom | Keterangan |
|---|---|
| Checkbox Selection | Memilih site untuk kalkulasi/ekspor parsial |
| Site ID | Identitas unik site |
| Nomor Kontrak | Kontrak yang menaungi site |
| Penyedia | Nama Provider/ISP |
| Lokasi | Nama lokasi fisik |
| Teknologi | Tipe teknologi (VSAT, Terestrial, Fiber Optic) |
| Action | Tombol **Calculate** untuk memicu evaluasi |

**Dialog Hasil Kalkulasi (Calculate Result Dialog):**

Ketika tombol Calculate diklik, sistem menampilkan popup interaktif **Evaluation Result** dengan 5 sub-tab:

| Sub-Tab | Isi |
|---|---|
| **Sensor** | Rincian data time-series harian dari seluruh sensor |
| **Average** | Rata-rata masing-masing parameter selama rentang evaluasi |
| **Evaluasi** | Perbandingan nilai aktual vs ambang batas (threshold) SLA |
| **Hasil Evaluasi** | Kesimpulan status kelaikan teknis site |
| **Rekomendasi** | Saran tindakan otomatis (tiket PM, penyesuaian perangkat, klaim penalti) |

---

#### Tab 2 — Export (Bulk Export Laporan)

Untuk meminta kalkulasi dan ekspor laporan evaluasi skala besar secara async di background.

**Aksi di Header:**
- **Refresh** — muat ulang status antrean
- **Export Excel** — kirim permintaan ekspor baru
- **Template Site Selection** — panduan format file Excel untuk site kustom

**Tabel Riwayat:**

| Kolom | Keterangan |
|---|---|
| Task ID | ID unik proses di server backend |
| Parameters | Rincian parameter kalkulasi |
| Is Approved | Status persetujuan (Approved / Pending) |
| Status | Processing / Completed Successfully / Error |
| Status Progress | Persentase atau tahapan pengerjaan |
| Requested By | Pemohon ekspor |
| Requested At / Finished At | Waktu pengajuan dan selesai |

---

#### Tab 3 — Auto Approval *(Khusus Administrator & Operator)*

Untuk periode evaluasi rutin, sistem bisa menyetujui secara otomatis tanpa persetujuan manual berulang kali.

**Fitur:**
- **Add New** — tentukan rentang tanggal (Start Date s/d End Date) di mana seluruh laporan evaluasi yang dibuat dalam rentang tersebut otomatis berstatus *Approved*
- **Edit & Delete** — ubah atau hapus rentang persetujuan otomatis

---

#### Panel Konfigurasi Kalkulasi (Config Calculate)

Panel drawer di sisi kanan untuk menyesuaikan formula dan parameter perhitungan:

**1. Pengaturan Dasar:**

| Parameter | Opsi | Keterangan |
|---|---|---|
| **Granularity** | `monthly` / `daily` / `custom` | monthly: agregat bulanan; daily: harian (opsi aggregate); custom: interval fleksibel |
| **Date Range** | Date picker | Rentang tanggal data sensor |
| **Show Columns** | Multi-select | Pilih metrik yang diinginkan (kolom mandatori kontrak otomatis terkunci) |

**2. Konstanta Lanjutan (Advanced Formula Constants):**

| Konstanta | Default | Keterangan |
|---|---|---|
| Max Speed Constant | 0.9 | Koefisien kecepatan maksimal |
| Work Day Constant | 20 hari | Hari kerja standar |
| Uptime Reference Constant | 30 hari | Acuan uptime |
| Traffic Constant 1 & 2 | 0.3 dan 0.5 | Koefisien trafik |
| SQF Constant | 10 dBm | Ambang kualitas sinyal |
| Percentage Precision | - | Jumlah angka desimal pada persentase |

**Tombol Aksi:**
- **Update Default Value** — simpan nilai baru sebagai standar sistem
- **Reset to Default** — kembalikan ke formula standar awal (dengan konfirmasi)

---

#### Panel Filter Site (Filter Sites)

| Filter | Keterangan |
|---|---|
| Hierarki Kontrak | Provider → Root Contract → Contract |
| Lokasi | Provinsi, Kabupaten |
| Kondisi Operasional | Status site (Up/Down/Others), SQF Range, Modem Downtime |
| Tipe Layanan | Site Type (BMN/Layanan), Teknologi, SLA Type |
| Upload File Site Selection | Filter hanya untuk site dari file Excel yang diunggah |

---

#### Ringkasan Alur Bisnis

```
           Data Sensor Telemetri Real-Time
           (Uptime, Ping, Traffic, SQF, AP)
                          ↓
          Tentukan Parameter di Config Calculate
             (Granularity, Date Range, Koefisien)
                          ↓
            Terapkan Filter / Pemilihan Site
                          ↓
    ┌─────────────────────┴─────────────────────┐
    ▼                                           ▼
[Uji Coba Single Site]                    [Bulk Export Laporan]
 Klik "Calculate"                          Klik "Export Excel"
        ↓                                           ↓
 Modal "Evaluation Result"                 Task Masuk Antrean Async
 (Sensor, Average, Evaluasi,                        ↓
   Hasil Evaluasi, Rekomendasi)             Auto Approval Check
        ↓                                           ↓
 Analisis Cepat Kondisi Site               Download File Excel Selesai
        │                                           │
        └─────────────────────┬─────────────────────┘
                              ↓
               Verifikasi SLA & Audit Finansial
                (Dasar Pembuatan BA Verifikasi)
```

---

### 6.2 Evaluation Submission — Rekonsiliasi Dua Arah

**Modul**: `/evaluation-submission`

#### Apa itu?

Sistem rekonsiliasi dua arah dan pelaporan tanggapan evaluasi dari pihak Provider/ISP atas kinerja operasional site jaringan pada periode bulanan tertentu.

#### Mengapa Perlu Rekonsiliasi?

Hasil evaluasi dari Evaluation Reports adalah **data mentah dari sistem monitoring**. Namun ada kondisi di lapangan yang tidak bisa dideteksi oleh sensor:
- Utilisasi rendah karena sekolah sedang libur
- Gangguan akibat force majeure (cuaca, bencana alam)
- Perangkat sedang dalam perbaikan terjadwal
- Password AP perlu diperbarui

Provider harus memberikan **tanggapan dan bukti** atas kondisi-kondisi ini.

---

#### Tab 1 — Submission (Monitoring & Detail Tanggapan)

**Summary di Header:**

| Chip | Makna Bisnis |
|---|---|
| **Total Site** (Biru) | Total site yang dievaluasi pada periode terpilih |
| **Total Site Done** (Hijau) | Jumlah site yang sudah selesai disubmit |
| **Total Site Not Done** (Merah) | Jumlah site yang masih tertunda |
| **Total Utilisasi Tinggi** (Merah) | Site dengan trafik mendekati kapasitas maksimal |
| **Total Utilisasi Sedang** (Kuning) | Site dengan pemanfaatan normal |
| **Total Utilisasi Rendah** (Biru) | Site dengan trafik rendah |

**Tabel Daftar Submission:**

| Kolom | Keterangan |
|---|---|
| Site ID | Identitas unik site |
| Bandwidth | Kapasitas yang dialokasikan |
| ISP | Nama mitra penyedia |
| Nama Lokasi | Nama lokasi instansi |
| Utilisasi Penggunaan Internet | Rendah / Sedang / Tinggi |
| Status Submit | DONE (Hijau) atau NOT YET (Merah) |
| Action | Tombol mata (View Detail) |

**Dialog Rincian Submission:**
- Tanggapan / Hasil Analisis Finalisasi Evaluasi
- Status Config. Password (AP)
- Password AP1 & Password AP2
- Keterangan tambahan dari teknisi lapangan
- Status Submission (DONE / NOT YET)

---

#### Tab 2 — Export Submission

Provider mengunduh data evaluasi dari tab ini sebagai acuan pengisian.

**Fitur:**
- Task ID, Parameters, Is Approved, Status Progress
- Download File saat selesai
- Auto Refresh setiap 20 detik

---

#### Tab 3 — Import Submission (Bulk Import)

Provider atau Administrator mengunggah tanggapan evaluasi bulanan dan password AP secara massal via Excel.

**Alur Import:**
```
1. Provider unduh data dari tab Export Submission
        ↓
2. Provider isi kolom:
   - Tanggapan analisis
   - Status konfigurasi password
   - Password AP1 & AP2
        ↓
3. Upload Excel (.xlsx/.xls)
        ↓
4. Klik "Start Import File" → server validasi & update (async)
        ↓
5. Riwayat dicatat di tabel Submission Item:
   - Input Filename
   - Current Stage
   - Total Update (berhasil)
   - Total Error (gagal)
        ↓
6. Download laporan log hasil impor jika ada kegagalan
```

---

#### Tab 4 — Summary Provider

**Papan pantau kepatuhan (compliance dashboard) antar-penyedia layanan.**

| Metrik | Keterangan |
|---|---|
| Provider ID & Name | Identitas ISP |
| Total Submit | Jumlah site yang ditugaskan |
| Total Error | Jumlah submission yang gagal |
| Done Count | Jumlah site selesai (DONE) |
| Not Yet Count | Jumlah site belum selesai (NOT YET) |
| Percentage (Done) | Progress bar persentase penyelesaian (0-100%) |

Melalui tab ini, manajemen NMT dan PMU bisa langsung mengidentifikasi **provider mana yang memiliki kinerja pelaporan terbaik** dan provider mana yang membutuhkan eskalasi.

---

#### Panel Filter

| Filter | Keterangan |
|---|---|
| Month Year | Periode evaluasi |
| Site ID | Multi-select pencarian site |
| Provider | Mitra penyedia |
| Status | done vs not yet |
| Utilisasi Penggunaan | Tinggi / Sedang / Rendah |

Setiap perubahan filter secara otomatis memperbarui tabel, ringkasan metrik chips, dan parameter URL browser.

---

#### Ringkasan Alur Bisnis

```
           Hasil Evaluasi Kinerja Bulanan Terbit
                            ↓
       Provider Unduh Data via "Export Submission"
                            ↓
   Provider Isi Form: Analisis, Status Config & Password AP
                            ↓
       Provider Unggah via "Import Submission" (Excel)
                            ↓
            Server Validasi & Update Data (Async)
                            ↓
 ┌──────────────────────────┴──────────────────────────┐
 ▼                                                     ▼
[Audit Tab Submission]                      [Pantau Tab Summary Provider]
 Cek Detail Form Per Site                    Cek Persentase Done Tiap ISP
  (Password AP, Analisis)                     (Evaluasi Disiplin & SLA)
 └──────────────────────────┬──────────────────────────┘
                            ↓
             Data Valid & Rekonsiliasi Selesai
          (Siap Masuk Siklus BA Verifikasi & Billing)
```

---

## KONEKSI ANTAR SIKLUS 4-5-6

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│  SIKLUS 3: MONITORING (dari dokumen sebelumnya)                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │ "Site DOWN terdeteksi oleh sensor PRTG"                     │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              │                                       │
│              ┌───────────────┴───────────────┐                      │
│              ▼                               ▼                      │
│  ┌───────────────────────┐     ┌───────────────────────┐          │
│  │ SIKLUS 4: GANGGUAN    │     │ SIKLUS 5: PREVENTIF   │          │
│  │ (REAKTIF)             │     │ (PROAKTIF)            │          │
│  │                       │     │                       │          │
│  │ Tiket dibuat          │     │ Tiket PM dibuat       │          │
│  │ Provider investigasi  │     │ secara terjadwal      │          │
│  │ Update aktivitas      │     │                       │          │
│  │ Activity approval     │     │                       │          │
│  │ Perpanjangan TTR      │     │                       │          │
│  │ Site kembali online   │     │                       │          │
│  └───────────┬───────────┘     └───────────┬───────────┘          │
│              │                               │                      │
│              └───────────────┬───────────────┘                      │
│                              ▼                                       │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │ SIKLUS 6: EVALUASI & REKONSILIASI                          │   │
│  │                                                             │   │
│  │ Evaluation Reports → Hitung skor SLA dari data sensor       │   │
│  │        ↓                                                    │   │
│  │ Evaluation Submission → Provider berikan tanggapan           │   │
│  │        ↓                                                    │   │
│  │ Data valid → Siap masuk BA Verifikasi & Billing             │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

### Prinsip Koneksi

| Siklus | Sifat | Menjawab Pertanyaan |
|---|---|---|
| **Siklus 4: Gangguan** | Reaktif | *"Site down, bagaimana cara memperbaikinya?"* |
| **Siklus 5: Preventif** | Proaktif | *"Bagaimana mencegah site down sebelum terjadi?"* |
| **Siklus 6: Evaluasi** | Analitis | *"Apakah provider memenuhi SLA yang dijanjikan?"* |

Siklus 4 dan 5 berjalan **paralel** — gangguan ditangani saat terjadi, sementara pemeliharaan preventif berjalan terjadwal. Keduanya menghasilkan data yang dikonsumsi oleh Siklus 6 untuk evaluasi kinerja agregat.

---

## RINGKASAN MODUL

| # | Siklus | Modul | Route |
|---|---|---|---|
| 1 | Penanganan Gangguan | Troubleshoot Ticket | `/ticket/troubleshoot-ticket` |
| 2 | Pemeliharaan Preventif | Preventive Maintenance | `/ticket/preventive-maintenance` |
| 3 | Evaluasi & Rekonsiliasi | Evaluation Reports | `/reports/evaluation` |
| 4 | Evaluasi & Rekonsiliasi | Evaluation Submission | `/evaluation-submission` |
| **Total** | | **4 modul** | |

---

## KONEKSI KE SIKLUS SEBELUMNYA & SESUDAHNYA

```
Siklus 1-3 (Data Master → Onboarding → Monitoring)
        ↓
  Monitoring mendeteksi gangguan / jadwal PM tiba
        ↓
Siklus 4-5 (Gangguan + Preventif)
        ↓
  Site kembali online / PM selesai
        ↓
Siklus 6 (Evaluasi & Rekonsiliasi)
        ↓
  Skor SLA dihitung, provider berikan tanggapan
        ↓
Siklus 7 (Dokumen Hukum & Pembayaran) → BA Verifikasi → Billing
```
