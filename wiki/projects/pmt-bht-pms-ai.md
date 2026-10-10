---
title: "PMT/BHT PMS AI"
type: project
created: 2026-10-08
updated: 2026-10-08
tags: [project, pmt, bht, bakti, nuxt4, migration, bangunindo]
status: active
priority: high
related:
  - "../sources/bht-speaker-notes.md"
  - "../entities/rama-alfin.md"
  - "../projects/nms-akses-internet.md"
---

# PMT/BHT PMS AI

## Overview

Sistem manajemen proyek pembangunan site internet **BAKTI** — pemasangan site VSAT &
Fiber Optic di seluruh Indonesia, mengelola siklus perencanaan → pemasangan →
pemeliharaan sampai On-Air. Dipakai BAKTI, PMO, PMU, Penyedia, dan O&M.
Peran: Frontend Engineer — **migrasi sistem ke Nuxt 4**.

## Timeline

- Start Date: 2026-08 (commit pertama 2026-08-13)
- End Date: berjalan
- Status: Active (16 modul selesai, menurut presentasi)
- Role: Frontend Engineer — Migrasi Sistem (Nuxt4)

## Tech Stack

Nuxt 4.5 + Vue 3.5 + TypeScript 5.7 + Tailwind CSS + Pinia 4 + Vuetify 3 (`frontend_nuxt4`) · sebelumnya Nuxt 3.12 + Vue 3.4 (`frontend_vue`) · frontend saja, backend tidak berubah

## Highlights

- **16 modul frontend dalam 5 blok** — satu alur kerja utuh, bukan fitur terpisah:
  - **A · Perencanaan**: Project Phase (batch site), Kontraktor (vendor + pengawas), Site Information (site + koordinat → PMO), Team
  - **B · Material**: Warehouse (stok gudang), Asset (kode unik · BMN), Site Asset (alokasi gudang → site)
  - **C · Bukti & Persetujuan** (jantung alur): Form Laporan Integrasi (data + foto + video), Manual Bulk Report, Approval PMU, NMS Integration
  - **D · Pemantauan**: Dashboard PMU (gambaran besar), Dashboard Penyedia (hanya site miliknya)
  - **E · Otorisasi** (gerbang tiap blok): Admin System User, My Profile, Admin User + Site Package
- **Approval = momen kunci**: pekerjaan "dikerjakan" → "resmi diakui"
- **Site Package**: hak akses per kelompok site — PMU melihat semua, penyedia hanya miliknya
- Fokus mutakhir: kualitas **Form Laporan Integrasi** (dokumen dasar approval) — input tervalidasi, file tidak hilang, upload jujur

## Metrics

| Metrik | Nilai |
|---|---|
| Commit (ramaalfin) | **281** (2026-08-13 → 2026-10-04) |
| Modul frontend | 16 di 5 blok |
| Presentasi | 5 slide + 2 lampiran · ±11 menit |

## Bukti

- Repo: `/Users/apple/Documents/work/bangunindo/bht-pms-ai`
- Deck: `docs/legal/presentation/BHT-PMS-AI-slide-deck.pdf` + speaker notes

## Related

- [[bht-speaker-notes]] — sumber ingest
- [[nms-akses-internet]] — integrasi NMS di Blok C
- [[rama-alfin]] — entitas
