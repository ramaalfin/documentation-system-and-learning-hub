---
title: "PMT/BHT PMS AI — Speaker Notes Presentasi"
type: source
created: 2026-10-08
updated: 2026-10-08
tags: [source, project-ingest, pmt, bht, nuxt4, migration, bangunindo]
related:
  - "../projects/pmt-bht-pms-ai.md"
  - "../entities/rama-alfin.md"
  - "../career/CV_FE_Rama_Alfin.md"
---

## PMT/BHT PMS AI — Speaker Notes Presentasi

**File:** `archives/BHT-speaker-notes.md`
**Asli:** `/Users/apple/Documents/work/bangunindo/docs/legal/presentation/BHT-speaker-notes.md`
**Repo:** `/Users/apple/Documents/work/bangunindo/bht-pms-ai`
**Updated:** 2026-10-08

### Summary

Naskah presentasi "Kontribusi Modul BHT PMS AI — Perspektif Bisnis". Sistem manajemen
proyek pembangunan site internet **BAKTI** (VSAT & Fiber Optic, seluruh Indonesia) —
siklus perencanaan → pemasangan → pemeliharaan. Peran Rama: **Frontend Engineer,
Migrasi Sistem (Nuxt4)**.

### Verified Metrics (git log, 2026-10-08)

- **281 commit** author `ramaalfin*` — 2026-08-13 → 2026-10-04
- Folder yang disentuh: `src/frontend_vue` (Nuxt 3), `src/frontend_nuxt4` (Nuxt 4), `src/web`

### Stack (dari package.json)

| App | Stack |
|---|---|
| `frontend_vue` (pmt-smart-ai-vue) | Nuxt 3.12 + Vue 3.4 + Pinia 2 + Vuetify 3 |
| `frontend_nuxt4` (pmt-smart-ai-nuxt4) | Nuxt **4.5** + Vue 3.5 + TypeScript 5.7 + Tailwind + Pinia 4 + Vuetify 3 |

Migrasi Nuxt 3 → Nuxt 4. **Frontend saja** — backend tidak berubah (dari sesi Q&A deck).

### Kontribusi: 16 modul frontend dalam 5 blok

| Blok | Modul |
|---|---|
| A · Perencanaan | Project Phase (batch site), Kontraktor (vendor + pengawas), Site Information (site + koordinat → PMO), Team |
| B · Material | Warehouse (stok gudang), Asset (kode unik · BMN), Site Asset (alokasi gudang → site) |
| C · Bukti & Persetujuan | Form Laporan Integrasi (data + foto + video), Manual Bulk Report, Approval (PMU approve/reject), NMS Integration |
| D · Pemantauan | Dashboard PMU, Dashboard Penyedia (hanya site miliknya) |
| E · Otorisasi | Admin System User, My Profile, Admin User + Site Package (hak akses per kelompok site) |

### Poin Kunci untuk CV

- "Pekerjaan berubah dari 'dikerjakan' menjadi 'resmi diakui'" (approval PMU)
- Otorisasi via **Site Package** — PMU lihat semua, penyedia hanya miliknya
- 16 modul · 5 blok · 1 alur; fokus mutakhir: kualitas Form Laporan Integrasi
- Istilah bisnis: SLA, TTR, On-Air, BMN, NMS, BAKTI, PMO/PMU/PPK/O&M
