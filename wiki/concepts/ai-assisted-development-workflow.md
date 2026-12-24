---
title: "AI-Assisted Development Workflow (Vibe Coding ala Mandor)"
type: concept
created: 2026-12-10
updated: 2026-12-11
tags: [concept, ai, productivity, vibe-coding, ai-agent, claude-code, prompt-engineering, workflow, programmer-zaman-now]
sources:
  - https://www.youtube.com/watch?v=vh5VbvP0dPM
related:
  - "../sources/from-code-to-delivery-ai-developer-produktif.md"
  - "../concepts/developer-as-ai-orchestrator.md"
  - "../concepts/engineering-judgment-ai-era.md"
  - "../concepts/crud-data-management.md"
  - "../entities/programmer-zaman-now.md"
---

# AI-Assisted Development Workflow (Vibe Coding ala Mandor)

Cara memakai AI coding assistant agar benar-benar menaikkan produktivitas — bukan menghasilkan kode amburadul. Inti dari [[from-code-to-delivery-ai-developer-produktif]].

## 1. Paradigma: Tukang vs Mandor

Kesalahan paling umum: **menuntut AI menulis kode persis seperti yang kita bayangkan**, tanpa mendeskripsikan tujuannya.

| Peran | Yang dilakukan | Hasil |
|-------|----------------|-------|
| **Tukang (lama)** | Kita mengetik semua kode sendiri | Lambat, semua manual |
| **Mandor (baru)** | Kita mengarahkan AI yang mengeksekusi | Cepat, kita fokus ke hal sulit |

- Kita = **mandor/navigator**; AI = **tukang/driver**.
- Analogi: memerintah "bikin rumah subsidi" terlalu umum → tukang membangun sesuai kebiasaannya. Harus spesifik: ukuran, bentuk, material.
- **Jika hasil AI ngawur, penyebab utamanya biasanya instruksi kurang spesifik** — bukan AI-nya bodoh.

Awal-awal terasa lebih lambat (kadang lebih cepat dikerjakan sendiri) — ini normal. Setelah paham pola & detail instruksi, berikutnya cepat.

## 2. Instruksi Spesifik

Instruksi general seperti *"bikinin fitur A"* menghasilkan output yang tidak sesuai tujuan. Yang dibutuhkan:

- Sebutkan **layer/arsitektur** (mis. `controller`, `service`, `repository`).
- Sebutkan **struktur database** dan batasan ("boleh ada ini, tidak boleh ada itu").
- Nyatakan **tujuan akhir** yang ingin dicapai.

Contoh instruksi lemah vs kuat:

```
❌ "Tolong bikinin fitur A."

✅ "Buat fitur A dengan 3 layer: controller, service, repository.
   Struktur DB: kolom X tipe Y, Z wajib, W nullable.
   Ikuti aturan di README/rules."
```

## 3. File Aturan (AI Rules)

Buat **aturan proyek sekali** di file yang dibaca ulang AI setiap kali diminta fitur.

- Simpan konvensi: struktur kode, penamaan, layer, larangan, gaya.
- Beri nama file aturan — di transkrip disebut "RIDmi" (kemungkinan **README**; padanan modern: `AGENTS.md`, `CLAUDE.md`, `.cursorrules`).
- Saat minta fitur: *"ikuti rule yang ada di README/rules ini"* → AI tidak (banyak) berhalusinasi.

**Kenapa repot menulis instruksi sespesifik itu kalau bisa dikerjakan sendiri?** Karena instruksi detail cukup dibuat **sekali**. Setelah itu fitur A, B, C, D dan tugas repetitif bisa didelegasikan, dan kita fokus ke bagian yang sulit dikerjakan AI.

## 4. Pembagian Kerja yang Masuk Akal

Delegasikan ke AI:
- **Scaffolding / setup project** (terutama bahasa tanpa generator bawaan: Go, Rust, Node)
- **CRUD repetitif** (create/insert/update/delete) dengan alur yang sudah jelas
- Tugas berpola yang sudah punya aturan tertulis

Simpan untuk manusia:
- Bagian **sulit / butuh judgment** (arsitektur, edge case, keputusan produk)
- **Review** output AI
- Hal yang belum jelas polanya

## 5. Tooling: Semuanya Setara

| Kategori | Contoh |
|----------|--------|
| Agent terminal | Claude Code, Gemini CLI, ChatGPT Codex |
| IDE assistant | GitHub Copilot, Cursor, Windsurf, JetBrains Junie |

- Model di belakang umumnya sama (Claude / OpenAI / Gemini); **beda hanya interface**.
- Karena demo berbasis terminal, bebas memakai editor apa pun — pilih satu, kuasai workflow-nya.

## 6. Pola "Manual Dulu, Baru AI"

Kebiasaan yang menjaga judgment sekaligus memanfaatkan AI:

1. Kerjakan **manual** dulu untuk memahami tujuan & bentuk akhirnya.
2. Minta AI mengerjakan hal yang sama.
3. Bandingkan hasil → biasanya **hampir identik**, lebih cepat.
4. Iterasi instruksi sampai AI konsisten → simpan polanya ke rules.

Lawan dari pola ini: menyerahkan tugas tanpa paham tujuan → hasil ngawur, dan skill kita tidak tumbuh (lihat [[engineering-judgment-ai-era]]).

### Kurva belajar yang realistis

