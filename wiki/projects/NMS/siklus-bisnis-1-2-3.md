# Siklus Bisnis NMS Akses Internet — Data Master, Onboarding & Monitoring

> Dokumentasi perspektif bisnis untuk memahami alur proses dari fondasi data hingga operasional monitoring.
> Author: ramaalfin | Modul terkait: 12 dari 30 modul yang dikerjakan.

---

## SIKLUS 1: TATA KELOLA DATA MASTER (6 modul)

### Mengapa Data Master adalah Fondasi

Bayangkan NMS Akses Internet sebagai sebuah **sistem operasional nasional** yang mengelola ribuan titik layanan internet di seluruh Indonesia — dari Sabang sampai Merauke, dari Miangas sampai Pulau Rote. Setiap titik ini memiliki:

- **Identitas**: Nama sekolah/puskesmas/kantor desa, koordinat GPS, ID unik
- **Konektivitas**: IP address, bandwidth (CIR/MIR), teknologi (VSAT/Fiber/Radio)
- **Kontrak**: Nomor kontrak induk, mitra ISP yang bertanggung jawab
- **Sensor**: 18+ jenis sensor PRTG/Zabbix yang memantau kesehatan perangkat
- **Segmen Antariksa**: Beam satelit, Provider LC, footprint cakupan

Tanpa data master yang akurat, **seluruh modul di atasnya akan menghasilkan output yang salah** — evaluation akan menghitung skor SLA yang keliru, billing akan menagih ke provider yang salah, BA Verifikasi akan mencantumkan site yang tidak valid.

```
┌─────────────────────────────────────────────────────────────────────┐
│                     TATA KELOLA DATA MASTER                         │
│                                                                     │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │                  DATA YANG DIKELOLA                         │   │
│  │                                                             │   │
│  │  Site: ID, Nama, Koordinat, Lokasi, Status                 │   │
│  │  Kontrak: Root Contract → Contract → Provider              │   │
│  │  Teknologi: VSAT/Fiber/Radio, Bandwidth, IP                │   │
│  │  Sensor: 18+ ObjID (Modem, Router, AP, HTTP)               │   │
│  │  Beam: Provider LC, Beam Name, Alias                       │   │
│  │  Data Source: Server PRTG/Zabbix (IP, Port, Kredensial)    │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  ┌──────────────┐ ┌──────────────┐ ┌──────────────┐               │
│  │ Import Site  │ │ Import Site  │ │ Site         │               │
│  │ Master       │ │ Master DKH   │ │ Relocation   │               │
│  │              │ │              │ │              │               │
│  │ Bulk update  │ │ Hak kontrak  │ │ Pindah       │               │
│  │ data site    │ │ legal (DKH)  │ │ perangkat    │               │
│  │ via Excel    │ │ dari dokumen  │ │ fisik ke     │               │
│  │              │ │ resmi PPK    │ │ lokasi baru  │               │
│  └──────┬───────┘ └──────┬───────┘ └──────┬───────┘               │
│         │                │                │                         │
│         └────────────────┼────────────────┘                         │
│                          ▼                                          │
│              ┌───────────────────────┐                              │
│              │    DATABASE MASTER    │                              │
│              │  (Single Source of    │                              │
│              │       Truth)          │                              │
│              └───────────┬───────────┘                              │
│                          │                                          │
│         ┌────────────────┼────────────────┐                        │
│         ▼                ▼                ▼                        │
│  ┌──────────────┐ ┌──────────────┐ ┌──────────────┐               │
│  │ Manager —    │ │ Manager —    │ │ Manager —    │               │
│  │ Provider     │ │ Beam         │ │ Data Source  │               │
│  │              │ │              │ │              │               │
│  │ Nama legal + │ │ Alokasi      │ │ Server       │               │
│  │ alias ISP    │ │ pancaran     │ │ PRTG/Zabbix  │               │
│  │              │ │ satelit      │ │ (IP, Port,   │               │
│  │              │ │              │ │  Kredensial) │               │
│  └──────────────┘ └──────────────┘ └──────────────┘               │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

### 1.1 Import Site Master — Gerbang Utama Data

**Modul**: `/upload-site-master/import-site-master`
**Route**: Import (Tab 1) + Download (Tab 2)

#### Apa itu?

Modul paling fundamental dalam seluruh ekosistem NMS. Berfungsi sebagai **gerbang utama pembaruan dan pengelolaan basis data inventaris site serta kontrak secara massal**.

#### Mengapa Penting?

Tanpa data site yang benar, tidak ada yang bisa dipantau. Modul ini menjawab pertanyaan bisnis paling dasar: **"Apa saja site yang kita kelola?"**

#### Alur Bisnis

```
Dokumen Excel dari Kementerian/PPK
        ↓
Admin download template dari tab Download
        ↓
Admin isi data site di Excel (ribuan baris sekaligus)
        ↓
Upload ke tab Import (dengan centang "Simulation" dulu)
        ↓
