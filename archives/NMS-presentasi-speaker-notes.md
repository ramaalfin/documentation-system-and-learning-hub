
# PROMPT MEMBUAT SLIDE DECK — NMS Akses Internet
## Presentasi Kontribusi Probation · Rama Alfin · Frontend Engineer

> **PERINTAH UNTUK AI / DESIGNER**
>
> Buat slide deck presentasi (PowerPoint / Google Slides) dari dokumen ini.
> Gunakan bahasa Indonesia, gaya formal-profesional untuk audiens reviewer/probisasi/manajemen.
> Durasi presentasi: ±22 menit. Total 8 slide inti.
> Setiap slide di bawah punya: **Judul**, **Isi slide** (bullet), **Pemandu visual**, dan **Catatan pembicara**.
> Jangan tambah slide di luar daftar. Jangan mengubah istilah teknis — sudah termasuk definisi relatable.
> Alur cerita: **Konteks → Kontribusi → Studi kasus (3 babak; babak B terbagi jadi 2 slide: gangguan & pencegahan) → Penutup**.
> Prinsip: setiap modul dijelaskan **di dalam studi kasusnya** — tidak ada slide daftar modul terpisah dari konteks.
> **Bukan slide presentasi (hanya lampiran):** materi "Resolved vs Closed", "Pencapaian", dan **sesi Q&A**.

---

## Aturan penyusunan deck

- **Bahasa deck:** Indonesia. Nama modul tetap dalam istilah aslinya (mis. `Import Site Master`, `Troubleshoot Ticket`).
- **Konsistensi istilah:** semua slide memakai **Kamus alur** di bawah. Nama siklus, nama modul, dan penjelasan singkatan harus sama di semua slide.
- **Penjelasan singkatan:** setiap singkatan yang muncul dijelaskan **pertama kali** dengan kalimat pendek yang relatable (contoh: SLA = "kesepakatan tingkat layanan — berapa lama site harus bisa diakses"). Setelah itu cukup dipakai seadanya.
- **Framing kontribusi:** narasi selalu menyebut "kontribusi saya sebagai frontend engineer" — bukan "sistem membuat", bukan "tim membuat".
- **Format tiap slide:** bullet maksimal 6 baris pendek. Speaker notes boleh lebih panjang (sesuai naskah bicara).
- **Visual:** gaya clean, kontras gelap-terang netral, ikon minimal (network, ticket, chart, document). Warna sekunder aksen untuk chip siklus.
- **Peta waktu:**

| # | Slide                                      | Durasi |
|---|-------|--------|
| 1 | Cover                                      | 0,5 mnt |
| 2 | Konteks & Kontribusi                       | 2 mnt |
| 3 | Alur 10 Siklus                             | 2 mnt |
| 4 | Studi Kasus A — Fondasi & Onboarding       | 5 mnt |
| 5 | Studi Kasus B1 — Gangguan (Troubleshoot)   | 5 mnt |
| 6 | Studi Kasus B2 — Pencegahan (Preventif)    | 1,5 mnt |
| 7 | Studi Kasus C — Evaluasi, Bayar & Dukungan | 4,5 mnt |
| 8 | Penutup                                    | 1,5 mnt |

> **Aturan potong waktu (jika presentasi kehabisan waktu):**
> 1. Ringkas Studi Kasus A menjadi 2 menit (cukup: Excel → BA → resmi SLA).
> 2. **Studi Kasus B1 (Gangguan) TIDAK boleh dipotong** — jantung cerita operasional.
> 3. Studi Kasus B2 (Pencegahan) boleh diringkas jadi 30 detik (jadwal → laksanakan → approve → laporan).
> 4. Studi Kasus C ringkas ke evaluasi + billing saja; analitik/pengguna/arsip cukup 1 kalimat.
> 5. Penutup tetap jalan.
>
> **Materi lampiran (bukan slide):** "Resolved vs Closed", "Ringkasan Pencapaian", dan **sesi Q&A** disimpan sebagai lampiran.

---

## Kamus alur (WAJIB konsisten di semua slide)

| Nama alur | Tujuan | Definisi istilah terkait (jelaskan saat pertama muncul) |
|-----------|--------|----------------------------------------------------------|
| **Siklus 1 — Data Master** | Fondasi data site | — |
| **Siklus 2 — Onboarding** | Gerbang hukum masuk SLA | **BA** = Berita Acara, dokumen resmi yang ditandatangani kedua pihak |
| **Siklus 3 — Monitoring** | Observasi real-time | **PRTG** = sistem pemantauan jaringan (sensor uptime/ping); **SQF** = kualitas sinyal satelit |
| **Siklus 4 — Gangguan** | Penanganan reaktif site down | **TTR** = Time To Repair, batas waktu penyelesaian perbaikan; **Resolved** = status teknis, sistem menandai perangkat sudah berfungsi |
| **Siklus 5 — Preventif** | Pemeliharaan proaktif | **PM** = Preventive Maintenance, pemeliharaan terjadwal agar site tidak sampai down |
| **Siklus 6 — Evaluasi** | Kalkulasi skor layanan | **SLA** = Service Level Agreement, kesepakatan tingkat layanan antara NMT dan provider — berapa lama site harus bisa diakses, seberapa cepat gangguan diperbaiki |
| **Siklus 7 — Pembayaran** | Bayar berdasarkan performa | **Penalti** = potongan tagihan karena gagal SLA; **Bonus** = tambahan karena performa di atas standar |
| **Siklus 8 — Analitik** | Laporan & tren | — |
| **Siklus 9 — Pengguna** | Akses berlapis | **Role** = daftar hak akses; **BPK** = pihak auditor eksternal, hanya bisa melihat (read-only) |
| **Siklus 10 — Arsip** | Dokumen terstruktur | — |

**Alur utama (satu kalimat kunci untuk semua slide):**

> **5 Tahap:** Persiapan → Operasional → Evaluasi → Pembayaran → Dukungan
> **Alur:** Data Master → Onboarding → Monitoring → Gangguan/Preventif → Evaluasi → Pembayaran
> *(Analitik, Pengguna, Arsip = dukungan yang berjalan sepanjang waktu)*

**Peran yang relevan (definisi singkat, jelaskan di Slide 2):**

