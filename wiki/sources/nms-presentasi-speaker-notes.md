---
title: "NMS Akses Internet — Presentasi Kontribusi Probation"
type: source
created: 2026-10-08
updated: 2026-10-08
tags: [source, project-ingest, nms, monitoring, nuxt, vue, bangunindo]
related:
  - "../projects/nms-akses-internet.md"
  - "../entities/rama-alfin.md"
  - "../career/CV_FE_Rama_Alfin.md"
---

## NMS Akses Internet — Presentasi Kontribusi Probation

**File:** `archives/NMS-presentasi-speaker-notes.md`
**Asli:** `/Users/apple/Documents/work/bangunindo/docs/legal/presentation/NMS-presentasi-speaker-notes.md`
**Repo:** `/Users/apple/Documents/work/bangunindo/nms-akses-internet`
**Updated:** 2026-10-08

### Summary

Naskah presentasi kontribusi probation Rama Alfin sebagai Frontend Engineer di NMS Akses
Internet — sistem pemantauan jaringan internet nasional (ribuan site, Sabang–Merauke).
Menutup seluruh modul frontend pada 10 siklus bisnis / 5 tahap, dari data master sampai
pembayaran provider.

### Verified Metrics (git log, 2026-10-08)

- **325 commit** author `ramaalfin*` — 2026-05-23 → 2026-10-01
- Folder yang disentuh: `src/frontend` (Nuxt 2 legacy), `src/frontend_v4` (Nuxt 4), `src/web`
- Presentasi (per saat dibuat): 304 commit · 325 file · 6.000+ baris dokumentasi

### Stack — KOREKSI PENTING

Slide menyebut "React, Next.js, TypeScript" — **tidak akurat**. Faktanya dari `package.json`:

| App | Stack |
|---|---|
| `src/frontend` | Nuxt **2.17** + Vue **2.7** + Vuetify 2 |
| `src/frontend_v4` | Nuxt **4.3** + Vue **3.5** + TypeScript 5.9 + Tailwind + Pinia + Vuetify 4 |
| React | **tidak ditemukan** di seluruh repo |

→ CV harus menulis **Vue/Nuxt**, bukan React/Next.

### Kontribusi (30 modul frontend di 10 siklus)

- **Siklus 1–2 (9 modul):** Import Site Master (mode simulasi), Import Site Master DKH,
  Site Relocation, Manager Provider/Beam/DataSource, BA Integrasi, BA Template File, BA Template Value
- **Siklus 3–4 (2 modul):** Site (dashboard monitoring real-time: Up/Down/Warning, uptime/ping/SQF/traffic),
  Troubleshoot Ticket (5 fase: deteksi → investigasi → approval PMU → TTR → resolusi)
- **Siklus 5 (1 modul):** Preventive Maintenance (jadwal → form dinamis → approval → jejak audit)
- **Siklus 6–7 (5 modul):** Evaluation Reports (skor SLA: uptime 40/ping 20/SQF 20/traffic 10/DHCP 10),
  Evaluation Submission (rekonsiliasi dua arah), BA Verifikasi (Start → Final),
  Reports Billing (Dasar − Penalti + Bonus), Budget Utilization
- **Siklus 8–10 (12+ modul):** 6 laporan analitik (PRTG Raw, Recapitulation, Scoring Breakdown,
  Site Down, Profiling, Laporan Bulanan), 4 modul pengguna (User, Activation, Role, Group) + level
  BPK read-only, NMT File System (arsip)

### Angka yang Dipakai di CV

- 10 siklus · 5 tahap · 30 modul frontend
- 325 commit (terverifikasi git)
- 6.000+ baris dokumentasi (klaim dari presentasi, belum dihitung ulang)
- Resolved (sistem) vs Closed (PMU) — pemisahan keputusan teknis/administratif