Sistem validasi:
  - Apakah semua kolom wajib terisi?
  - Apakah format IP valid?
  - Apakah kontrak ada di database?
        ↓
Jika Error = 0 → Upload ulang tanpa centang "Simulation"
        ↓
Database produksi ter-update
        ↓
Site baru langsung muncul di seluruh modul operasional
```

#### Fitur Kritis

| Fitur | Kegunaan Bisnis |
|---|---|
| **Dryrun/Simulasi** | Uji coba validasi tanpa mengubah data produksi — mencegah kesalahan massal |
| **Contract Unlink** | Memutus hubungan site dari kontrak lama saat ada amandemen |
| **Audit Trail** | Setiap baris dicatat: Insert (baru), Update (perubahan), Delete (penghapusan), Error (gagal) |
| **Export Status** | Download laporan log terperinci hasil eksekusi |
| **Polling Status** | Auto-refresh setiap 20 detik untuk memantau progress background job |

#### Struktur Data yang Diingest

| Field | Keterangan |
|---|---|
| Site ID / Unik ID / Terminal ID | Identitas unik site dari berbagai sumber |
| Nama Lokasi | Nama instansi (sekolah, puskesmas, kantor desa) |
| Koordinat (Lat/Long) | Titik presisi di peta monitoring |
| Kontrak Induk + Contract | Hierarki kontrak kerja |
| Provider (ISP) | Mitra penyedia layanan internet |
| Teknologi | VSAT, Fiber Optic, Radio Link |
| Bandwidth (Kbps) | Kapasitas alokasi |
| IP Address | Alamat perangkat jaringan |
| Sensor ObjID | 18+ ID sensor PRTG/Zabbix |
| Tanggal Mulai/Akhir Layanan | Milestone operasional |

---

### 1.2 Import Site Master DKH — Hak Kontrak Legal

**Modul**: `/upload-site-master/import-site-master-dkh`

#### Apa itu?

Varian khusus dari subsistem pembaruan data master yang dirancang untuk memproses **dokumen DKH (Daftar Kebutuhan Hak / Data Kontrak Hak)** — dokumen legal resmi dari Pejabat Pembuat Komitmen (PPK).

#### Perbedaan dengan Import Site Master Reguler

| Aspek | Import Site Master Reguler | Import Site Master DKH |
|---|---|---|
| **Fokus Utama** | Inventarisasi teknis umum (perangkat, koordinat, IP sensor) | Hak kontrak legal, pemetaan kewajiban paket ISP |
| **Template Format** | `site_master` | `dkh` |
| **Struktur Tampilan** | Dua tab terpisah (Import + Download) | Satu tampilan terintegrasi (Form + Task List) |
| **Fitur Unlink** | Opsi pemutusan kontrak terintegrasi | Multi-select kontrak berlabel chips dengan pelacakan baris |

#### Mengapa Terpisah?

- Dokumen DKH punya format khusus yang diatur oleh regulasi
- Isinya bukan hanya data teknis, tapi juga **hak dan kewajiban kontrak** per ISP
- Saat ada pergantian kontrak atau amandemen, site harus "dilepas" dari kontrak lama dan "ditautkan" ke kontrak baru

#### Alur Bisnis

```
Dokumen DKH resmi dari PPK (PDF/Excel)
        ↓
Admin download data DKH aktif terkini (via "Download Latest Site Master")
        ↓
Admin perbarui hak kontrak di Excel
        ↓
Upload DKH + Pilih kontrak lama yang ingin di-unlink
        ↓
Simulasi dulu (centang Dryrun — default aktif)
        ↓
Periksa Task List: pastikan Contract Error & Site Error = 0
        ↓
Eksekusi real (hapus centang Dryrun) → Kontrak lama terputus, kontrak baru terhubung
        ↓
