---
title: "NMS Akses Internet"
type: project
created: 2026-10-08
updated: 2026-10-08
tags: [project, nms, monitoring, sla, nuxt, vue, bangunindo, telkomsel]
status: active
priority: high
related:
  - "../sources/nms-presentasi-speaker-notes.md"
  - "../entities/rama-alfin.md"
  - "../projects/pmt-bht-pms-ai.md"
  - "../projects/NDH/ndh-2026-summary.md"
---

# NMS Akses Internet

## Overview

Sistem pemantauan jaringan internet nasional — ribuan site layanan internet (VSAT/Fiber)
dari Sabang sampai Merauke. Mengelola siklus penuh: data site → onboarding SLA → monitoring
24/7 → penanganan gangguan → evaluasi kinerja → pembayaran provider. Dikerjakan di
PT Bangunindo Teknusa Jaya.

## Timeline

- Start Date: 2026-05 (commit pertama 2026-05-23)
- End Date: berjalan
- Status: Active
- Role: Frontend Engineer — kontributor seluruh modul frontend

## Tech Stack

Nuxt 2.17 + Vue 2.7 + Vuetify (legacy) · Nuxt 4.3 + Vue 3.5 + TypeScript 5.9 + Tailwind + Pinia (`frontend_v4`, migrasi) · PRTG/Zabbix sebagai sumber sensor

## Highlights

- **30 modul frontend di 10 siklus bisnis / 5 tahap**: Persiapan → Operasional → Evaluasi → Pembayaran → Dukungan
- **Siklus 1–2 (fondasi, 9 modul)**: Import Site Master dengan **mode simulasi** sebelum masuk produksi, Import Site Master DKH (hak kontrak PPK), Site Relocation, Manager Provider/Beam/Data Source, BA Integrasi + template (PDF auto-generate)
- **Siklus 3–5 (operasional, 3 modul)**: dashboard monitoring real-time (Up/Down/Warning, uptime/ping/SQF/traffic), Troubleshoot Ticket **5 fase** (deteksi → investigasi → approval PMU → TTR → resolusi), Preventive Maintenance (form dinamis + jejak audit)
- **Siklus 6–7 (evaluasi & bayar, 5 modul)**: skor SLA (uptime 40% · ping 20% · SQF 20% · traffic 10% · DHCP 10%), rekonsiliasi dua arah dengan provider, BA Verifikasi (Start → Final), billing **Dasar − Penalti + Bonus**, budget utilization
- **Siklus 8–10 (dukungan, 12+ modul)**: 6 laporan analitik, manajemen pengguna 5 level (BPK read-only), NMT File System (arsip)
- **Approval sebagai gerbang**: "dikerjakan" → "resmi diakui"; Resolved (teknis/sistem) vs Closed (administratif/PMU)

## Metrics

| Metrik | Nilai |
|---|---|
| Commit (ramaalfin) | **325** (2026-05-23 → 2026-10-01) |
| Modul frontend | 30 di 10 siklus |
| Dokumentasi | 6.000+ baris (klaim presentasi) |
| Presentasi | 8 slide · ±22 menit · kontribusi probation |

## Bukti

- Repo: `/Users/apple/Documents/work/bangunindo/nms-akses-internet`
- Deck: `docs/legal/presentation/NMS-Akses-Internet-slide-deck.pdf` + speaker notes

## Catatan Akurasi

- Slide menyebut stack "React, Next.js" → **salah**; repo murni Vue/Nuxt
- Klaim "304 commit / 325 file" dari saat presentasi; git terkini 325 commit

## Related

- [[nms-presentasi-speaker-notes]] — sumber ingest
- [[siklus-bisnis-1-2-3]], [[siklus-bisnis-4-5-6]], [[siklus-bisnis-7-8-9-10]] — dokumentasi siklus
- [[pmt-bht-pms-ai]] — proyek berikutnya di Bangunindo
