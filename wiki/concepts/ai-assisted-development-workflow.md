---
title: "AI-Assisted Development Workflow (Vibe Coding ala Mandor)"
type: concept
created: 2026-12-10
updated: 2026-12-10
tags: [concept, ai, productivity, vibe-coding, ai-agent, claude-code, prompt-engineering, workflow, programmer-zaman-now]
sources:
  - https://www.youtube.com/watch?v=vh5VbvP0dPM
related:
  - "../sources/from-code-to-delivery-ai-developer-produktif.md"
  - "../concepts/developer-as-ai-orchestrator.md"
  - "../concepts/engineering-judgment-ai-era.md"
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

## 7. Relevansi untuk Wiki Ini

- [[developer-as-ai-orchestrator]] — **peran & billing** (spek → agent → review, outcome billing). Workflow ini adalah **praktik harian** dari peran tersebut.
- [[engineering-judgment-ai-era]] — menjaga skill: "manual dulu, baru AI" + coding tangan rutin.
- [[from-code-to-delivery-ai-developer-produktif]] — sumber video (PZN).
- [[programmer-zaman-now]] — kanal/entity sumber.

## 8. Pitfall

| Pitfall | Solusi |
|---------|--------|
| Instruksi general ("bikinin fitur A") | Spesifik: layer, DB, batasan, tujuan |
| Menuntut AI menulis kode persis sesuai bayangan | Deskripsikan tujuan & acceptance criteria |
| Tanpa rules → output tidak konsisten | Buat file aturan proyek, rujuk setiap prompt |
| Menyerahkan tugas yang belum dipahami | Manual dulu, baru delegasikan |
| Mengira AI selalu lebih cepat | Awal-awal bisa lebih lambat; investasi di instruksi & rules |
| Ganti-ganti tool terus | Pilih satu workflow, kuasai, baru evaluasi |

## 9. Quick Reference

- Kita = **mandor/navigator**, AI = **tukang/driver**.
- Hasil ngawur = **instruksi kurang spesifik** (bukan AI bodoh).
- Tulis **rules file** sekali, rujuk tiap prompt.
- Delegasikan **scaffolding + CRUD repetitif**; simpan bagian sulit untuk manusia.
- Tooling sama saja (Claude Code/Copilot/Cursor/…); pilih satu.
- Pola aman: **manual dulu → AI → bandingkan → simpan pola**.