| Peran | Definisi relatable |
|-------|--------------------|
| **PMU** | Project Management Unit — unit yang menyetujui dan mengawasi pekerjaan lapangan |
| **Provider / ISP** | Perusahaan penyedia internet yang memasang dan merawat site |
| **Administrator** | Pengelola data operasional sehari-hari di sistem |
| **BPK** | Auditor eksternal — akses baca saja, tidak mengubah data |
| **Rama Alfin** | Frontend engineer — kontributor **modul-modul frontend** NMS Akses Internet |

---

# SLIDE 1 — COVER

**Judul slide:** NMS Akses Internet — Kontribusi Probation
**Sub:** Rama Alfin · Frontend Engineer · 10 Siklus Bisnis

**Isi slide:**
- Logo / identitas proyek (jika tersedia)
- Nama: Rama Alfin
- Peran: Frontend Engineer
- Ringkas: 10 siklus · 5 tahap · satu alur end-to-end

**Pemandu visual:** Latar bersih, kontras tinggi, tanpa teks berlebih. Satu kalimat pembuka di bagian bawah.

**Catatan pembicara:**
> "Selamat siang. saya membahas kontribusi saya di proyek NMS Akses Internet, sistem pemantauan jaringan internet nasional."
> "Kontribusi saya sebagai frontend engineer: seluruh modul di 10 siklus, dari data master sampai pembayaran provider."

**Intonasi:** Lambat di nama dan angka "10 siklus". Jeda 1 detik setelah kalimat pembuka.

---

# SLIDE 2 — KONTEKS & KONTRIBUSI

**Judul slide:** Sistem Apa Ini — Dan Apa Kontribusi Saya

**Isi slide:**

Kotak "ISTILAH KUNCI" (definisi relatable):
- **NMS** — sistem pemantauan jaringan internet nasional (pantau ribuan site dari Sabang sampai Merauke)
- **SLA** — kesepakatan tingkat layanan: site harus bisa diakses, gangguan harus diperbaiki tepat waktu
- **Provider** — perusahaan penyedia internet yang memasang & merawat site
- **PMU** — unit yang menyetujui & mengawasi pekerjaan lapangan

Kotak "SIAPA YANG MEMAKAI" (baris pendek, tanpa tabel panjang):
- PMU — approve aktivitas & tiket
- Provider — input data lapangan
- Administrator — kelola data operasional
- BPK — auditor, akses baca saja

Kotak "TUJUAN SISTEM" (4 kata, dipisah jeda):
> **Pantau → Tangani → Evaluasi → Bayar**

Baris kontribusi:
> Kontribusi saya: **modul-modul frontend** — React, Next.js, TypeScript — yang menutup seluruh siklus ini.

**Pemandu visual:** Empat chip tujuan berurutan (Pantau/Tangani/Evaluasi/Bayar) dengan panah kecil. Kotak peran dalam 2×2 grid ringan.

**Catatan pembicara:**
> "NMS Akses Internet adalah sistem monitoring jaringan internet nasional."
> "Fokusnya ribuan titik layanan, dari Sabang sampai Merauke."
> "Tujuannya empat: pantau, tangani, evaluasi, bayar."
> "Siapa yang memakainya? pertama PMU yang menyetujui, provider bekerja di lapangan, administrator mengelola data, dan BPK sebagai auditor dengan akses baca saja."
> "Kontribusi saya di sini: sebagai frontend engineer yang mengerjakan dari modul import data sampai dashboard dan laporan pembayaran."

**Definisi istilah:** NMS, SLA, Provider, PMU, BPK — cukup di slide ini, sisanya konsisten.

**Jika kehabisan waktu:** potong daftar peran; cukup PMU + Provider + kalimat kontribusi.

**Jika reviewer bertanya:**
- "Kenapa presentasi dari sisi bisnis?" → "Karena yang perlu dipastikan adalah modul-modul ini menutup alur kerja nyata, dari monitoring sampai pembayaran."
- "Apa pembeda kontribusi Anda?" → "Saya mengikuti seluruh 10 siklus sebagai penyusun antarmuka, bukan hanya satu modul terisolasi."

---

# SLIDE 3 — ALUR 10 SIKLUS

**Judul slide:** 10 Siklus Bisnis — Satu Alur, Bukan Sepuluh Aplikasi

**Isi slide:**

Strip alur utama (di paling atas):
> **Tahap 1** Data Master → Onboarding → Monitoring → **Tahap 2** Gangguan/Preventif → **Tahap 3** Evaluasi → **Tahap 4** Pembayaran
> **Tahap 5** Analitik · Pengguna · Arsip = dukungan sepanjang waktu

Flowchart sederhana (blok besar):

```
TAHAP 1: PERSIAPAN      TAHAP 2: OPERASIONAL     TAHAP 3: EVALUASI → TAHAP 4: PEMBAYARAN
┌──────────────┐        ┌──────────────┐          ┌──────────────┐   ┌──────────────┐
│1 Data Master │───────▶│4 Gangguan    │─────────▶│6 Evaluasi SLA│──▶│7 Pembayaran  │
│2 Onboarding  │        │5 Preventif   │          └──────────────┘   └──────────────┘
│3 Monitoring  │        └──────────────┘
└──────────────┘
TAHAP 5: DUKUNGAN (8–10): Analitik · Pengguna · Arsip
```

Tabel "Tujuan tiap siklus" — **kolom TUJUAN, bukan kolom pertanyaan**:

| Siklus | Tujuan |
|--------|--------|
| 1 Data Master | Menyiapkan data site, kontrak, provider, sensor — satu sumber kebenaran |
| 2 Onboarding | Mengesahkan site masuk SLA melalui dokumen resmi |
| 3 Monitoring | Memantau kondisi jaringan 24/7 secara real-time |
| 4 Gangguan | Menangani site down secara terkoordinasi sampai beres |
| 5 Preventif | Mencegah gangguan lewat pemeliharaan terjadwal |
| 6 Evaluasi | Mengukur kinerja provider terhadap kesepakatan layanan (SLA) |
| 7 Pembayaran | Membayar berdasarkan performa — bukan asal jadi |
| 8 Analitik | Menyediakan laporan & tren untuk keputusan manajemen |
| 9 Pengguna | Mengatur siapa boleh mengakses apa |
| 10 Arsip | Menyimpan dokumen & bukti secara terstruktur |

