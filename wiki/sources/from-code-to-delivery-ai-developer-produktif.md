---
title: "From Code to Delivery: Bagaimana AI Membantu Developer Bekerja Lebih Produktif"
type: source
created: 2026-12-10
updated: 2026-12-11
tags: [source, ai, productivity, vibe-coding, ai-agent, claude-code, programmer-zaman-now, video-transcript]
sources:
  - https://www.youtube.com/watch?v=vh5VbvP0dPM
related:
  - "../entities/programmer-zaman-now.md"
  - "../concepts/ai-assisted-development-workflow.md"
  - "../concepts/developer-as-ai-orchestrator.md"
  - "../concepts/engineering-judgment-ai-era.md"
---

# From Code to Delivery: Bagaimana AI Membantu Developer Bekerja Lebih Produktif

**File:** `archives/from-code-to-delivery-ai-developer-produktif.md`
**Sumber:** YouTube — https://youtu.be/vh5VbvP0dPM
**Kanal:** [[programmer-zaman-now]] (Eko Kurniawan)
**Durasi:** ±10 menit (video **preview**; versi lengkap di Membership Programmer Zaman Now)
**Tipe:** Cerita pengalaman + cara pakai AI assistant untuk produktivitas developer
**Transkrip:** auto-generated Bahasa Indonesia, 269 segmen — halaman ini diturunkan langsung darinya

> Video ini **terpotong di menit ~10:00** dengan ajakan "tonton versi lengkapnya di Membership Programmer Zaman Now". Bagian yang tersedia membahas motivasi, paradigm shift, dan use case pertama (setup project). Use case lain (mis. CRUD, testing) ada di versi membership, tidak tercakup transkrip ini.

---

## 1. Ringkasan

Eko bercerita dari pengalaman kantornya: **semua orang sekarang wajib pakai AI assistant**, dan produktivitas per user dipantau lewat enterprise AI. Yang paling aktif memakai AI justru produktivitasnya naik. Ia sendiri kini **±50% coding dibantu AI, 50% manual**.

Inti pesannya bukan "AI menggantikan programmer", melainkan **pergeseran peran**: developer berhenti jadi **eksekutor** (tukang) dan menjadi **navigator/mandor** yang mengarahkan AI. Hasil AI amburadul bukan karena AI-nya bodoh, tapi karena **instruksi terlalu general** — solusinya instruksi spesifik + **file aturan (rules)**.

---

## 2. Poin Kunci

### 2.1 Adopsi AI di tempat kerja

- Semua karyawan **wajib** pakai AI assistant (enterprise); usage-nya dipantau dan di-ranking.
- Bukan berarti yang paling banyak pakai AI = tidak kerja — justru **produktivitasnya lebih tinggi**.
- Eko: **50% coding pakai AI**, 50% dikerjakan sendiri.
- Pola yang ia pakai: kerjakan **manual dulu** karena awalnya tidak percaya → setelah paham tujuannya, minta AI mengerjakan hal sama → hasil **hampir identik** dan **lebih cepat** (asalkan tujuannya jelas).
- Cocok untuk **senior**; junior sebaiknya tetap didampingi senior.

### 2.2 Angka & cost

- Perusahaan memberi AI ke semua orang di grup/sister company; biaya **$20–40 per orang**.
- Survei internal: hasil **~30% lebih cepat**.
- Framing Eko: lebih hemat memberi AI ke tiap orang (naik 30%) daripada **hire 30% programmer tambahan** (budget jauh lebih besar).

### 2.3 Vibe coding: dari tukang jadi mandor

- Banyak meme "vibe coding" dan anggapan hasilnya amburadul. Menurut Eko: **kalau dikerjakan junior / orang non-IT → amburadul**, tapi untuk yang sudah terbiasa coding → **sangat membantu**.
- **Paradigma lama (salah):** menuntut AI menulis kode persis seperti yang kita mau, tanpa mendeskripsikan tujuannya.
- **Paradigma baru:** kita jadi **mandor**, AI jadi **tukang**. Tugas kita mengarahkan.
- Analogi: memerintah "bikin rumah subsidi" itu terlalu umum → tukang membangun sesuai kebiasaannya, bukan sesuai keinginanmu. Harus spesifik: ukuran, bentuk depan, dst.
- **Jika hasil AI ngawur → biasanya karena instruksi kita kurang spesifik**, bukan AI-nya.
- Awal-awal memang terasa lebih lambat (kadang lebih cepat dikerjakan sendiri) — normal; setelah paham pola & detail instruksi, berikutnya jadi mudah.

### 2.4 Instruksi spesifik + file aturan (rules)

- Instruksi harus **sangat spesifik**: sebutkan layer (`controller`, `service`, `repository`), struktur database, aturan "boleh/tidak boleh".
- Buat **AI rules** lebih dulu — simpan di file (di transkrip tertulis "RIDmi", kemungkinan ASR dari **README**/rules file seperti `AGENTS.md`/`CLAUDE.md`).
- Saat minta fitur: *"bikin fitur A, ikuti rule yang ada di README/rules ini"* → AI tidak (banyak) berhalusinasi karena mengikuti aturan yang kita definisikan.
- **Kenapa tidak dikerjakan sendiri saja kalau instruksinya sespesifik itu?** Karena instruksi detail cukup dibuat **sekali**; setelah itu fitur A, B, C, D bisa didelegasikan. Kita bisa fokus ke bagian yang **sulit** dikerjakan AI.

### 2.5 Mindset: navigator, bukan eksekutor

