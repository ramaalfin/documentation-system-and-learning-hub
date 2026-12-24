---
title: "Daftar Isi Ingest"
type: index
created: 2026-12-11
updated: 2026-12-11
tags: [index, ingest, sources, timeline, catalog]
---

# Daftar Isi Ingest

Katalog semua **hasil ingest** di `wiki/sources/`, diurutkan **kronologis
berdasarkan tanggal dibuat** (`created` di frontmatter), dari yang paling lama
ke yang paling baru. Untuk tanggal yang sama, urutan mengikuti abjad judul.

- **Total ingest:** 29 halaman
- **Rentang:** 2026-09-13 → 2026-12-11
- **Sumber kebenaran:** frontmatter `created` di setiap halaman sumber
- **Katalog per topik:** lihat [Wiki Index](index.md)

## Ringkasan per jenis

| Jenis | Jumlah | Keterangan |
|---|---:|---|
| Dokumentasi | 11 | Panduan Vue.js (template, direktif, komponen, props, slot, dll.) |
| Video | 10 | YouTube: tutorial, opini karir, system design, AI |
| Proyek | 7 | Bahan presentasi/portofolio proyek Nyata |
| CV | 1 | Data diri & pengalaman kerja |

---

## September 2026 — 12 ingest

Fondasi belajar Vue.js: dari template dan direktif sampai komponen, props,
event, dan `v-model`. Semua berasal dari dokumentasi resmi Vue.

| Tanggal | Judul | Ringkasan | Jenis |
|---|---|---|---|
| 2026-09-13 | [[vue-templates]] | Sintaks template berbasis HTML untuk binding DOM–data secara deklaratif | Dokumentasi |
| 2026-09-15 | [[vue-directives]] | Direktif bawaan (`v-if`, `v-for`, `v-on`, …) + custom directive & lifecycle-nya | Dokumentasi |
| 2026-09-15 | [[vue-error-and-warn-handler]] | Global handler untuk menangkap error/warning aplikasi Vue | Dokumentasi |
| 2026-09-17 | [[component-basics-listening-to-events]] | Event kustom, `$emit`, argumen event, dan komunikasi child → parent | Dokumentasi |
| 2026-09-17 | [[component-basics-passing-props]] | Props, event, slot, dan dynamic component dalam praktik | Dokumentasi |
| 2026-09-17 | [[component-events]] | Deklarasi, validasi, dan pengetikan event komponen (TypeScript) | Dokumentasi |
| 2026-09-17 | [[component-registration]] | Registrasi global vs lokal, name casing, dan pertimbangan tree-shaking | Dokumentasi |
| 2026-09-17 | [[component-v-model]] | `defineModel()`, two-way binding, argumen ganda, dan modifier | Dokumentasi |
| 2026-09-17 | [[cv-rama-alfin]] | CV Rama Alfin Baehaqi — Frontend Engineer, 2+ tahun pengalaman | CV |
| 2026-09-17 | [[fallthrough-attributes]] | Pewarisan atribut, `$attrs`, menonaktifkan inheritance, root ganda | Dokumentasi |
| 2026-09-17 | [[props-vuejs]] | Deklarasi props, validasi, one-way data flow, boolean casting | Dokumentasi |
| 2026-09-17 | [[single-file-components]] | SFC: `<template>`, `<script setup>`, `<style>`, kompilasi, separation of concerns | Dokumentasi |

## Oktober 2026 — 12 ingest

Bulan terpadat: bahan portofolio proyek (8 Oktober), lalu video karir/AI dan
system design, ditutup kelas Vue.js dasar dari Programmer Zaman Now.

| Tanggal | Judul | Ringkasan | Jenis |
|---|---|---|---|
| 2026-10-08 | [[bht-speaker-notes]] | PMT/BHT PMS AI: 16 modul, migrasi Nuxt 4, 281 commit | Proyek |
| 2026-10-08 | [[fe-hiring-platform]] | GetJob Hiring Platform: 3 dashboard, RBAC, Kanban ATS, gesture capture | Proyek |
| 2026-10-08 | [[fiberzone]] | Fiberzone (Varnion): alur checkout ISP end-to-end, OCR, 307 commit | Proyek |
| 2026-10-08 | [[heyhao-app]] | HeyHao Mobile App: React Native, 21 layar, 99 test case | Proyek |
| 2026-10-08 | [[heyhao-web]] | HeyHao Web Dashboard: React 19 + Socket.IO untuk komunitas berbayar | Proyek |
| 2026-10-08 | [[nms-presentasi-speaker-notes]] | NMS Akses Internet: 10 siklus, 30 modul, 325 commit | Proyek |
| 2026-10-08 | [[portfolio-cv-notes]] | Varnion Bali Company Profile: halaman `/product`, ±3.100 baris | Proyek |
| 2026-10-10 | [[front-end-development-is-dead]] | Front-end "mati" → peran berevolusi jadi AI orchestrator + agent-first UI | Video |
| 2026-10-12 | [[i-aced-technical-interviews-system-design-basics]] | Crash course system design: single server → scalable (LB, cache, DB, partitioning) | Video |
| 2026-10-14 | [[vue-js-explained-in-100-seconds]] | Fireship: inti Vue — komponen reaktif, template deklaratif, progressive framework | Video |
| 2026-10-28 | [[ai-is-replacing-frontend-jobs]] | theSeniorDev: 3 langkah bertahan (otomasi diri, full stack, domain) | Video |
| 2026-10-29 | [[tutorial-vuejs-dasar-pzn]] | Kelas Vue.js dasar PZN: motivasi framework, setup Vite, template → slots | Video |

## November 2026 — 2 ingest

Fokus pada arsitektur dan kesiapan karir senior.

| Tanggal | Judul | Ringkasan | Jenis |
|---|---|---|---|
| 2026-11-07 | [[every-software-architecture-pattern-explained]] | Empat pola arsitektur modern (micro-frontend, BFF, API gateway, event-driven) + trade-off | Video |
| 2026-11-11 | [[experienced-but-not-senior-enough]] | 5 alasan "senior on paper" (AI, fundamental, red tape, knowledge kantor, takut lead) + solusi | Video |

## Desember 2026 — 3 ingest

Kembali ke praktik teknis dan adopsi AI di dunia kerja.

| Tanggal | Judul | Ringkasan | Jenis |
|---|---|---|---|
| 2026-12-09 | [[designing-a-database-like-a-senior-engineer]] | Desain basis data produksi dari nol: PRD → ERD → 8 tabel → PK surrogate → FK → relasi 1:1/1:N/M:N | Video |
| 2026-12-10 | [[from-code-to-delivery-ai-developer-produktif]] | AI wajib di kantor; developer jadi mandor/navigator; spesifikasi detail + AI rules file; delegasi CRUD & scaffolding | Video |
| 2026-12-11 | [[belajar-system-design-likes-system]] | Likes System: hot row/row locking → Redis buffer + worker flush → eventual consistency & trade-off | Video |

---

## Catatan

- Halaman ini hanya mencakup **halaman sumber** (`wiki/sources/`), bukan konsep,
  entity, analisis, atau catatan proyek yang diturunkan darinya.
- Beberapa ingest menghasilkan 5–15 halaman turunan (konsep, entity, learning).
  Telusuri dari halaman sumber atau dari [Wiki Index](index.md).
- Jika ada ingest baru: tambahkan baris di bulan yang sesuai, perbarui jumlah
  total/rentang, lalu perbarui `updated` di frontmatter.
- Ingest video yang berupa **preview/potongan** tetap dicatat; batasannya
  dijelaskan di halaman sumber masing-masing.
