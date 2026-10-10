---
title: "Varnion Bali Company Profile"
type: project
created: 2026-10-08
updated: 2026-10-08
tags: [project, varnion, nextjs, company-profile, bali, framer-motion]
status: completed
priority: medium
related:
  - "../sources/portfolio-cv-notes.md"
  - "../projects/fiberzone.md"
  - "../entities/rama-alfin.md"
---

# Varnion Bali Company Profile

## Overview

Website company profile statis 2 halaman (Home + Product) untuk unit Bali PT Varnion
Technology Semesta — ISP hospitality untuk hotel & resort di Bali. Tujuan bisnis: brand
presence, showcase produk (Keponet, Megalos, Vlepo), social proof hotel ternama, dan lead
generation via CTA WhatsApp/email.

## Timeline

- Start Date: 2025-08-05
- End Date: 2025-08-28 (kontribusi Rama); repo aktif s.d. 2025-09-11
- Status: Completed
- Role: Frontend Developer — ownership halaman `/product`
- Tim: 4 kontributor (Rama, Gilang Aditia, Farra Syakila Balqis, DevOps Varnion)

## Tech Stack

Next.js 15.4.5 (App Router, JSX) · React 19.1 · Tailwind CSS v4 + shadcn-style utils ·
Framer Motion v12 · AOS · Swiper v11 · font self-hosted Causten · Bun + GitLab CI → Docker standalone · GA4

## Highlights

- **Halaman `/product` end-to-end** (7 section): hero banner varian desktop/mobile →
  carousel 3 produk (Keponet, Megalos, Vlepo) → carousel aktivitas → slider testimoni
  3 hotel premium (Alila Uluwatu & Seminyak, Tandjung Sari, Double Six) dengan komponen
  `StarRating` reusable → section lokasi
- **Animasi scroll-based**: AOS (duration 900ms, offset 80px, once) + Framer Motion
  variants dengan trigger `whileInView` untuk urutan hero (container → teks → CTA)
- **Layout reusable**: `MainLayout` (header + children + footer) dan `Footer` 108 baris
  dari nol; metadata SEO lokal + Google Analytics 4
- **Self-hosting font Causten**: 18 file OTF + lisensi, direlokasi ke `public/` agar
  di-serve statis (hindari isu bundling, tanpa request pihak ketiga)
- **Mobile-first**: varian background/typografi terpisah mobile vs desktop, slider
  anti-layout-shift, iterasi CTA hingga stabil
- **Alur Git**: `dev-rama` → `development` → `master`, review/merge di GitLab,
  deploy Bun + GitLab CI → Docker `output: 'standalone'` → Container Registry

## Metrics

| Metrik | Nilai |
|---|---|
| Perubahan kode (non-merge) | 19 (±35 termasuk merge), 5–28 Agu 2025 |
| Baris kode | +3.122 / −749, 136 entri file |
| Ownership file | HeroProduct 13 · Products 10 · Testimoni 9 · Activities 7 · layout 6 |
| Aset & font | 40+ grafis · 18 OTF Causten |
| Rute production | 2 (`/`, `/product`), statis/SSG tanpa backend |

## Belum Diverifikasi

- Nama role resmi, status live/domain, angka Lighthouse/LCP (tidak ada benchmark di repo)

## Related

- [[portfolio-cv-notes]] — sumber ingest
- [[fiberzone]] — proyek Varnion lain (periode berdekatan)
- [[rama-alfin]] — entitas
