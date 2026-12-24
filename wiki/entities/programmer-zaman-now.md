---
title: "Programmer Zaman Now"
type: entity
created: 2026-10-29
updated: 2026-12-11
tags: [entity, youtube, indonesian, educator, programming, eko-kurniawan, ai]
related:
  - "../sources/tutorial-vuejs-dasar-pzn.md"
  - "../sources/from-code-to-delivery-ai-developer-produktif.md"
  - "../concepts/ai-assisted-development-workflow.md"
  - "../entities/fireship.md"
  - "../learning/askvue-vue-roadmap.md"
---

# Programmer Zaman Now (Eko Kurniawan)

Kanal YouTube + platform kursus programming **berbahasa Indonesia**, didirikan
dan dibawakan oleh **Eko Kurniawan** — technical architect di salah satu
e-commerce terbesar di Indonesia dengan pengalaman kerja 11+ tahun.

## Karakteristik konten

- **Bahasa Indonesia kasual**: menyapa penonton "teman-teman", bahasa sehari-hari,
  minim jargon mendadak — ramah untuk pemula.
- **Gaya narasi "pertanyaan dulu"**: setiap topik dibuka dengan pertanyaan
  motivasi ("Kenapa sih kita butuh framework?") lalu dijawab dengan skenario
  kerja/tim nyata, baru materi teknis.
- **Analogi ke pengalaman umum**: komponen ≈ function reusable; `{{ }}` terinspirasi Mustache.js.
- **Trade-off apa adanya**: membandingkan ekosistem Vue vs React dengan
  kelebihan + kekurangan, bukan sekadar pujian.
- **Kelas terstruktur**: ada prasyarat eksplisit, proyek dibuat di awal,
  materi berurutan, penutup berisi preview materi berikutnya.
- **Menyarankan rujuk dokumentasi resmi** sebagai referensi lengkap — video
  = jalur belajar, docs = kamus.

## Perbandingan dengan [fireship](fireship.md)

| Aspek | Programmer Zaman Now | Fireship |
|---|---|---|
| Bahasa | Indonesia | Inggris |
| Format | Kelas panjang, berurutan | Video singkat high-energy |
| Audiens | Pemula, pasar Indonesia | Developer global, semua level |
| Kedalaman | Tutorial step-by-step | Overview/peta jalan |
| Gaya | Ramah, "teman-teman", pertanyaan motivasi | Punchy, fast-cut, sarkastik |

## Konten di wiki

- [[tutorial-vuejs-dasar-pzn]] — "Tutorial Vue.js Dasar" (Vue 3 + Vite,
  Composition API, dari setup sampai slots)
- [[from-code-to-delivery-ai-developer-produktif]] — "From Code to Delivery"
  (10 menit, potongan gratis): adopsi AI wajib di kantor, peran developer
  bergeser dari tukang ke mandor, pentingnya spesifikasi detail + rules file.
  Konsep turunannya: [[ai-assisted-development-workflow]].

## Pandangan tentang AI (dari video "From Code to Delivery", 2026-02)

- AI coding assistant sudah **wajib** di tempat kerjanya; usage per user
  diukur dan tim dengan usage tinggi justru lebih produktif.
- Klaim internal: **±30% lebih cepat** dengan biaya $20–40/user/bulan —
  lebih murah daripada menambah 30% headcount.
- **Vibe coding** hanya berbahaya bila dikerjakan junior/orang tanpa dasar IT;
  untuk senior, AI memperbesar throughput.
- Developer harus jadi **navigator/mandor**, bukan eksekutor; hasil AI yang
  ngawur adalah sinyal instruksi kurang spesifik atau tidak ada rules file.
- Tool (Claude Code, Copilot, Codex, Gemini CLI, Cursor, Windsurf, Junie)
  hampir setara; yang membedakan adalah kualitas konteks yang diberikan.
- Use case pertama yang didemokan: **scaffolding proyek** untuk ekosistem tanpa
  generator (Go, Rust) — menggantikan template yang harus dimaintain.

## Gaya narasi yang diadopsi wiki ini

Per 2026-10-29, gaya penyampaian PZN menjadi acuan narasi halaman
**learning** di wiki ini (lihat `wiki/conventions.md` bagian "Gaya Narasi"):
pertanyaan-motivasi → jawaban dengan konteks tim/produksi → analogi →
mekanika teknis → trade-off → lanjutan praktik.