Seluruh modul (SLA, Billing, BA) otomatis menggunakan kontrak baru
```

#### Fitur Kritis

| Fitur | Kegunaan |
|---|---|
| **Download Latest Site Master** | Unduh data DKH aktif terkini sebagai dasar revisi |
| **Unlink Contract (Multi-select Chips)** | Pilih beberapa kontrak lama yang ingin diputus keterikatannya |
| **Dryrun (Default Aktif) | Validasi tanpa mengubah database produksi |
| **Export Status** | Download laporan log terperinci per baris |
| **Polling Auto-refresh** | Status update setiap 20 detik |

---

### 1.3 Site Relocation — Pemindahan Fisik Perangkat

**Modul**: `/upload-site-master/site-relocation`

#### Apa itu?

Sistem tata kelola pemindahan dan relokasi fisik infrastruktur perangkat akses internet dari satu lokasi geografis ke lokasi lain.

#### Kapan Digunakan?

Di lapangan, ada kondisi di mana perangkat internet harus **dipindahkan secara fisik** ke lokasi baru:
- Gedung sekolah direlokasi
- Kantor desa pindah tempat
- Merger institusi pendidikan
- Perubahan prioritas kebutuhan masyarakat setempat

#### Mengapa Modul Tersendiri?

Karena pemindahan fisik perangkat **tidak boleh mengubah ikatan kontrak**. Kontrak dengan ISP tetap berlaku, hanya lokasi fisik yang berpindah.

#### Aturan Bisnis Kritis

| Parameter | Status | Perilaku |
|---|---|---|
| **Nomor Kontrak & Provider** | Terkunci (read-only) | Menjaga keabsahan kontrak agar tidak tertukar dengan penyedia lain |
| **Koordinat GPS Baru** | Wajib diubah | Menentukan titik lokasi presisi di peta pemantauan nasional |
| **Tanggal On-Air Baru** | Wajib direset | SLA di lokasi baru dimulai dari nol — tidak adil jika dihitung sejak lokasi lama |
| **Sensor PRTG Baru** | Wajib ditautkan ulang | Memastikan pemantauan sensor live membaca perangkat di titik baru |

#### Alur Bisnis

```
Surat Permohonan / Persetujuan Relokasi Lokasi Terbit
        ↓
Tim Teknisi Memindahkan Perangkat Fisik ke Lokasi Baru
(Pemasangan Antena/VSAT, Router, Daya, & Access Point)
        ↓
Perangkat Baru On-Air & Terkoneksi ke Jaringan Monitoring
        ↓
Buka Modul Site Relocation → Cari Site ID Asal
        ↓
Buka Formulir Relokasi (/[id]/relocation)
(Nomor Kontrak & Provider Terkunci Otomatis Secara Aman)
        ↓
Isi Koordinat Baru, Wilayah Baru, Tanggal On-Air Baru,
& Pemetaan ObjID Sensor Baru
        ↓
Simpan Formulir Relokasi
        ↓
┌─────────────────────────────────────┴─────────────────────────────────────┐
▼                                                                           ▼
[Pembaruan Peta & Dashboard Monitoring]                     [Siklus SLA & Rekonsiliasi Baru]
- Titik Pin Lokasi Berpindah ke Gedung Baru                - SLA Dihitung Efektif Sejak Tanggal On-Air Baru
- Nama Sekolah/Puskesmas Baru Aktif                         - Kontrak Pembayaran Berjalan Mulus
```

#### Perbedaan dengan Update Site Master

| Parameter | Update Site Master | Site Relocation |
|---|---|---|
| **Tujuan Utama** | Penyesuaian administratif/teknis umum | Pemindahan **fisik perangkat** ke lokasi geografis baru |
| **Kontrak & Provider** | Dapat dimodifikasi | **Terkunci (read-only)** demi menjaga integritas kontrak |
| **Koordinat & Wilayah** | Koreksi minor titik GPS | **Perubahan total** data alamat, desa, kecamatan, koordinat |
| **Milestone On-Air** | Mengikuti tanggal operasional asal | **Direset ke tanggal aktivasi baru** |

---

### 1.4 Manager Provider — Data Master Mitra ISP

**Modul**: `/manager/provider-manager`

#### Apa itu?

Pusat standarisasi data master mitra penyedia layanan internet — **buku besar identitas** yang melegitimasi seluruh entitas penyedia yang bekerja sama dengan pemerintah.

#### Mengapa Penting?

Entitas Provider yang didefinisikan di modul ini menjadi **jangkar relasi** (foreign key) yang menghubungkan seluruh modul:

```
Provider
   ├── Site Master → Provider mana yang mengelola site
   ├── Kontrak Kerja → Provider mana yang terikat kontrak
   ├── Evaluation Submission → Tanggapan evaluasi dari provider mana
   ├── Billing → Tagihan ke provider mana
   ├── BA Verifikasi → Dokumen verifikasi untuk provider mana
   ├── Laporan Bulanan → Arsip dokumen per provider
   └── User Manager → Akun pengguna terisolasi per provider
