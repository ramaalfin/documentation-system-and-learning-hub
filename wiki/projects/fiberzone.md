---
title: "Fiberzone (Varnion)"
type: project
created: 2026-10-08
updated: 2026-10-08
tags: [project, nextjs, isp, checkout, ocr, varnion, performance]
status: completed
priority: high
related:
  - "../sources/fiberzone.md"
  - "../entities/rama-alfin.md"
  - "../career/frontend-developer.md"
---

# Fiberzone (Varnion)

## Overview

Website resmi ISP milik Varnion: katalog paket internet, cek coverage area, checkout/berlangganan online, OCR KTP/NPWP, blog, promo. Dikerjakan bersama tim 10+ engineer dalam alur GitLab MR (trunk `development` → branch `rama-dev`).

## Timeline

- Start Date: 2025-07
- End Date: 2026-04
- Durasi: ±9 bulan
- Status: Completed (production)
- Role: Frontend Engineer — lead alur langganan & checkout

## Tech Stack

Next.js 15 (App/Pages hybrid, SSR) · React 19 · Tailwind CSS · Material Tailwind + shadcn/Radix · Zustand · Axios · GSAP + Framer Motion · Leaflet/react-Leaflet · Tesseract.js (OCR) · CryptoJS · reCAPTCHA v3 · Docker → Kubernetes (GitLab CI)

## Highlights

- **Kontributor utama** — 307 commit non-merge (54% repo), author primer 81/189 file inti
- **Alur langganan end-to-end** — coverage → paket → order → promo (BOGO, Rp0) → pembayaran → invoice → status order
- **OCR client-side KTP/NPWP** (Tesseract.js) — ekstraksi field otomatis, kompresi gambar ≤2 MB, auto-fill form
- **Keamanan** — enkripsi token AES (CryptoJS), route protection middleware, reCAPTCHA v3, flow OTP lupa password
- **Resilience** — timeout 30 s, retry exponential backoff, fail-safe service layer, error message Indonesia
- **Performa** — migrasi Next 14→15 & React 18→19, image AVIF/WebP, lazy loading, defer analytics
- **Maintenance mode zero-rebuild** via env var `MAINTENANCE_MODE` di middleware

## Metrics

| Metrik | Nilai |
|---|---|
| Commit non-merge | 307 (54% dari repo) |
| Perubahan kode | +48.144 / −29.890 baris |
| File inti jadi author primer | 81 dari 189 (43%) |
| Rasio commit | 202 fix · 51 feat |
| Tim | 10+ engineer, 20+ identitas git |

## Bukti

- Repo: `gitlab.com/varnion/nexus/fiberzone/fe-website` (branch `rama-dev`)
- Commit kunci: enkripsi token (`cc4bfe8`), reCAPTCHA (`5c33d35`), promo Rp0 (`6956313`), maintenance mode (`3db0543`), Next 15 upgrade (`faf5a98`), resilience (`0dff66c`)

## Unverified Claims

- "Lighthouse 95+" dari CV lama — tidak terdokumentasi di sumber ini; verifikasi atau hapus

## Related

- [[fiberzone]] — sumber ingest
- [[rama-alfin]] — entitas
- [[getjob-hiring-platform]], [[heyhao-web]], [[heyhao-app]] — proyek lain