**Pemandu visual:** Flowchart sebagai elemen utama (60% slide). Tabel tujuan di kanan/bawah dengan font kecil tapi terbaca.

**Catatan pembicara:**
> "Ada 10 siklus dengan 5 tahap."
>
> "**Tahap 1, Persiapan.** Data Master, Onboarding, Monitoring. sebagai Fondasi sebelum operasional."
> "**Tahap 2, Operasional.** Gangguan dan Preventif. Berjalan secara paralel, satu reaktif saat site down, satu sebagai langkah preventif agar site tidak down."
> "**Tahap 3, Evaluasi.** Mengukur kinerja provider terhadap kesepakatan SLA (Service Level Agreement)."
> "**Tahap 4, Pembayaran.** Bayar berdasarkan performa."
> "**Tahap 5, Dukungan.** Analitik, Pengguna, Arsip yg Berjalan sepanjang waktu, bukan tahap satu kali."
>
> "Contoh tujuannya:"
> "Data Master menyiapkan data site supaya jadi satu sumber kebenaran."
> "Onboarding mengesahkan site masuk SLA lewat dokumen resmi."
> "Monitoring memantau kondisi 24/7."
> "Evaluasi mengukur apakah provider memenuhi kesepakatan."
> "Pembayaran membayar sesuai performa."
>
> "Kedengarannya banyak, tapi ini satu alur. Satu site bisa melalui seluruh siklus ini berkali-kali sepanjang kontraknya."

**Intonasi:** Pola: tahap → isi → tujuan. Jeda sebelum "Tahap 5".

**Jika kehabisan waktu:** cukup flowchart + strip alur utama; tabel tujuan dibaca cepat atau dilewat.

**Jika reviewer bertanya:**
- "Kenapa 10 siklus?" → "Karena tiap tahap punya tujuan bisnis berbeda, dari menyiapkan data sampai membayar sesuai performa."
- "Apakah semua modul sudah selesai?" → "Ya, seluruh modul frontend sudah saya tutup di 10 siklus ini."

---

# SLIDE 4 — STUDI KASUS A: DATA MASTER & ONBOARDING (Siklus 1–2)

**Judul slide:** Dari Excel Sampai Resmi Masuk SLA
**Chip siklus:** Siklus 1 (Data Master) · Siklus 2 (Onboarding)
**Kontribusi saya:** 9 modul frontend di dua siklus fondasi ini.

**Isi slide — peta modul yang terlibat (chip, bukan tabel panjang):**

| Siklus | Modul yang saya bangun | Tujuan modul                                                             |
| ------ | ---------------------- | ------------------------------------------------------------------------ |
| 1      | Import Site Master     | Unggah data site massal dari Excel — mode simulasi dulu agar tidak salah |
| 1      | Import Site Master DKH | Mencatat hak kontrak legal dari dokumen PPK                              |
| 1      | Site Relocation        | Memperbarui data saat site pindah lokasi/kontrak                         |
| 1      | Manager — Provider     | Mengelola nama legal ISP + alias operasional                             |
| 1      | Manager — Beam         | Memetakan pancaran satelit yang melayani tiap site                       |
| 1      | Manager — Data Source  | Konfigurasi koneksi server pemantauan (PRTG/Zabbix)                      |
| 2      | BA Integrasi           | Membuat dokumen hukum bukti pemasangan — gerbang masuk SLA               |
| 2      | BA Template File       | Repositori kop surat & footer agar dokumen standar                       |
| 2      | BA Template (Value)    | Variabel dinamis: nama pejabat, NIP, klausul — PDF terisi otomatis       |

**Alur cerita (tampilkan sebagai timeline visual, bukan daftar):**

```
Site baru diketahui
   │
   ▼
[Unggah Excel] ── simulasi dulu ──▶ [Validasi lolos] ──▶ [Database produksi]
   │
   ▼
[Petakan: Provider · Kontrak · Beam · Server sensor]
   │
   ▼
[BA Integrasi dibuat dari template] ──▶ [PDF auto-generate] ──▶ [Review admin]
   │
   ▼
[BA ditandatangani → status FINAL] ──▶ SITE RESMI MASUK SLA
   │
   ▼
[Siklus 3 Monitoring — site mulai dipantau 24/7]
```

**Catatan pembicara:**
> **Babak pertama: fondasi data (ikuti timeline dari atas ke bawah).**
>
> "Bayangkan sebuah situs baru diketahui. Misalnya satu site di wilayah terpencil yang baru dipasang provider. Pertanyaan pertama: data site ini belum ada di sistem. Maka langkah pertama adalah unggah Excel."
>
> "Di modul Import Site Master, admin bisa unggah ribuan site sekaligus, lengkap dengan nama, koordinat, provider, dan nomor kontrak."
> "Tapi unggahnya tidak langsung masuk. Ada mode simulasi dulu. Data diuji, dicek mana yang salah format atau ganda. Baru setelah validasi lolos, datanya masuk ke database produksi. Ini mencegah data kotor masuk sejak awal."
>
> "Setelah site tercatat, langkah kedua: petakan. Site ini milik siapa, di bawah kontrak apa, dilayani pancaran satelit yang mana, dan sensor pemantaunya tersambung ke server yang mana."
> "Pemetaan ini dikerjakan lewat empat modul."
> "Import Site Master DKH mencatat hak kontrak legal dari dokumen PPK. Bukan data teknis, tapi dasar hukum kalau nanti ada sengketa."
> "Manager Provider membedakan nama legal ISP dengan alias yang dipakai di lapangan. Satu provider bisa punya dua nama, supaya tidak tertukar."
> "Manager Beam memetakan beam mana melayani site mana. Tanpa peta ini, saat site down, diagnosis jadi tebak-tebakan."
> "Manager Data Source menyimpan koneksi server pemantauan. Inilah jembatan antara site fisik di lapangan dan dashboard di layar."
>
> "Satu catatan tambahan: kalau site ini pindah lokasi atau pindah kontrak, ada modul Site Relocation. Datanya dipindahkan rapi, bukan dobel, bukan hilang."
>
> **Babak kedua: onboarding (lanjut timeline).**
>
> "Site sudah tercatat dan terpetakan. Tapi statusnya belum resmi dihitung SLA-nya."
> "Langkah ketiga di timeline: buat BA Integrasi."
> "BA Integrasi adalah dokumen hukum yang bukti site sudah terpasang. Kontribusi saya di sini ada dua modul pendukung."
> "BA Template File menyimpan kop surat dan footer yang standar. Semua dokumen rapi dan seragam."
> "BA Template Value mengatur isi dokumen: nama pejabat, NIP, klausul hukum, semua variabel."
> "Saat PDF di-generate, datanya terisi otomatis. Tidak ada lagi dokumen yang salah ketik."
>
> "Langkah keempat: admin review isi BA. Kalau lengkap, dokumen dikirim ke provider."
> "Langkah kelima: BA ditandatangani kedua pihak. Statusnya berubah jadi FINAL."
>
> "Dan inilah momen kuncinya. Setelah BA berstatus FINAL, site resmi masuk SLA."
> "Artinya mulai hari itu, ketersediaannya dihitung, dan provider bertanggung jawab atas performanya."
>
> "Langkah terakhir di timeline: site masuk ke Siklus 3 Monitoring. Dipantau 24 jam."
>
> "Satu alur utuh: dari site baru diketahui, unggah Excel, petakan, buat BA, ditandatangani, sampai resmi dipantau. Sembilan modul saya bangun di alur ini."

