---
title: "Rama Alfin Baehaqi"
type: entity
created: 2026-09-17
updated: 2026-10-08
tags: [person, frontend-engineer, developer]
sources:
  - ../../archives/CV_Rama_Alfin.md
  - ../../archives/fe-hiring-platform.md
  - ../../archives/fiberzone.md
  - ../../archives/heyhao-web.md
  - ../../archives/heyhao-app.md
related:
  - "../sources/cv-rama-alfin.md"
  - "../career/frontend-developer.md"
  - "../learning/askvue-vue-roadmap.md"
  - "../projects/vue-portfolio.md"
---

## Rama Alfin Baehaqi

**Role:** Frontend Engineer
**Location:** Bogor, Indonesia
**Contact:** ramaalfin7@gmail.com · [LinkedIn](https://linkedin.com/in/rama-alfin-baehaqi) · 085246873358 (WA)

## Profil

Frontend Engineer dengan 2+ tahun pengalaman membangun production-grade web dan mobile applications. Specialisasi React.js, Next.js, dan TypeScript. Passionate tentang clean architecture, developer experience, dan frontend performance engineering.

## Keahlian Utama

### Frontend
- **Framework:** Nuxt 2/3/4, Vue 2/3 (Composition API), React.js, Next.js (App & Pages Router), React Native, Expo
- **Vue ecosystem:** Vuetify, Pinia, Tailwind CSS
- **Language:** TypeScript, JavaScript
- **Styling:** Tailwind CSS, NativeWind, CSS Modules
- **State Management:** Zustand, Redux Toolkit, TanStack Query
- **Real-time:** Socket.IO, WebSocket

### Performance
- Core Web Vitals optimization (LCP, CLS, FID)
- Lighthouse 95+ achievement
- SSR/SSG/CSR rendering strategies
- Code splitting, lazy loading

### Testing
- Vitest, React Testing Library
- Coverage improvement: 35% → 85%

## Pengalaman Kerja

### Frontend Engineer · PT Bangunindo Teknusa Jaya
**Indonesia** | Jun 2026 – Sekarang
- Frontend engineer untuk dua sistem enterprise berbasis **Vue/Nuxt**:
  [NMS Akses Internet](../projects/nms-akses-internet.md) (325 commit, 30 modul di 10 siklus) dan
  [PMT/BHT PMS AI](../projects/pmt-bht-pms-ai.md) (281 commit, 16 modul, migrasi Nuxt 3 → 4)
- Ongoing: [NDH 2026](../projects/NDH/ndh-2026-summary.md) untuk Telkomsel — UI slicing, belum integrasi besar

### Frontend Developer · PT Varnion Teknologi Semesta
**Jakarta** | Jun 2025 – Mei 2026
- Proyek utama: [Fiberzone](../projects/fiberzone.md) — kontributor terbanyak (307 commit, 54% repo)

### Frontend Engineer (Freelance/Project) · GetJob
**Remote** | Okt 2025 – Mei 2026
- [GetJob Hiring Platform](../projects/getjob-hiring-platform.md) — sole frontend, Next.js 14

### Frontend Developer · PT Mahardika Caraka Indonesia
**Jakarta** | Feb 2024 – Aug 2025

## Proyek Unggulan

Detail lengkap & bukti ada di halaman masing-masing; klaim diverifikasi dari kode repo.

### 1. NMS Akses Internet (Bangunindo)
Sistem pemantauan jaringan internet nasional, 10 siklus bisnis.
- Vue/Nuxt (Nuxt 2 legacy → Nuxt 4), 30 modul frontend: data master → onboarding → monitoring → gangguan → evaluasi → pembayaran → analitik
- 325 commit, approval PMU sebagai gerbang status resmi, RBAC 5 level
- [Sumber](../sources/nms-presentasi-speaker-notes.md)

### 2. PMT/BHT PMS AI (Bangunindo)
Sistem manajemen pembangunan site internet BAKTI (VSAT & Fiber Optic), 16 modul / 5 blok.
- Migrasi Nuxt 3 → Nuxt 4 + Vue 3 + TypeScript
- Alur: perencanaan → material → bukti & approval → dashboard → otorisasi (Site Package)
- 281 commit · status: ongoing
- [Sumber](../sources/bht-speaker-notes.md)

### 3. NDH 2026 (Bangunindo → Telkomsel)
Platform data governance untuk Telkomsel — **ongoing: UI slicing, belum integrasi besar**.
- [Summary](../projects/NDH/ndh-2026-summary.md)

### 4. GetJob — Frontend Hiring Platform
Platform rekrutmen multi-peran, 3 dashboard (Admin/Employer/Kandidat).
- Next.js 14 App Router + TypeScript, ±10.900 LOC / 95 file
- RBAC di Edge Middleware, Kanban ATS drag-and-drop dengan optimistic update + rollback
- Magic link auth + silent token refresh, dynamic form Zod runtime, gesture photo capture (TensorFlow.js + MediaPipe)
- Audit a11y WCAG 2.1 AA, ≥7 temuan diperbaiki
- [Sumber](../sources/fe-hiring-platform.md)

### 5. Fiberzone (Varnion)
Website ISP: katalog, coverage, checkout/berlangganan online, OCR KTP/NPWP.
- Next.js 15 + React 19, deploy Docker → Kubernetes
- 307 commit non-merge (54% repo), author primer 81/189 file inti
- Alur langganan end-to-end, promo engine (BOGO/Rp0), enkripsi token AES, reCAPTCHA v3
- Resilience (timeout 30s, retry backoff), maintenance mode zero-rebuild
- [Sumber](../sources/fiberzone.md)

### 6. HeyHao Web Dashboard
Dashboard platform komunitas berbayar: chat real-time, revenue, payout.
- React 19 + TypeScript strict + Vite 6, ±10.997 LOC, 7 modul fitur
- Socket.IO typed event contract + pendingRooms queue (fix race condition)
- Rotasi token otomatis, 2 boundary auth, 43 fungsi endpoint type-safe
- Catatan: **tanpa unit test**; klaim latency/Lighthouse lama belum terverifikasi
- [Sumber](../sources/heyhao-web.md)

### 7. HeyHao Mobile App
Aplikasi mobile lintas platform untuk komunitas/grup.
- React Native 0.78 + TypeScript, 9 modul fitur, **21 layar**, 9.169 LOC
- Axios interceptor 401 dengan refresh + request queueing, chat Socket.IO, payment WebView
- ±99 test case Jest (1.867 LOC test)
- Koreksi: klaim lama "50+ screens", React Query, latency <50ms **tidak akurat**
- [Sumber](../sources/heyhao-app.md)

## Pendidikan

**Bachelor of Information Technology**
Universitas Bina Sarana Informatika · GPA: 4.00 / 4.00 · 2020 – 2024

## Bahasa

- Indonesian — Native
- English — Professional Working Proficiency

## Belajar Vue.js

Saat ini sedang mempelajari Vue.js untuk memperluas skillset frontend. Wiki ini digunakan sebagai knowledge base untuk dokumentasi dan referensi belajar Vue.js.