```

#### Data yang Dikelola

| Field | Keterangan |
|---|---|
| **Name** | Nama resmi badan hukum (contoh: PT Telkom Indonesia (Persero) Tbk) |
| **Alias** | Nama singkatan operasional (contoh: Telkom) — digunakan di grafik, tabel, badge |

#### Contoh Provider dalam Sistem

Lintasarta, Telkom, Telkomsel, XL, Indosat Ooredoo Hutchison, Pasifik Satelit Nusantara, Tangara Mitrakom, Dini Nusa Kusuma, dan lainnya.

---

### 1.5 Manager Beam — Katalog Segmen Antariksa

**Modul**: `/manager/beam-manager`

#### Apa itu?

Pusat inventarisasi alokasi berkas pancaran satelit telekomunikasi — **katalog master segmen antariksa** untuk terminal VSAT di wilayah 3T.

#### Konteks Bisnis

Dalam penggelaran akses internet di wilayah 3T yang mengandalkan teknologi satelit (HTS, GEO, Non-GEO), satelit membagi area cakupan sinyalnya ke dalam berkas-berkas sorot terfokus (Spot Beams). Masing-masing beam memiliki:
- Alokasi pita frekuensi
- Kapasitas transponder tertentu
- Dikelola oleh mitra Provider LC (Landing Corporation)

#### Data yang Dikelola

| Field | Keterangan |
|---|---|
| **Provider Name** | Nama korporasi penyedia stasiun bumi (PSN, Telkomsat, Dini Nusa Kusuma, SES) |
| **Name** | Nama teknis berkas pancaran satelit (Beam Name) |
| **Alias** | Nama sebutan operasional wilayah cakupan |

#### Koneksi ke Modul Lain

Data beam dikonsumsi oleh:
- **Import Site Master** → Saat mengonfigurasi parameter konektivitas satelit (`beam_id`, `provider_lc`, `beam_alias`)
- **Update Site Master** → Saat mengedit atau menambah site
- **Site Relocation** → Saat site pindah ke beam baru

---

### 1.6 Manager Data Source — Gerbang Server Monitoring

**Modul**: `/manager/data-source-manager`

#### Apa itu?

Pusat konfigurasi koneksi dan integrasi server pemantauan telemetri jaringan — **kubah kredensial penghubung** antara backend NMS dengan server PRTG/Zabbix.

#### Mengapa Penting?

Server-server pemantauan ini adalah **sumber data mentah primer** yang mengumpulkan jutaan titik data status operasional secara berkala dari ribuan site akses internet di seluruh Indonesia.

```
Server PRTG/Zabbix ───(API)───▶ Backend NMS ───(Store)───▶ Frontend
       │                              │
       │  IP Address                  │  Telemetri sensor:
       │  Port                        │  - Modem Uptime/Ping/SQF/Traffic
       │  Username                    │  - Router Uptime/Ping/DHCP/Traffic
       │  Password                    │  - AP1/AP2 Uptime/Traffic
       │  (Kredensial API)            │  - HTTP Check
       │                              │
       ▼                              ▼
  Manager Data Source              Seluruh modul laporan
  (konfigurasi koneksi)            (konsumsi data telemetri)
```

#### Data yang Dikelola

| Field | Keterangan |
|---|---|
| **Name** | Nama label/identitas server (contoh: PRTG Server Cluster 1) |
| **IP Address** | Alamat IP atau hostname server |
| **Username** | Username API koneksi |
| **Password** | Kata sandi/token API (masked dengan toggle eye) |
| **Port** | Port TCP/IP (contoh: 443 HTTPS, 10051 Zabbix) |

#### Modul yang Bergantung pada Data Source

- **PRTG Raw** → Menarik data telemetri mentah langsung dari server
- **Evaluation Reports** → Menghitung skor SLA berdasarkan data sensor
- **Site Down** → Mendeteksi gangguan berkepanjangan
- **Profiling** → Menganalisis pola trafik
- **Evaluation Submission** → Rekonsiliasi data provider

---

## SIKLUS 2: ONBOARDING & INTEGRASI (3 modul)

### Transisi dari Data Master ke Operasional

Setelah data master tersedia, site belum bisa langsung dihitung SLA-nya. Ada **gerbang administratif hukum** yang harus dilalui: **Berita Acara Integrasi**.

```
┌─────────────────────────────────────────────────────────────────────┐
│                   ONBOARDING & INTEGRASI                             │
│                                                                     │
│  Data Master                                                         │
│  (Site sudah ada di database)                                        │
│         │                                                            │
│         ▼                                                            │
│  ┌─────────────────────────────────────────────────────────────┐    │
│  │              PROSES INTEGRASI FISIK DI LAPANGAN             │    │
│  │                                                             │    │
│  │  1. Teknisi pasang perangkat (VSAT, Router, AP)            │    │
│  │  2. Perangkat On-Air & terkoneksi ke jaringan              │    │
│  │  3. Sensor PRTG mulai membaca data telemetri                │    │
│  └───────────────────────────┬─────────────────────────────────┘    │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐    │
│  │              BA INTEGRASI (Dokumen Hukum)                   │    │
│  │                                                             │    │
│  │  "Saya NMT dan ISP [Nama] menyatakan bahwa site            │    │
│  │   berikut telah berhasil diintegrasikan ke sistem           │    │
│  │   monitoring dan siap beroperasi di bawah kontrak           │    │
│  │   nomor [XXX] terhitung tanggal [DD/MM/YYYY]"              │    │
│  │                                                             │    │
│  │  → Dokumen ini ditandatangani oleh kedua belah pihak       │    │
│  │  → Menjadi bukti legal dimulainya layanan                  │    │
│  │  → Menjadi batas awal perhitungan SLA                      │    │
│  └───────────────────────────┬─────────────────────────────────┘    │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐    │
│  │              KONFIGURASI TEMPLATE DOKUMEN                   │    │
│  │                                                             │    │
│  │  BA Template File → Upload kop surat & kaki surat resmi    │    │
│  │  BA Template Value → Atur: nama pejabat, NIP, jabatan,     │    │
│  │                      klausul hukum baku, ID kop/footer      │    │
│  │                                                             │    │
│  │  → Saat PDF di-generate, data otomatis terisi rapi         │    │
│  │  → Tidak perlu edit manual setiap dokumen                  │    │
│  └─────────────────────────────────────────────────────────────┘    │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