**Intonasi:** Ceritakan progresif. Pelankan: "gerbang masuk SLA" dan "satu sumber kebenaran".

**Jika kehabisan waktu (target 2 menit):**
> cukup: "Excel → validasi → database. Lalu BA dari template → ditandatangani → resmi masuk SLA → dipantau."

**Jika reviewer bertanya:**
- "Bagaimana kalau data Excel salah?" → "Mode simulasi menolak data yang tidak valid sebelum masuk produksi."
- "Kenapa BA penting?" → "Tanpa BA, site belum resmi masuk SLA. Tanggal mulai dihitung dari BA, bukan dari pemasangan fisik."
- "Bagaimana sensor terhubung?" → "Modul Data Source menyimpan IP, port, dan kredensial server pemantauan."

---

# SLIDE 5 — STUDI KASUS B: GANGGUAN (Siklus 3–4) ⚠ JANGAN DIPOTONG

**Judul slide:** Saat Site Down — Dari Alarm Sampai Tiket Ditutup
**Chip siklus:** Siklus 3 (Monitoring) · Siklus 4 (Gangguan)
**Kontribusi saya:** 2 modul operasional — dashboard Site dan Troubleshoot Ticket.

**Isi slide — modul dalam konteks kejadian:**

| Siklus | Modul | Peran dalam kejadian |
|--------|-------|----------------------|
| 3 | Site | Layar pantau real-time: status Up/Down/Warning, filter provider & wilayah |
| 4 | Troubleshoot Ticket | Pusat koordinasi gangguan — 5 fase penanganan |

**Flowchart 5 Fase (elemen utama slide ini):**

```
FASE 1 DETEKSI
  Sensor PRTG (otomatis) + Laporan PMU (manual)
        │
        ▼
  TIKET DIBUAT — status OPEN
        │
FASE 2 INVESTIGASI
  Provider turun ke lapangan → isi aktivitas + foto
        │
FASE 3 APPROVAL ⭐ Momen kritis
  PMU review → APPROVE (resmi diakui) / REJECT (diperbaiki lagi)
        │
FASE 4 TTR
  Cukup waktu? → YA: lanjut  ·  TIDAK: perpanjangan
        │
FASE 5 RESOLUSI
  Site online → RESOLVED (sistem) → CLOSED (PMU)
```

**Catatan pembicara:**
> "masuk ke tahap operasional. Kita mulai dari gangguan."
>
> "Bayangkan site didaerah pedalaman. Sensor pemantauan mendeteksi: modem tidak merespons ping. Kalau tidak dijawab, berarti jaringan terganggu."
>
> "Modul pembuka: Site, dashboard monitoring."
> "Satu layar, kondisi seluruh site: Up, Down, atau Warning."
> "Filter granular: per provider, per wilayah, per status."
> "Data sensor: uptime, persentase waktu layanan aktif; ping; SQF, kualitas sinyal satelit; dan traffic."
> "Dari sini PMU tahu jaringan ini sehat atau tidak, 24 jam."
>
> "Masalahnya bukan alarmnya. Masalahnya bagaimana memastikan penanganannya benar, terdokumentasi, dan disetujui."
>
> "Alarm masuk ke modul Troubleshoot Ticket, pusat koordinasi gangguan"
> "ada Lima fase penanganan."
>
> "**Fase 1, Deteksi.** Dua sumber: sensor otomatis, atau laporan manual PMU. Tiket dibuat, status OPEN."
>
> "**Fase 2, Investigasi.** Provider turun ke lapangan. Mengisi aktivitas: apa yang ditemukan, apa yang diperbaiki. Mengupload foto dokumentasi."
>
> "**Fase 3, Approval, ini momen paling penting.**"
> "PMU membuka laporan aktivitas. Memeriksa: datanya lengkap? Fotonya ada? Masuk akal?"
> "Kalau ya, approve. Kalau tidak, reject, provider harus perbaiki."
> "Sebelum approval, penanganan hanya 'dikerjakan'. Setelah approval, penanganan 'resmi diakui'. Statusnya beda, konsekuensinya beda."
>
> "**Fase 4, TTR.** TTR itu Time To Repair, batas waktu penyelesaian perbaikan sesuai kesepakatan SLA."
> "Kalau TTR cukup, lanjut. Kalau tidak, butuh persetujuan perpanjangan dari PMU."
>
> "**Fase 5, Resolusi.** Site kembali online. Sistem menandai RESOLVED, secara teknis berfungsi lagi. PMU review, menandai CLOSED, administratif selesai."
>
> "Satu alur: alarm masuk, tiket dibuat, provider perbaiki, PMU approve, site pulih. Saya bangun modul dashboard dan tiket yang mengalirkan alur ini."

**Intonasi:** Fase 3 diberi porsi terlama. Pelankan: "dari dikerjakan menjadi resmi diakui". Definisi ping, uptime, SQF, TTR dijelaskan natural di alur.