| Fase | Yang terasa | Yang terjadi |
|---|---|---|
| Awal (beberapa task) | Lebih lambat daripada coding sendiri | Belum tahu konteks yang perlu diberikan; rules belum ada |
| Tengah | Mulai seimbang | Rules file matang, contoh spesifikasi mulai dipakai ulang |
| Setelah terbiasa | Task sejenis jauh lebih cepat | Instruksi detail jadi aset, bukan biaya per task |

Jangan mengukur keberhasilan dari satu task pertama. Ukur setelah ada
perbandingan sebelum/sesudah untuk jenis task yang sama.

## 7. Template Rules File

Rules file = dokumen markdown di repo yang dibaca agent setiap task. Nama
tergantung tool: `AGENTS.md`, `CLAUDE.md`, `.cursorrules`, atau bagian
pengembangan di `README`.

```markdown
# Aturan Proyek

## Struktur
- Backend: controller → service → repository (query tidak boleh di controller)
- Frontend: halaman di app/pages, komponen reusable di components/
- Semua akses API lewat services/, bukan fetch langsung di komponen

## Konvensi
- TypeScript strict; tidak boleh `any` tanpa alasan tertulis
- Nama file kebab-case; nama komponen PascalCase
- Error response: { success: false, message: string }

## Database
- Primary key: surrogate id (UUID/bigint), bukan email/username
- Semua tabel punya created_at & updated_at
- Migration wajib punya rollback

## Larangan
- Jangan menambah dependency baru tanpa persetujuan
- Jangan mengubah migrasi yang sudah dijalankan
- Jangan menulis test yang selalu lolos (test palsu)

## Perintah
- Test: `npm test` / `go test ./...`
- Lint: `npm run lint`
```

Setiap koreksi review yang berulang sebaiknya dipindahkan menjadi aturan baru —
dengan begitu rules file ikut tumbuh bersama proyek.

## 8. Anatomi Spesifikasi yang Baik

Spesifikasi yang efektif menjawab lima hal:

1. **Tujuan** — hasil akhir yang diinginkan, bukan hanya nama fitur.
2. **Lokasi** — layer/file yang boleh disentuh.
3. **Bentuk data** — struktur tabel, payload, tipe.
4. **Batasan** — yang tidak boleh dilakukan/diubah.
5. **Definisi selesai** — test, perilaku, atau acceptance criteria.

```markdown
## Task: Endpoint daftar produk dengan filter kategori

### Tujuan
GET /products?category=kayu&page=1 mengembalikan produk published + metadata
pagination untuk halaman katalog.

### Lokasi
- handler/product.go (baru), service/product.go, repository/product.go
- Jangan menyentuh file migrasi

### Data
Product: id, slug, name, price, category, is_published, created_at
Response: { success, data: Product[], meta: { page, perPage, total } }

### Batasan
- Hanya produk is_published = true
- Filter category opsional; page default 1, perPage max 50
- Tidak boleh ada raw SQL di handler

### Selesai bila
- go test ./... hijau
- Ada test: filter kosong, kategori tidak ada, page di luar range
```

## 9. Relevansi untuk Wiki Ini

- [[developer-as-ai-orchestrator]] — **peran & billing** (spek → agent → review, outcome billing). Workflow ini adalah **praktik harian** dari peran tersebut.
- [[engineering-judgment-ai-era]] — menjaga skill: "manual dulu, baru AI" + coding tangan rutin.
- [[from-code-to-delivery-ai-developer-produktif]] — sumber video (PZN).
- [[programmer-zaman-now]] — kanal/entity sumber.

## 10. Pitfall

| Pitfall | Solusi |
|---------|--------|
| Instruksi general ("bikinin fitur A") | Spesifik: layer, DB, batasan, tujuan |
| Menuntut AI menulis kode persis sesuai bayangan | Deskripsikan tujuan & acceptance criteria |
| Tanpa rules → output tidak konsisten | Buat file aturan proyek, rujuk setiap prompt |
| Rules file basi | Perbarui setiap ada keputusan arsitektur baru |
| Menyerahkan tugas yang belum dipahami | Manual dulu, baru delegasikan |
| Mengira AI selalu lebih cepat | Awal-awal bisa lebih lambat; investasi di instruksi & rules |
| Ganti-ganti tool terus | Pilih satu workflow, kuasai, baru evaluasi |
| Review formalitas | Baca diff penuh + jalankan test sebelum merge |

## 11. Checklist Adopsi Mingguan

- [ ] Rules file ada dan berisi struktur, konvensi, larangan, perintah test?
- [ ] Minimal satu task minggu ini punya spesifikasi tertulis sebelum dikerjakan?
- [ ] Diff AI dibaca penuh sebelum merge?
- [ ] Ada test yang membuktikan perilaku (bukan test palsu)?
- [ ] Ada koreksi review yang sudah dipindahkan menjadi aturan baru?
- [ ] Saya masih menulis kode sendiri minimal beberapa jam per minggu?

## 12. Quick Reference

- Kita = **mandor/navigator**, AI = **tukang/driver**.
- Hasil ngawur = **instruksi kurang spesifik** (bukan AI bodoh).
- Tulis **rules file** sekali, rujuk tiap prompt.
- Delegasikan **scaffolding + CRUD repetitif**; simpan bagian sulit untuk manusia.
- Tooling sama saja (Claude Code/Copilot/Cursor/…); pilih satu.
- Pola aman: **manual dulu → AI → bandingkan → simpan pola**.