### 2.1 BA Integrasi — Dokumen Gerbang Masuk

**Modul**: `/ba-integrasi`

#### Apa itu?

Berita Acara Integrasi adalah dokumen legal dan formal yang membuktikan bahwa proses integrasi teknis perangkat/layanan internet pada site tertentu telah berhasil dihubungkan ke sistem pengawasan jaringan (NMT) dan siap beroperasi di bawah kontrak yang berlaku.

#### Mengapa Dokumen Ini Krusial?

- Tanpa BA Integrasi, site **belum resmi masuk siklus SLA**
- BA Integrasi menjadi **tanggal mulai** perhitungan performa dan tagihan
- Dokumen ini menjadi **bukti hukum** bagi kedua belah pihak (NMT dan ISP)
- Menjadi gerbang masuk site ke dalam siklus evaluasi, billing, dan pembayaran

#### Alur Pembuatan

```
Pekerjaan fisik di site selesai
        ↓
Provider ajukan permohonan integrasi
        ↓
Buka modul BA Integrasi → Klik "Add New"
        ↓
Isi formulir:
  - Tahun, Tanggal Integrasi
  - Root Contract + Contract
  - Provider Name, Provider PIC, PIC Role
  - Location Number (jumlah site)
  - BA Integration Number, Request Number
  - Perihal (rich text)
  - Technology (VSAT, Radio, Fiber)
  - Contract Number, Contract Adendum Number
        ↓
Pilih metode penentuan site:
  ┌──────────────────────────────────────────────┐
  │ Mode A: Berdasarkan Kontrak (Switch OFF)    │
  │ → Site otomatis terkait berdasarkan          │
  │   relasi Root Contract → Contract            │
  │ → Cocok untuk integrasi massal              │
  ├──────────────────────────────────────────────┤
  │ Mode B: Upload File Excel (Switch ON)        │
  │ → Upload Excel berisi daftar site spesifik   │
  │ → Validasi file → Preview → Submit           │
  │ → Cocok untuk integrasi bertahap            │
  └──────────────────────────────────────────────┘
        ↓
Submit → PDF di-generate di background (async)
        ↓
Status: Processing → Completed Successfully
        ↓
Audit daftar site via "Site List" (modal dialog)
        ↓
Download PDF → Ditandatangani → Site resmi aktif
        ↓
Site masuk siklus SLA & Monitoring
```

#### Fitur Utama

| Fitur | Keterangan |
|---|---|
| **Site List** | Modal dialog untuk melihat daftar site yang terikat dalam dokumen |
| **Delete** | Hapus dokumen (dengan konfirmasi "Are you sure?") |
| **Value Template** | Navigasi ke konfigurasi variabel dinamis |
| **Polling Auto-refresh** | Status update setiap 20 detik |
| **Error Info** | Klik chip error untuk melihat rincian kendala teknis |
| **Filter** | Year, Site (multi-select dengan debounce search) |

#### Status Dokumen

| Status | Warna | Keterangan |
|---|---|---|
| **Download File** | Ungu/Indigo | Selesai di-generate, siap diunduh |
| **Processing** | Kuning | Sedang dalam antrean pemrosesan |
| **No results** | Kuning | Tidak ditemukan data site yang valid |
| **Error** | Merah | Gagal di-generate (klik untuk lihat error info) |

---

### 2.2 BA Template File — Repositori Aset Visual

**Modul**: `/ba-template-file`

#### Apa itu?

Pusat pengelolaan repositori aset visual dokumen Berita Acara — tempat menyimpan, memperbarui, dan mengorganisasi file gambar resmi seperti **kop surat (Header)** dan **kaki surat (Footer)**.

#### Mengapa Penting?

Dalam tata kelola naskah dinas, standarisasi kop surat kementerian/lembaga dan tata letak footer merupakan **prasyarat formal**. Modul ini memungkinkan tim pengelola memperbarui aset visual tersebut secara dinamis tanpa perlu merombak kode program.

#### Data yang Dikelola

| Field | Keterangan |
|---|---|
| **Preview** | Thumbnail gambar dengan tombol magnify (preview besar) |
| **Filename** | Nama file asli dari gambar yang diunggah |
| **Mimetype** | Format MIME (image/png, image/jpeg) |
| **Filesize** | Ukuran file (Bytes, KB, MB) |
| **Action** | Tombol Delete (dengan konfirmasi) |