**Jika kehabisan waktu:** Fase 3 tetap dijelaskan. Fase 1, 2, 4, 5 boleh diringkas jadi 1 kalimat.

**Jika reviewer bertanya:**
- "Kalau PMU reject?" → "Provider perbaiki aktivitas sampai layak approve. Tiket tetap terbuka."
- "Berapa lama penanganan?" → "Tergantung TTR kontrak, dari jam sampai hari, tergantung lokasi dan jenis gangguan."
- "Kenapa dashboard terpisah dari tiket?" → "Dashboard untuk pemantauan kondisi 24 jam, tiket untuk koordinasi penanganan. Beda fungsi, beda pengguna."

---

# SLIDE 6 — STUDI KASUS B: PENCEGAHAN (Siklus 5)

**Judul slide:** Sebelum Site Down — Pemeliharaan Proaktif
**Chip siklus:** Siklus 5 (Preventif)
**Kontribusi saya:** 1 modul operasional — Preventive Maintenance.

**Isi slide — alur PM (elemen utama):**

```
JADWAL PM (per site & periode terjadwal)
        │
        ▼
TUGAS PM DIBUAT — status OPEN
        │
PROVIDER LAKSANAKAN DI LAPANGAN
  Form dinamis (sesuai jenis pemeriksaan) + foto dokumentasi
        │
        ▼
PMU REVIEW → APPROVE ✅ / REJECT ❌
        │
        ▼
LAPORAN PM TERSIMPAN — jejak audit, masuk bahan evaluasi
```

**Perbandingan (chip, jangan jadi tabel panjang):**

| Gangguan (Slide 5)     | Preventif (slide ini)             |
| ---------------------- | --------------------------------- |
| Reaktif — setelah down | Proaktif — sebelum down           |
| Troubleshoot Ticket    | Preventive Maintenance            |
| Fokus: perbaikan cepat | Fokus: jadwal rutin & dokumentasi |

**Catatan pembicara:**
> "Slide sebelumnya kita bahas penanganan saat site sudah down. Modul reaktif."
> "Sekarang sisi lainnya: pencegahan."
>
> "Modulnya satu: Preventive Maintenance. Tapi perannya besar."
> "Analoginya sederhana: check-up berkala ke dokter, bukan hanya datang saat sakit."
>
> "Alurnya begini."
> "Pertama, sistem menyimpan jadwal PM per site, berdasarkan periode yang disepakati."
> "Kedua, tugas PM dibuat, statusnya OPEN, seperti tiket gangguan."
>
> "Ketiga, provider melaksanakan di lapangan."
> "Yang menarik: form-nya dinamis. Isinya menyesuaikan jenis pemeriksaan, misalnya cek fisik perangkat, cek kabel, cek daya."
> "Provider mengisi form, mengupload foto dokumentasi. Sama seriusnya dengan tiket gangguan."
>
> "Keempat, PMU menreview. Ada approve, ada reject. Kalau dokumentasi kurang, dikembalikan."
> "Kelima, laporan PM tersimpan sebagai jejak audit. Laporan ini juga jadi bahan evaluasi kinerja provider."
>
> "Jadi kesimpulannya: dua modul operasional yang saya bangun, dua sisi koin."
> "Troubleshoot Ticket saat kejadian. Preventive Maintenance agar kejadian berkurang."

**Intonasi:** Pelankan "check-up berkala, bukan hanya datang saat sakit". Tegaskan kata "proaktif" vs "reaktif" di awal.

**Jika kehabisan waktu (target 1,5 menit):**
> cukup: "Jadwal PM terjadwal, provider laksanakan dengan form dinamis dan foto, PMU approve, laporan masuk evaluasi. Proaktif, sebelum site down."

**Jika reviewer bertanya:**
- "Bagaimana PM dievaluasi?" → "Laporan PM plus foto direview PMU. Ada approve/reject, sama seperti tiket gangguan."
- "Berapa sering PM dilakukan?" → "Mengikuti jadwal yang disepakati per site, bisa bulanan atau periode lain sesuai kontrak."
- "Apa hubungannya dengan SLA?" → "PM menurunkan risiko downtime, sehingga uptime dan skor SLA provider terjaga."

---

# SLIDE 7 — STUDI KASUS C: EVALUASI, BAYAR & DUKUNGAN (Siklus 6–10)

**Judul slide:** Setelah Satu Bulan Operasi — Skor, Tagihan, Laporan
**Chip siklus:** Siklus 6 (Evaluasi) · Siklus 7 (Pembayaran) · Siklus 8–10 (Dukungan)
**Kontribusi saya:** 18 modul — dari kalkulasi SLA sampai laporan manajemen.

**Isi slide — alur evaluasi → pembayaran (elemen utama):**

```
DATA SENSOR (sebulan penuh)
        │
        ▼
EVALUATION REPORTS — hitung skor SLA
  Komponen: Uptime 40% · Ping 20% · SQF 20% · Traffic 10% · DHCP 10%
        │
        ▼
EVALUATION SUBMISSION — rekonsiliasi dua arah
  Provider memberi tanggapan · update data teknis
        │
        ▼
BA VERIFIKASI — dokumen formal, status Start → Final
        │
        ▼
BILLING — Tagihan = Dasar − Penalti + Bonus
        │
        ▼
PEMBAYARAN · Budget Utilization (monitor anggaran)
```

**Modul dukungan (chip kecil di bawah alur — bukan slide terpisah):**
- **Analitik (6 laporan):** PRTG Raw (data mentah) · Recapitulation (ringkas manajemen) · Scoring Breakdown (analisis skor) · Site Down (pola gangguan) · Profiling (karakter site) · Laporan Bulanan
- **Pengguna (5 level):** Super Admin · Manager · Admin · Provider · BPK (auditor, baca saja)
- **Arsip:** NMT File System — foto, dokumen BA, template, export

