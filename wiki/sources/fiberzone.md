---
title: "Fiberzone Website (Varnion)"
type: source
created: 2026-10-08
updated: 2026-10-08
tags: [source, project-ingest, nextjs, isp, checkout, ocr, varnion]
related:
  - "../projects/fiberzone.md"
  - "../entities/rama-alfin.md"
  - "../career/frontend-developer.md"
---

## Fiberzone Website (Varnion)

**File:** `archives/fiberzone.md`
**Sumber:** repo `gitlab.com/varnion/nexus/fiberzone/fe-website`, branch `rama-dev`, commit 2025-07-22 → 2026-04-02
**Updated:** 2026-10-08

### Summary

Website resmi ISP milik Varnion: katalog paket, cek coverage, checkout/berlangganan online, OCR KTP/NPWP, blog, promo. Next.js 15 + React 19, deploy Docker → Kubernetes (GitLab CI). Rama = Frontend Engineer, kontributor utama alur langganan & checkout, Jul 2025 – Apr 2026.

### Verified Metrics (dari git log)

- **307 commit non-merge (54% dari seluruh commit non-merge repo)** — kontributor terbanyak
- +48.144 / −29.890 baris kode
- Author primer 81 dari 189 file source inti (43%): `pages/`, `components/`, `utils/services`, `utils/store`, `utils/hooks`, `middleware.js`
- 202 commit `fix`, 51 commit `feat`
- Tim: 10+ engineer, 20+ identitas git aktif

### Kontribusi per Domain

- **Alur berlangganan end-to-end**: `/berlangganan` → coverage → paket → order → pembayaran → status → invoice; promo engine (BOGO, promo Rp0), CRUD alamat instalasi (ODP, homepass)
- **Coverage & peta**: `useCheckCoverage.js` (275 baris), dedup race condition via ref, Leaflet/react-leaflet
- **OCR client-side**: Tesseract.js untuk KTP/NPWP, ekstraksi field otomatis, kompresi JPEG ≤2 MB, auto-fill form
- **Keamanan**: enkripsi access/refresh token CryptoJS AES, route protection middleware, reCAPTCHA v3, flow forgot password → OTP → reset
- **Resilience**: timeout 30 s, retry exponential backoff (maks 2), fail-safe service functions, error message bahasa Indonesia
- **Performa**: upgrade Next 14→15 & React 18→19, image AVIF/WebP, lazy loading, defer analytics, SWC minify
- **Maintenance mode zero-rebuild** via env var `MAINTENANCE_MODE` di middleware (halaman 612 baris)

### Catatan Akurasi

- Angka kontribusi berasal dari analisis git log — kuat sebagai bukti
- Klaim "Lighthouse 95+" yang lama di CV **tidak ada** di dokumen ini → perlu diverifikasi atau dihapus

### Tech Stack

Next.js 15 (App/Pages hybrid, SSR) · React 19 · Tailwind CSS · Material Tailwind + shadcn/Radix · Zustand · Axios · GSAP + Framer Motion · Leaflet · Tesseract.js · CryptoJS · reCAPTCHA v3 · GitLab CI/CD (Docker/K8s)