#### Fitur

- **Image Zoom/Preview Dialog**: Pratinjau gambar berukuran besar (hingga tinggi 600px)
- **Add Dialog**: Pilih Type (header/footer) → Upload file (maks 10MB) → Validasi format
- **Delete Confirmation**: Dialog "Are you sure?" dengan peringatan permanensi

---

### 2.3 BA Template (Value) — Variabel Dinamis Dokumen

**Modul**: `/ba-template/[type]` (rute dinamis)
- `/ba-template/ba_verification` — untuk BA Verifikasi
- `/ba-template/ba_integration` — untuk BA Integrasi

#### Apa itu?

Pusat konfigurasi variabel dan parameter dinamis dokumen Berita Acara — modul yang **menghubungkan data teks dan aset grafis ke dalam dokumen**.

#### Mengapa Terpisah dari File Template?

| Aspek | BA Template File | BA Template Value |
|---|---|---|
| **Fungsi** | Mengelola file grafis mentah | Mengatur data teks yang diisi ke template |
| **Update saat** | Logo kementerian berubah | Pejabat berganti (mutasi), klausul berubah |
| **Dampak** | Hanya perlu upload gambar baru | Hanya perlu edit nilai teks |

Pemisahan ini memungkinkan **update parsial** tanpa ganggu modul lain.

#### Data yang Dikelola

| Field | Keterangan |
|---|---|
| **Key** | Nama pengenal unik variabel (contoh: `header_image_id`, `pihak_pertama_nama`) |
| **Value** | Nilai aktif parameter (teks atau ID referensi gambar) |
| **Updated At** | Timestamp terakhir kali diperbarui |
| **Updated By** | Pengguna yang melakukan pembaruan |

#### Dua Tipe Parameter

**1. Parameter Teks:**
- Nama pejabat penandatangan
- NIP & Jabatan
- Klausul hukum baku (pembuka/penutup)
- Field Value berupa text box yang dapat diedit langsung

**2. Parameter Gambar:**
- `header_image_id` → ID gambar kop surat aktif
- `footer_image_id` → ID gambar kaki surat aktif
- Field Value menampilkan tabel Select Image Template
- Tombol "Set Value" untuk memilih gambar
- Tautan langsung "Kelola File Template" ke `/ba-template-file`

#### Alur Konfigurasi

```
┌─────────────────────────────────────┐
│    Unggah Gambar Kop/Kaki           │
│     (/ba-template-file)             │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│    Pilih Dokumen & Buka             │
│  /ba-template/[type] (Value)        │
└──────────────┬──────────────────────┘
               │
       ┌───────┴───────┐
       ▼               ▼
[Konfigurasi Teks]   [Binding Gambar]
- Nama Pejabat       - Pilih Kop Header
- NIP & Jabatan      - Pilih Kaki Footer
- Klausul Hukum      - Simpan File ID
       │               │
       └───────┬───────┘
               ▼
┌─────────────────────────────────────┐
│    Dokumen Siap Digenerate          │
│   (BA Verifikasi / Integrasi)       │
│   Data Otomatis Terisi & Rapi       │
└─────────────────────────────────────┘
```

---

## SIKLUS 3: MONITORING & OBSERVASI (2 modul)

### Transisi dari Onboarding ke Operasional Harian

Setelah site terintegrasi dan BA ditandatangani, site masuk ke **fase operasional** — dipantau 24/7 oleh sistem dievaluasi kinerjanya secara berkala.

