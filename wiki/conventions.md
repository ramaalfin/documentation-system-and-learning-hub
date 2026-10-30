---
title: Conventions
type: conventions
created: 2026-09-13
updated: 2026-09-13
tags: [conventions, preferences]
---

# Conventions

Your operating preferences and conventions for the wiki. Edit this file to tell the LLM how you want it to work.

## Source Processing

- **Ingest pace**: One source at a time (recommended) or batch
- **Discussion**: Discuss key takeaways before writing
- **Depth**: Brief summaries vs. detailed analysis

## Output Preferences

- **Citations**: Always cite sources when answering queries
- **Format**: Markdown pages, comparison tables, or other formats
- **Language**: Default language for wiki pages

## Concept Page Depth (wajib)

Setiap halaman di `wiki/concepts/` wajib **lengkap dan detail**, mengikuti
dokumentasi resmi Vue (`vuejs.org/guide` + `vuejs.org/api`) dan Nuxt
(`nuxt.com/docs`) — bukan ringkasan, bukan catatan singkat.

Syarat minimum halaman concepts:

1. **Sumber resmi** — fetch dokumentasi resmi sebelum menulis; URL dicatat di
   frontmatter `sources:` dan bagian "Sumber".
2. **Semua varian/fungsi API** dijelaskan: sintaks, opsi/parameter, tipe
   nilai, perilaku default, dan batasan (edge cases).
3. **Kode contoh nyata** — minimal setengah konten berupa contoh `<script setup>`
   (+ versi Options API bila relevan), bukan pseudocode.
4. **Perilaku runtime** dijelaskan: kapan jalan, apa yang berubah di DOM/state,
   efek samping, warning/error bawaan Vue.
5. **Pitfall / kesalahan umum** punya bagian sendiri, dengan solusi.
6. **Perbandingan** dengan API alternatif (mis. `watch` vs `computed`,
   `v-if` vs `v-show`) dalam tabel.
7. **Quick reference + best practices** di akhir.
8. **Tautan silang** `[[…]]` ke halaman terkait di wiki, plus **urutan baca**
   sesuai roadmap.sh/vue (lihat bagian di bawah).
9. Panjang wajar: **≥300 baris** — kalau kurang, materinya belum lengkap.

## Gaya Narasi (sejak 2026-10-29)

Halaman **learning** (dan jawaban query yang mengajari topik baru) ditulis
mengikuti gaya narasi Programmer Zaman Now
(`sources/tutorial-vuejs-dasar-pzn.md`, `entities/programmer-zaman-now.md`):

1. **Pertanyaan motivasi dulu** — buka tiap topik dengan pertanyaan yang
   mungkin ditanya pembaca ("Kenapa butuh framework?", "Kenapa istilahnya
   komponen?") lalu jawab.
2. **Konteks tim/produksi** — alasan teknis diturunkan ke skenario kerja nyata
   (standarisasi 5 orang di satu tim, maintainability jangka panjang).
3. **Analogi ke hal yang sudah dikenal** — komponen ≈ function reusable,
   `{{ }}` terinspirasi Mustache.js.
4. **Belajar sambil praktik** — perintah/proyek diberikan di awal, materi
   menyusul di atas proyek hidup.
5. **Trade-off eksplisit** — kelebihan + kekurangan disampaikan apa adanya.
6. **Bahasa Indonesia kasual** — "teman-teman" boleh, istilah baru dijelaskan
   sebelum dipakai, tanpa jargon mendadak.

Catatan: halaman **concepts** TETAP mengikuti standar kedalaman teknis di
atas (vuejs.org-style, ≥300 baris) — gaya narasi ini untuk penyampaian
(motivasi, framing, analogi), bukan untuk mengurangi kedalaman teknis.

## Urutan Baca (roadmap.sh/vue)

Topik diurutkan 1–82 mengikuti urutan visual `roadmap.sh/vue`. Nominasi urutan
ada di `wiki/learning/askvue-vue-roadmap.md` bagian "Urutan Baca (1–82)".

- Frontmatter halaman concepts memakai `roadmap-order:` dan `roadmap-topic:`
- Badan halaman dibuka/bertanda blok kutip: posisi ke-N dari 82, tautan ke
  `[[askvue-vue-roadmap]]`, topik sebelumnya & sesudahnya


## Naming

- **Entities**: Full name (e.g., "Andrej Karpathy") or handle (e.g., "@karpathy")
- **Concepts**: Descriptive names (e.g., "retrieval-augmented-generation")
- **Tags**: Your preferred tag taxonomy
- **Learning**: Skill/topic name (e.g., "askvue-vue-roadmap")
- **Career**: Goal/milestone name (e.g., "frontend-developer")
- **Projects**: Project name (e.g., "personal-portfolio")
- **Journal**: Date format (e.g., "2026-09-13")
- **Experiences**: Event/milestone name (e.g., "first-job")

## Workflow

- **Sync**: Use `scripts/sync.sh push` to save changes, `scripts/sync.sh pull` to get updates
- **Search**: Use `scripts/search.sh "keyword"` to find content
- **Health**: Use `scripts/health.sh` to check for orphans and broken links
- **New source**: Use `scripts/new-source.sh "name"` to create template
- **New journal**: Use `scripts/new-journal.sh [date]` to create daily entry
- **New learning**: Use `scripts/new-learning.sh "name"` to create learning path
- **New project**: Use `scripts/new-project.sh "name"` to create project
- **New experience**: Use `scripts/new-experience.sh "name"` to create experience
- **New career**: Use `scripts/new-career.sh "name"` to create career goal

## Second Brain

This wiki is enhanced as a "Second Brain" for:
- **Learning**: Track skill development and educational progress
- **Career**: Manage career goals, skills, and portfolio
- **Projects**: Track active and past projects
- **Journal**: Daily reflections and personal insights
- **Experiences**: Document life events and lessons learned

---

_Update this file as you develop your preferences._
