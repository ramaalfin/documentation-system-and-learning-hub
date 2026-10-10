---
title: "Varnion Bali Company Profile — Catatan Proyek"
type: source
created: 2026-10-08
updated: 2026-10-08
tags: [source, project-ingest, varnion, nextjs, company-profile, bali]
related:
  - "../projects/varnion-bali-company-profile.md"
  - "../entities/rama-alfin.md"
  - "../career/CV_FE_Rama_Alfin.md"
---

## Varnion Bali Company Profile — Catatan Proyek

**File:** `archives/PORTFOLIO_CV_NOTES.md`
**Asli:** `/Users/apple/Documents/work/varnion/company-profile-bali/PORTFOLIO_CV_NOTES.md`
**Repo:** `gitlab.com/varnion/company-profile-bali` (branch `dev-rama` → `development` → `master`)
**Updated:** 2026-10-08

### Summary

Website company profile statis 2 halaman (Home + Product) untuk unit Bali PT Varnion
Technology Semesta — ISP hospitality (hotel & resort). Tim 4 kontributor, periode
04 Agu – 11 Sep 2025. Rama fokus di halaman `/product`, footer/layout, font, dan animasi.

### Verified Metrics (dari git, via catatan ingest)

- **19 commit non-merge** (±35 termasuk merge), 5–28 Agu 2025 (24 hari)
- **+3.122 / −749 baris kode**, 136 entri file
- Ownership: `HeroProduct.js` (13 commit), `Products.js` (10), `Testimoni.js` (9),
  `Activities.js` (7), `layout.js` (6), `product/page.js` (5), `Location.js` (5)
- 40+ aset grafis, 18 file font OTF Causten + lisensi
- Kontributor lain: Gilang Aditia (halaman Home, 20), Farra Syakila (scaffold + CI, 14), DevOps (2)

### Stack

Next.js 15.4.5 (App Router, JavaScript/JSX) · React 19.1 · Tailwind CSS v4.1 + shadcn-style
(`cva`, `tailwind-merge`, `clsx`) · Framer Motion v12 · AOS v2.3 · Swiper v11 · Lucide/React Icons ·
font self-hosted Causten · Bun + GitLab CI → Docker standalone → Container Registry · GA4

### Kontribusi

- **Halaman `/product` end-to-end**: hero (varian desktop/mobile), carousel 3 produk
  (Keponet, Megalos, Vlepo), carousel aktivitas, slider testimoni 3 hotel (Alila Uluwatu,
  Alila Seminyak, Tandjung Sari, Double Six) dengan `StarRating` reusable, section lokasi
- **Animasi**: AOS (duration 900, offset 80, once) + Framer Motion variants (`whileInView`)
- **Layout & SEO**: `MainLayout` + `Footer` (108 baris) dari nol, metadata SEO lokal, GA4
- **Font**: self-hosting Causten 18 OTF, dipindah ke `public/` (hindari isu bundling) + lisensi
- **Responsive**: varian mobile/desktop, slider anti-jump, iterasi CTA

### Belum Diverifikasi (jangan diklaim)

- Nama role resmi · status live/domain publik · angka Lighthouse/LCP (tidak ada benchmark di repo)