```
┌─────────────────────────────────────────────────────────────────────┐
│                   MONITORING & OBSERVASI                             │
│                                                                     │
│  Site Sudah Aktif (BA Integrasi ditandatangani)                     │
│         │                                                            │
│         ▼                                                            │
│  ┌─────────────────────────────────────────────────────────────┐    │
│  │              PENGUMPULAN DATA TELEMETRI                     │    │
│  │                                                             │    │
│  │  Server PRTG/Zabbix ──(API)──▶ Backend NMS                 │    │
│  │                                                             │    │
│  │  Data yang dikumpulkan per site:                            │    │
│  │  ├── Modem: Uptime, Ping, SQF, Traffic In/Out              │    │
│  │  ├── Router: Uptime, Ping, DHCP, Traffic                   │    │
│  │  ├── Access Point: AP1 Uptime, AP2 Uptime, Traffic         │    │
│  │  └── HTTP Check                                             │    │
│  │                                                             │    │
│  │  Interval: Beberapa menit sekali (tergantung sensor)        │    │
│  │  Volume: Jutaan data point per hari dari ribuan site        │    │
│  └───────────────────────────┬─────────────────────────────────┘    │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐    │
│  │              KLASIFIKASI STATUS                             │    │
│  │                                                             │    │
│  │  Setiap site diklasifikasikan berdasarkan threshold:        │    │
│  │                                                             │    │
│  │  ┌─────────┐  Semua sensor normal                          │    │
│  │  │  UP     │  → Warna Hijau                                │    │
│  │  │ (Biru)  │  → Site berfungsi dengan baik                 │    │
│  │  └─────────┘                                                │    │
│  │  ┌─────────┐  Ada sensor yang melewati threshold            │    │
│  │  │ WARNING │  → Warna Kuning                               │    │
│  │  │(Kuning) │  → Perlu perhatian, belum parah               │    │
│  │  └─────────┘                                                │    │
│  │  ┌─────────┐  Sensor utama (modem) tidak merespons          │    │
│  │  │  DOWN   │  → Warna Merah                                │    │
│  │  │ (Merah) │  → Gangguan aktif, perlu penanganan           │    │
│  │  └─────────┘                                                │    │
│  └───────────────────────────┬─────────────────────────────────┘    │
│                              ▼                                      │
│  ┌─────────────────────────────────────────────────────────────┐    │
│  │              DUA MODUL MONITORING                           │    │
│  │                                                             │    │
│  │  ┌───────────────┐  Grafik tren performa provider           │    │
│  │  │ Dashboard     │  per bulan (garis)                       │    │
│  │  │ Ticket        │  Tab Status: buka/tutup tiket            │    │
│  │  │               │  Tab Clarification: klarifikasi tiket    │    │
│  │  │               │  1 chart per provider (layout 2 kolom)   │    │
│  │  └───────────────┘                                          │    │
│  │                                                             │    │
│  │  ┌───────────────┐  Dashboard peta interaktif               │    │
│  │  │ Executive     │  Titik-titik site di peta Indonesia      │    │
│  │  │ Satria        │  Warna sesuai status (hijau/merah/kuning)│    │
│  │  │               │  Filter aktif: provider, wilayah         │    │
│  │  │               │  Laporan tabel di bawah peta             │    │
│  │  └───────────────┘                                          │    │
│  │                                                             │    │
│  └─────────────────────────────────────────────────────────────┘    │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

---

### 3.1 Dashboard Ticket — Tren Performa Provider

**Modul**: `/ticket/dashboard-ticket`

#### Apa itu?

Halaman visualisasi performa penanganan tiket gangguan per Provider/ISP dalam rentang waktu tertentu. Berbeda dari modul Troubleshoot Ticket yang fokus pada tiket individual, Dashboard Ticket menunjukkan **gambaran makro performa provider** dalam bentuk grafik garis.

#### Dua Perspektif Monitoring

**Tab Status — Tren Tiket:**
- Garis merepresentasikan jumlah tiket yang dibuka dan ditutup per bulan per provider
- Garis naik = provider bermasalah (banyak gangguan baru)
- Garis turun = provider membaik (gangguan berkurang)

**Tab Clarification — Tren Klarifikasi:**
- Garis merepresentasikan jumlah tiket yang perlu klarifikasi vs sudah diklarifikasi
- Garis turun = provider responsif (cepat merespons)
- Garis naik = provider lambat memberikan klarifikasi

#### Format Visualisasi

- **Layout**: 1 chart per provider, grid 2 kolom
- **Sumbu X**: Waktu (format bulan: Jan, Feb, Mar)
- **Sumbu Y**: Jumlah tiket
- **Tooltip**: Hover menampilkan tanggal tepat dan nilai di titik tersebut
- **Default rentang**: 12 bulan terakhir

#### Filter

| Filter | Keterangan |
|---|---|
| Start Month | Bulan awal (default: 12 bulan lalu) |
| End Month | Bulan akhir (default: bulan ini) |
| Site Name | Filter ke site tertentu |
| Site Uniq ID | Filter berdasarkan ID unik |
| Provinsi | Filter berdasarkan provinsi |
| Technology | Filter berdasarkan teknologi |
| Project ID | Filter berdasarkan proyek (GS/E2E) |
| Order By | Urutkan provider berdasarkan metrik (berbeda per tab) |
| Order Type | ASC atau DESC |

#### Fitur Teknis

- **Reaktif**: Setiap perubahan filter langsung memicu pengambilan data baru (debounce 500ms)
- **Cache**: Hasil per kombinasi filter + tab disimpan — berpindah tab bolak-balik tidak perlu panggil API ulang
- **Reset otomatis**: Order By di-reset saat berpindah tab karena opsinya berbeda

#### Mengapa Penting untuk Manajemen?

- Manajemen bisa melihat **provider mana yang menunjukkan lonjakan tiket** tanpa membuka satu per satu
- Menjadi bahan **evaluasi kinerja kontrak** dan pengambilan keputusan eskalasi
- Data dikorelasikan dengan waktu → bisa dilihat **pola musiman** (misal: gangguan meningkat saat musim hujan)
- Membandingkan kualitas layanan antar-penyedia secara objektif dan adil

---

### 3.2 Executive Dashboard Satria — Visualisasi Peta

**Modul**: `/dashboard/executive-satria`

#### Apa itu?

Dashboard yang menggabungkan **peta interaktif Indonesia** dengan data performa site — memberikan visibilitas instan atas kondisi jaringan secara geografis.

#### Mengapa Peta?

Konteks geografis sangat penting dalam operasional jaringan:
- Site di wilayah 3T (terdepan, terluar, tertinggal) lebih rentan gangguan
- Cuaca regional mempengaruhi kualitas sinyal satelit (SQF)
- Jarak fisik dari ibu kota provinsi mempengaruhi waktu respons teknisi
- Pemetaan visual memudahkan identifikasi cluster masalah

#### Fitur Utama

| Fitur | Keterangan |
|---|---|
| **Titik di Peta** | Setiap site direpresentasikan sebagai titik dengan warna sesuai status |
| **Klik Titik** | Muncul popup info detail site (nama, status, provider, lokasi) |
| **Filter Aktif** | Provider, wilayah, teknologi — langsung memperbarui peta |
| **Map Filter** | Panel filter khusus untuk peta |
| **Map Info Content** | Konten informasi dalam popup peta |
| **Reports Table** | Tabel data tabular di bawah peta untuk analisis detail |
| **MapView** | Komponen peta utama (interaktif) |

#### Komponen

| Komponen | Fungsi |
|---|---|
| `MapView.vue` | Render peta interaktif Indonesia |
| `MapFilter.vue` | Filter data yang ditampilkan di peta |
| `MapActiveFilters.vue` | Tampilkan filter yang sedang aktif |
| `MapInfoContent.vue` | Konten popup saat titik diklik |
| `ReportsTable.vue` | Tabel data pendukung di bawah peta |

---

## KONEKSI ANTAR SIKLUS

Ketiga siklus ini memiliki **alur data satu arah** yang sangat jelas:

```
┌─────────────────────────────────────────────────────────────────────┐
│                                                                     │
│  SIKLUS 1: DATA MASTER                                              │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │ "Apa saja site yang ada? Siapa providernya?                │   │
│  │  Berapa bandwidth-nya? IP-nya berapa?                      │   │
│  │  Sensor PRTG-nya apa saja?"                                │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              │                                       │
│                              │ Data master tersimpan di database     │
│                              ▼                                       │
│  SIKLUS 2: ONBOARDING                                                │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │ "Site ini sudah siap fisiknya. Sudah ditandatangani         │   │
│  │  BA Integrasinya. Sudah resmi masuk kontrak.               │   │
│  │  Tanggal mulai layanan: [DD/MM/YYYY]"                      │   │
│  └───────────────────────────┬─────────────────────────────────┘   │
│                              │                                       │
│                              │ Site aktif, sensor mulai mengirim data│
│                              ▼                                       │
│  SIKLUS 3: MONITORING                                                │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │ "Site ini sekarang UP/DOWN/WARNING.                        │   │
│  │  SQF-nya bagus/rusak. Trafik-nya tinggi/rendah.           │   │
│  │  Provider [X] punya tren tiket meningkat.                  │   │
│  │  Ada 3 site di Papua yang down > 5 hari."                  │   │
│  └─────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘
```

### Prinsip Koneksi

| Siklus | Menjawab Pertanyaan | Output |
|---|---|---|
| **Siklus 1: Data Master** | *"Apa yang harus dipantau?"* | Database site, kontrak, provider, sensor |
| **Siklus 2: Onboarding** | *"Kapan mulai dipantau secara sah?"* | BA Integrasi (tanggal mulai SLA) |
| **Siklus 3: Monitoring** | *"Bagaimana kondisinya sekarang?"* | Status real-time, tren performa, visualisasi peta |

Tanpa siklus 1, tidak ada data yang bisa dipantau. Tanpa siklus 2, tidak ada tanggal mulai yang sah secara hukum. Tanpa siklus 3, tidak ada keputusan operasional yang bisa diambil.

---

## RINGKASAN MODUL

| # | Siklus | Modul | Route |
|---|---|---|---|
| 1 | Data Master | Import Site Master | `/upload-site-master/import-site-master` |
| 2 | Data Master | Import Site Master DKH | `/upload-site-master/import-site-master-dkh` |
| 3 | Data Master | Site Relocation | `/upload-site-master/site-relocation` |
| 4 | Data Master | Manager — Provider | `/manager/provider-manager` |
| 5 | Data Master | Manager — Beam | `/manager/beam-manager` |
| 6 | Data Master | Manager — Data Source | `/manager/data-source-manager` |
| 7 | Onboarding | BA Integrasi | `/ba-integrasi` |
| 8 | Onboarding | BA Template File | `/ba-template-file` |
| 9 | Onboarding | BA Template (Value) | `/ba-template/[type]` |
| 10 | Monitoring | Dashboard Ticket | `/ticket/dashboard-ticket` |
| 11 | Monitoring | Executive Dashboard Satria | `/dashboard/executive-satria` |
| **Total** | | **11 modul** | |