**Catatan pembicara:**
> "Setelah site beroperasi, misal satu bulan, pertanyaannya berubah: apakah provider memenuhi kesepakatan?"
>
> "untuk menjawabnya, kita perlu membahasnya di Evaluasi: yang berisi dua modul."
> "pertama, Evaluation Reports menghitung skor SLA dari data sensor."
> "Komponennya: Uptime 40 persen, Ping 20, SQF 20, Traffic 10, DHCP 10."
> "Bobot ini menunjukkan prioritas. Ketersediaan layanan paling berat, karena itu inti SLA."
>
> "Lalu kedua, Evaluation Submission, fungsinya merekonsiliasi/menyeleraskan hasil evaluasi sistem dengan tanggapan provider secara dua arah"
> "lalu memperbarui data teknis yang diperlukan."
> "setelah itu Outputnya data valid, dan siap masuk pembayaran."
>
> "Lalu Pembayaran, ada tiga modul."
> "**BA Verifikasi**: dokumen formal hukum. Tanpa ini, tidak ada dasar pembayaran. Statusnya Start, lalu Final. Kalau sudah Final, tidak bisa diubah lagi."
> "**Reports Billing**: hitung tagihan, dasar minus penalti plus bonus."
> "Site dengan uptime rendah kena penalti. Site dengan performa di atas standar dapat bonus. Ini inti dari 'bayar sesuai performa'."
> "**Budget Utilization**: membandingkan anggaran dengan realisasi, plus perkiraan sisa anggaran."
>
> "Artinya setiap rupiah yang dibayar punya dasar dokumentasi, dari skor sensor sampai BA final."
>
> "Dan tiga siklus dukungan yang saya tutup di sela-sela itu. Ketiganya berjalan sepanjang waktu, bukan satu tahap."
>
> "**Tahap 5a, Analitik. Enam modul laporan yang saya bangun.**"
> "Pertama, Reports PRTG Raw. Menyajikan data mentah dari sensor. Berguna saat investigator perlu menelusuri angka apa pun per menit per site."
> "Kedua, Reports Recapitulation. Merangkum jadi ringkasan agregat. Ini yang dipakai manajemen melihat gambaran besar tanpa membuka rincian."
> "Ketiga, Reports Scoring Breakdown. Membedah komponen skor SLA. Jadi kelihatan apakah skor jelek karena uptime, ping, atau SQF."
> "Keempat, Reports Site Down. Memetakan pola gangguan. Kapan, di mana, dan berapa lama site down, dalam satu grafik."
> "Kelima, Reports Profiling. Memetakan karakter tiap site. Site padat lalu lintas beda penanganannya dengan site pinggiran."
> "Keenam, Laporan Bulanan. Merangkum semuanya jadi laporan resmi bulanan yang bisa langsung dikirim ke atas."
>
> "**Tahap 5b, Pengguna. Empat modul untuk mengatur siapa boleh mengakses apa.**"
> "Manager User untuk mengelola akun pengguna. Membuat, mengubah, menonaktifkan."
> "Manager User Activation menangani aktivasi akun baru. Akun tidak langsung aktif begitu dibuat, harus lewat proses aktivasi."
> "Manager Role mendefinisikan hak akses. Satu role punya daftar modul mana yang boleh dibuka. Ini yang membuat Provider tidak bisa sembarangan mengedit data evaluasi."
> "Manager Group mengelompokkan user. Bisa berdasarkan wilayah, bisa berdasarkan provider."
> "Dan di sini juga ada level BPK. Auditor hanya bisa melihat. Tidak bisa mengubah apa pun."
>
> "**Tahap 5c, Arsip. Satu modul: NMT File System.**"
> "Ini gudang dokumen digital. Foto dokumentasi lapangan, dokumen BA yang sudah ditandatangani, template surat, sampai file export dari modul laporan."
> "Semua tersimpan terstruktur, jadi saat audit atau sengketa, buktinya tinggal ditarik."

> "Modul yang saya bangun menutup alur dari import Excel sampai laporan bulanan dan manajemen akses."

**Intonasi:** Pelankan: "tanpa BA, tidak ada dasar pembayaran" dan "bayar sesuai performa". Dukungan cukup ringkas.

**Jika kehabisan waktu (target 3 menit):**
> Evaluasi (skor + submission) + Billing + BA Verifikasi tetap. Analitik/pengguna/arsip cukup 1 kalimat.

**Jika reviewer bertanya:**
- "Kalau provider menolak hasil evaluasi?" → "Evaluation Submission memberi ruang tanggapan dan klarifikasi teknis sebelum status Final."
- "Kenapa bobot Uptime 40%?" → "Karena inti SLA adalah ketersediaan layanan. Sisanya mendukung kualitas."
- "Bagaimana akses BPK?" → "Read-only. Auditor melihat data dan laporan, tidak mengubah apa pun."

---

# (BUKAN SLIDE) — MATERI LAMPIRAN: RESOLVED vs CLOSED & PENCAPAIAN

> **Catatan:** dua blok di bawah ini **TIDAK dijadikan slide presentasi**. Isinya tersedia untuk:
> - **Handout / lampiran** yang dibagikan ke reviewer
> - **Bahan Q&A** jika reviewer bertanya soal status tiket atau ringkasan kontribusi
> - **Cadangan waktu** jika ternyata ada slot kosong, boleh disinggung lisan tanpa slide

## Lampiran A — Resolved vs Closed (materi Q&A)

**Isi referensi — dua panel berdampingan:**

| RESOLVED — oleh Sistem | CLOSED — oleh PMU |
|------------------------|-------------------|
| Sensor mendeteksi perangkat sudah merespons ping lagi | PMU review seluruh aktivitas tiket |
| Sistem menandai: **secara teknis** sudah berfungsi | PMU yakin penanganan memadai |
| Otomatis, berbasis data sensor | Manual, berbasis keputusan pengawas |
| "Api sudah padam" | "Gedung layak pakai" |

Kalimat kunci:
> **Resolved = dimensi teknis. Closed = dimensi administratif. PMU tetap gatekeeper terakhir.**

**Naskah jawaban jika ditanya:**
> "Resolved, oleh Sistem. Sensor mendeteksi modem sudah merespons ping lagi. Sistem menandai, secara teknis perangkat sudah berfungsi."
> "Closed, oleh PMU. PMU review seluruh aktivitas dan yakin penanganannya memadai. PMU menandai, secara administratif tiket ini selesai."
> "Analoginya: api sudah padam tidak sama dengan gedung layak pakai. Api padam itu teknis. Gedung layak pakai itu administratif."
> "PMU tetap gatekeeper terakhir. Tidak ada tiket yang ditutup tanpa review PMU. Ini mencegah penutupan prematur dan menjaga audit trail yang jelas."