- Programmer kini **bukan eksekutor** lagi, tapi **navigator**; AI = tukang/driver.
- Analogi: seperti **manajer** mengarahkan orang.
- Pergeseran: dari menulis baris kode → mengarahkan AI.

### 2.6 Tooling (semua setara)

- Demo memakai **Claude Code** (basis terminal).
- Alternatif: **GitHub Copilot**, **ChatGPT Codex**, **Google Gemini CLI**, dan AI di text editor: **Windsurf**, **Cursor**, **JetBrains Junie**.
- Eko menegaskan semuanya **sama** — model di belakang umumnya Claude / OpenAI / Gemini; beda hanya interface.
- Karena demo berbasis terminal, bebas pakai editor apa pun.

### 2.7 Use case 1: setup project dari nol

- Setup project yang tidak punya scaffolding (mis. **Golang, Rust, Node.js**) itu **ribet** — banyak ceremony (buat A, B, C, D).
- Spring Boot / Java sudah punya scaffolding bawaan → lebih mudah.
- Cara lama: bikin **template** lalu copy-paste untuk project baru — repot, harus maintain versi.
- Cara baru dengan AI: *"buatkan project baru, tambahkan library A, B, C, D"* → selesai tanpa maintain template/scaffolding generator sendiri.

---

## 3. Struktur Video (perkiraan bab dari transkrip)

| Waktu | Bagian | Inti |
|-------|--------|------|
| 0:00 | Pembuka | Wajib AI di kantor, usage dipantau, 50% coding pakai AI |
| 1:09 | Siapa cocok | Senior cocok; junior perlu didampingi |
| 1:50 | Vibe coding | Junior/non-IT → amburadul; senior → membantu |
| 2:25 | Cost & metrik | $20–40/orang, ~30% lebih cepat, vs hire 30% lebih banyak |
| 3:04 | Paradigma | Tukang vs mandor; hasil ngawur = instruksi kurang spesifik |
| 4:50 | Rules | Buat file aturan dulu, rujuk saat minta fitur |
| 5:41 | Delegasi | Instruksi detail sekali → fitur A–D & CRUD didelegasikan |
| 6:14 | Mindset | Navigator/manajer, bukan eksekutor |
| 7:12 | Tooling | Claude Code & alternatif — semuanya setara |
| 8:20 | Use case 1 | Setup project tanpa scaffolding (Go/Rust/Node) |
| 9:59 | Penutup | Ajakan tonton versi lengkap di Membership |

---

## 4. Relevansi untuk Wiki Ini

- [[ai-assisted-development-workflow]] — elaborasi praktis inti video: paradigm shift tukang→mandor, instruksi spesifik, file rules, scaffolding & CRUD, tooling.
- [[developer-as-ai-orchestrator]] — **sisi peran & billing** (spek → agent → review, outcome billing) dari video Dominik Gronkiewicz; video PZN memberi **sisi praktik harian di kantor** (metrik adopsi, 50/50 manual-AI, rules file). Sangat saling melengkapi.
- [[engineering-judgment-ai-era]] — sisi menjaga skill: video PZN menegaskan pola "kerjakan manual dulu, baru AI" sebagai cara mempertahankan judgment.
- [[tutorial-vuejs-dasar-pzn]] — sumber PZN lain di wiki (kelas Vue.js dasar); melengkapi gambaran kanal.

---

## 5. Catatan Kritis

### Klaim vs verifikasi

| Klaim | Sifat | Catatan |
|---|---|---|
| 50% coding memakai AI | Pengalaman pribadi | Bukan benchmark; bergantung jenis pekerjaan |
| Hampir 30% lebih cepat | Survei internal | Tanpa metodologi, sample, atau kontrol kualitas |
| $20–40/user/bulan | Harga lisensi | Bisa berbeda per vendor & enterprise deal |
| AI "tidak halusinasi" jika ada rules file | Klaim praktisi | Mengurangi, bukan menghilangkan; review tetap wajib |
| Semua tool setara | Penyederhanaan | Workflow, konteks, dan integrasi tool tetap berbeda |

- **Video preview terpotong.** Transkrip berakhir di menit ~10:00 dengan ajakan membership. Use case lain (CRUD, testing, delivery) yang dijanjikan judul "From Code to Delivery" **tidak tercakup** — hanya motivasi + use case setup project. Jangan mengklaim cakupan penuh.
- **Angka tanpa metodologi terbuka:** "~30% lebih cepat", "$20–40/orang", "50% coding pakai AI". Ini **survei internal** & pengalaman pribadi, bukan studi independen. Perlakukan sebagai indikasi, bukan patokan.
- **"Semua orang wajib pakai AI"** adalah kebijakan satu perusahaan; konteks Indonesia & enterprise. Tidak universal.
- ASR auto-generated banyak salah tangkap istilah: "cloud code" = **Claude Code**, "GitHubilot" = GitHub Copilot, "ET GPT Codex" = ChatGPT Codex, "Winsorp" = Windsurf, "Jetbrand Juni" = JetBrains Junie, "RIDmi" = kemungkinan **README**. Substansi sudah diselaraskan.
- Framing "senior cocok, junior perlu didampingi" **bukan** larangan junior memakai AI — melainkan peringatan bahwa tanpa pemahaman, hasil AI mudah amburadul (konsisten dengan [[engineering-judgment-ai-era]]).
- Video **tidak menyinggung risiko mendalam** (review kode, security, test palsu). Untuk itu rujuk [[developer-as-ai-orchestrator]] dan [[engineering-judgment-ai-era]].