**Jika reviewer bertanya:** "Kenapa tidak satu status saja?" → "Karena keputusan teknis, yang diambil sistem, harus dipisah dari keputusan administratif, yang diambil PMU. Ini untuk akuntabilitas dan audit."

## Lampiran B — Ringkasan Pencapaian (materi Q&A / handout)

**Isi referensi — tiga kolom:**

| Modul & Cakupan | Pemahaman | Bukti |
|-----------------|-----------|-------|
| **Seluruh modul frontend** | 10 siklus NMS diikuti end-to-end | 304 commits |
| Data → Onboarding → Monitoring → Gangguan → Evaluasi → Pembayaran → Analitik → Pengguna → Arsip | Dari fondasi data sampai pembayaran provider | 325 file |
| React · Next.js · TypeScript | Bukan tahu modulnya saja, tahu **mengapa** modul itu ada | 6.000+ baris dokumentasi |

Mini flowchart (versi terkecil dari Slide 3):
> **Tahap 1** Data Master → Onboarding → Monitoring → **Tahap 2** Gangguan/Preventif → **Tahap 3** Evaluasi → **Tahap 4** Pembayaran
> **Tahap 5** Analitik · Pengguna · Arsip (dukungan)

**Naskah ringkas jika ditanya:**
> "Tiga hal. Pertama, jumlah dan cakupan: seluruh modul frontend di 10 siklus, dari data master sampai arsip."
> "Kedua, pemahaman bisnis: saya tidak hanya menutup modul, saya mengikuti alurnya. Tahu mengapa tiap modul ada dan ke mana data mengalir."
> "Ketiga, bukti di lapangan: 304 commits, 325 file, lebih dari 6.000 baris dokumentasi."
> "Angka yang bisa diingat: 10 siklus, 5 tahap, satu alur end-to-end."

**Jika reviewer bertanya:**
- "Apa kontribusi paling bernilai?" → "Pemahaman end-to-end. Saya tahu bagaimana tiap modul terhubung dalam satu alur kerja nyata."
- "Langkah berikutnya?" → "Menjaga kualitas dokumentasi dan mendukung pengembangan modul lanjutan."

---

# SLIDE 8 — PENUTUP

**Judul slide:** Satu Alur, Satu Kalimat Penutup

**Isi slide — di tengah, besar:**

> **NMS Akses Internet memastikan ketersediaan layanan internet nasional — dari fondasi data sampai pembayaran provider.**
>
> 10 siklus · 5 tahap · kontribusi frontend end-to-end
>
> Silakan kita dalami bagian mana pun.

**Pemandu visual:** Latar konsisten dengan Cover. Kalimat penutup sebagai fokus tunggal. Nama + peran di bawah.

**Catatan pembicara:**
> "NMS Akses Internet memastikan ketersediaan layanan internet nasional, dari fondasi data sampai pembayaran provider."
> "Saya menutup seluruh modul di 10 siklus."
> "Modul-modul itu bukan fitur terpisah. Ini satu alur kerja."
>
> "Saya siap mendalami bagian mana pun, per siklus, studi kasus, atau sisi teknis frontend."
> "Terima kasih. kita akan lanjut ke project PMT/BHT."

**Intonasi:** Kalimat penutup dibaca pelan. Jeda sebelum "Terima kasih." Ajakan diskusi dengan suara terbuka.

**Jika reviewer bertanya:**
- "Risiko terbesar yang dijaga?" → "Kualitas data di hulunya. Karena evaluasi, billing, dan dashboard hanya sebaik data yang masuk."
- "Bisa bahas teknis tim IT?" → "Bisa. Saya siap bahas per siklus atau studi kasus setelah sesi ini."

---

# LAMPIRAN — Peta Modul (untuk handout / lampiran presenter)

> **Catatan:** ini **bukan** slide presentasi. Ini lampiran ringkas untuk presenter/Q&A.
> Urutan mengikuti kamus alur, sama seperti alur cerita di Slide 4–7.

| Siklus | Modul | Satu kalimat |
|--------|-------|--------------|
| 1 | Import Site Master | Unggah data site massal, mode simulasi dulu |
| 1 | Import Site Master DKH | Hak kontrak legal dari dokumen PPK |
| 1 | Site Relocation | Pemindahan site antar kontrak/lokasi |
| 1 | Manager — Provider | Nama legal + alias ISP |
| 1 | Manager — Beam | Alokasi pancaran satelit per site |
| 1 | Manager — Data Source | Koneksi server pemantauan |
| 2 | BA Integrasi | Dokumen hukum masuk SLA |
| 2 | BA Template File | Kop surat & footer standar |
| 2 | BA Template (Value) | Variabel dinamis dokumen, PDF auto-generate |
| 3 | Site | Dashboard monitoring real-time |
| 4 | Troubleshoot Ticket | Pusat koordinasi gangguan, 5 fase |
| 5 | Preventive Maintenance | Pemeliharaan proaktif terjadwal |
| 6 | Evaluation Reports | Kalkulasi skor SLA dari sensor |
| 6 | Evaluation Submission | Rekonsiliasi dengan provider |
| 7 | BA Verifikasi | Dokumen formal verifikasi SLA (Start → Final) |
| 7 | Reports — Billing | Perhitungan tagihan (Dasar − Penalti + Bonus) |
| 7 | Reports — Budget Utilization | Monitoring anggaran |
| 8 | Reports — PRTG Raw | Data mentah sensor |
| 8 | Reports — Recapitulation | Ringkasan agregat manajemen |
| 8 | Reports — Scoring Breakdown | Analisis komponen skor |
| 8 | Reports — Site Down | Pola gangguan site |
| 8 | Reports — Profiling | Pemetaan karakter site |
| 8 | Laporan Bulanan | Ringkasan resmi bulanan |
| 9 | Manager — User | Kelola akun pengguna |
| 9 | Manager — User Activation | Aktivasi akun baru |
| 9 | Manager — Role | Definisi hak akses |
| 9 | Manager — Group | Pengelompokan user |
| 10 | NMT File System | Penyimpanan file terstruktur |

> Total: 28 modul inti di tabel + kelengkapan template, seluruhnya frontend.

---

# LAMPIRAN — Kalimat Kunci Pembicara

1. "Kontribusi saya sebagai frontend engineer: seluruh modul menutup 10 siklus, dari data master sampai pembayaran provider."
2. "10 siklus terbagi jadi 5 tahap: Persiapan, Operasional, Evaluasi, Pembayaran, Dukungan."
3. "Alur: Data Master → Onboarding → Monitoring → Gangguan/Preventif → Evaluasi → Pembayaran."
4. "Modul bukan fitur terpisah. Ini satu alur kerja."
5. "BA Integrasi adalah gerbang. Sebelum BA, site belum dihitung SLA-nya."
6. "Approval adalah momen paling penting. Dari dikerjakan menjadi resmi diakui."
7. "Resolved adalah teknis teratasi. Closed adalah administratif selesai. PMU tetap gatekeeper terakhir."
8. "Bayar sesuai performa, bukan asal jadi."
9. "Dashboard hanya sebaik data di hulunya."
10. "Angka yang bisa diingat: 10 siklus, 5 tahap, satu alur end-to-end."

---

# LAMPIRAN — Sesi Q&A (bukan bagian presentasi / slide deck)

> **Catatan:** sesi Q&A **TIDAK dijadikan slide** dan tidak dihitung dalam durasi presentasi (±22 menit).
> Materi ini hanya untuk pembicara: dibagikan saat reviewer bertanya setelah presentasi selesai.

**Aturan:**
- Jawab singkat. Kalau panjang → tawarkan bahas setelah sesi.
- Jangan menebak hal teknis yang belum diverifikasi.
- Kalau pertanyaan melebar, kembali ke tiga pesan inti:
  1. Seluruh modul menutup 10 siklus NMS.
  2. Approval adalah gerbang status resmi.
  3. Kualitas data hulunya menentukan kepercayaan dashboard.

**Tabel Q&A siap pakai (untuk speaker notes / handout):**

| Pertanyaan | Jawaban singkat |
|------------|-----------------|
| Berapa lama seluruh modul dikerjakan? | Bertahap per siklus, dengan fokus menutup alur utama dulu. |
| Siapa yang approve tiket gangguan? | PMU. Setelah approve, penanganan diakui resmi. |
| Bedanya Resolved dan Closed? | Resolved = teknis teratasi oleh sistem. Closed = administratif selesai oleh PMU. |
| Bagaimana data sensor masuk sistem? | Lewat modul Data Source, koneksi server pemantauan dikonfigurasi di sana. |
| Kenapa BA Integrasi penting? | Tanpa BA, site belum resmi masuk SLA. Tanggal mulai dihitung dari BA. |
| Apa itu SLA? | Kesepakatan tingkat layanan. Berapa lama site harus bisa diakses, seberapa cepat gangguan diperbaiki. |
| Apa itu TTR? | Time To Repair. Batas waktu penyelesaian perbaikan per jenis gangguan. |
| Bagaimana billing dihitung? | Tagihan Dasar minus Penalti plus Bonus, berdasarkan skor SLA. |
| Kenapa Resolved dan Closed terpisah? | Keputusan teknis harus dipisah dari keputusan administratif, untuk audit trail yang jelas. |
| Apa risiko terbesar yang dijaga? | Kualitas data di hulunya. Evaluasi, billing, dan dashboard bergantung padanya. |
| Apakah modul sudah berjalan di produksi? | Modul frontend sudah selesai. Implementasi backend mengikuti roadmap proyek. |

---

# LAMPIRAN — Checklist Sinkronisasi (untuk penyusun deck)

- [ ] **8 slide presentasi** (Cover, Konteks, Alur, Studi Kasus A, B1 Gangguan, B2 Pencegahan, Studi Kasus C, Penutup; total durasi ±22 menit)
- [ ] **Tidak ada slide Q&A** — sesi Q&A hanya sebagai Lampiran untuk pembicara
- [ ] **"Resolved vs Closed" dan "Pencapaian" TIDAK dijadikan slide** — hanya Lampiran A & B untuk handout/Q&A
- [ ] **Tidak ada** slide daftar modul terpisah dari studi kasus — modul dijelaskan **di dalam** Slide 4–7
- [ ] Kolom tabel siklus memakai **"Tujuan"**, bukan "Menjawab Pertanyaan"
- [ ] Flowchart Slide 3 memakai label **"Tahap 1–5"**: Persiapan, Operasional, Evaluasi, Pembayaran, Dukungan
- [ ] Catatan pembicara Slide 3 menyebut **"Tahap 1, ..."** sampai **"Tahap 5, ..."**
- [ ] Narasi menyebut **"kontribusi saya sebagai frontend engineer"** di Slide 1, 2, 4, 5, 6, 7, 8
- [ ] Setiap singkatan dijelaskan saat pertama muncul: NMS, SLA, TTR, SQF, PM, BA, ISP, BPK, PMU, ping, uptime
- [ ] Gaya kalimat di catatan pembicara memakai **kalimat pendek tanpa tanda hubung (—)**, natural untuk dibacakan
- [ ] Slide 5 (Gangguan) **TIDAK boleh dipotong** dalam kondisi waktu apa pun; Slide 6 (Pencegahan) boleh diringkas
- [ ] Studi kasus A = Siklus 1–2 · Studi kasus B1 = Siklus 3–4 (Gangguan) · B2 = Siklus 5 (Pencegahan) · Studi kasus C = Siklus 6–10
- [ ] Istilah & penjelasan konsisten dengan Kamus alur di bagian atas dokumen
- [ ] Lampiran A (Resolved vs Closed), Lampiran B (Pencapaian), Peta Modul, Sesi Q&A, dan Kalimat Kunci tidak dijadikan slide presentasi — hanya handout/speaker notes

---

*Dokumen ini adalah **prompt + konten** untuk membuat slide deck.*
*Sinkron dengan: presentasi-review-probation.md, presentasi-review-probation-20menit.md, siklus-bisnis-1-2-3.md, siklus-bisnis-4-5-6.md, siklus-bisnis-7-8-9-10.md.*
*Pembicara: Rama Alfin · Frontend Engineer · 10 siklus NMS Akses Internet.*
