---
title: "CV — Rama Alfin Baehaqi (Frontend)"
type: career
created: 2026-10-08
updated: 2026-10-08
tags: [cv, career, frontend-engineer, resume]
status: active
priority: high
related:
  - "../entities/rama-alfin.md"
  - "../projects/getjob-hiring-platform.md"
  - "../projects/fiberzone.md"
  - "../projects/heyhao-web.md"
  - "../projects/heyhao-app.md"
  - "../../archives/CV_FE_Rama_Alfin.pdf"
---

# CV — Rama Alfin Baehaqi (Frontend)

Source of truth untuk `~/Documents/me/CV_FE_Rama_Alfin.pdf`. Setiap achievement harus
ditelusuri ke halaman proyek/sumber di bawah. Klaim tanpa bukti tidak boleh masuk.

---

## Rama Alfin Baehaqi

**Frontend Engineer**

Bogor, Indonesia · ramaalfin7@gmail.com · linkedin.com/in/rama-alfin-baehaqi · 085246873358 (WA)

### Ringkasan Profesional

Frontend Engineer dengan 2+ tahun pengalaman menghasilkan aplikasi web dan mobile kelas
production. Spesialis React.js, Next.js, dan TypeScript — dan kini frontend engineer sistem
enterprise **Vue/Nuxt** berskala nasional (migrasi Nuxt 3 → 4). Pengalaman pada sistem
multi-role (RBAC), form berbasis schema, fitur real-time Socket.IO, aplikasi React Native
lintas platform, serta sistem monitoring & manajemen proyek (SLA, approval, billing).
Sole frontend engineer pada platform rekrutmen 3 dashboard, kontributor terbanyak
di tim ISP 10+ engineer, dan penyusun seluruh modul frontend 10 siklus NMS Akses Internet.
Fokus pada resilience, performance engineering, dan aksesibilitas — dengan kecenderungan pada
klaim yang bisa diukur dan diverifikasi.

### Pengalaman Kerja

**Frontend Engineer · PT Bangunindo Teknusa Jaya** — Indonesia | Jun 2026 – Sekarang

- Mengerjakan dua sistem enterprise **Vue/Nuxt** untuk program internet nasional: **NMS Akses Internet** (pemantauan jaringan & SLA provider) dan **PMT/BHT PMS AI** (manajemen pembangunan site BAKTI).
- **NMS Akses Internet**: menyusun seluruh modul frontend pada **10 siklus bisnis** (30 modul) — dari import data master berbasis simulasi, BA Integrasi dengan PDF auto-generate, dashboard monitoring real-time, tiket gangguan 5 fase dengan approval PMU, sampai evaluasi skor SLA dan billing berbasis performa.
- **PMT/BHT PMS AI**: **migrasi frontend Nuxt 3 → Nuxt 4 + Vue 3 + TypeScript** — 16 modul dalam 5 blok (perencanaan, material, bukti & persetujuan, pemantauan, otorisasi) untuk siklus pembangunan site BAKTI (VSAT & Fiber Optic).
- Menerapkan **otorisasi berbasis Site Package** (hak akses per kelompok site) dan RBAC 5 level — PMU melihat semua, penyedia hanya miliknya, auditor BPK read-only.
- Menulis dokumentasi bisnis end-to-end: panduan 10 siklus, plus presentasi kontribusi (probation & review modul).

**Frontend Developer · PT Varnion Teknologi Semesta** — Jakarta, Indonesia | Jun 2025 – Mei 2026

- Kontributor terbanyak pada **Fiberzone** (platform ISP production, tim 10+ engineer) — author primer untuk **81 dari 189 source inti** (pages, components, services, store, hingga middleware).
- Menguasai **alur langganan & checkout online end-to-end**: cek coverage berbasis Leaflet, pemilihan paket, promo engine (BOGO, promo Rp0), integrasi pembayaran, invoice, dan status order — plus perbaikan bug intensif (±96 perbaikan untuk address/invoice/payment/coverage).
- Menghadirkan **OCR client-side untuk KTP/NPWP** (Tesseract.js): ekstraksi field otomatis, kompresi gambar, dan auto-fill form untuk mempercepat onboarding pelanggan.
- Memperkuat **keamanan**: enkripsi access/refresh token AES (CryptoJS), route protection berbasis middleware, reCAPTCHA v3, dan alur lupa password → OTP → reset password yang lengkap.
- Membangun **resilience jaringan** (timeout 30 detik, retry exponential backoff, fallback yang aman) dan **maintenance mode tanpa rebuild** yang diaktifkan lewat environment variable di middleware.
- Memimpin **migrasi Next.js 14 → 15 / React 18 → 19** disertai optimasi gambar AVIF/WebP, lazy loading, penundaan analytics, dan reduksi bundle; menetapkan standar ESLint + Prettier serta alur review MR di GitLab.

**Frontend Developer · PT Mahardika Caraka Indonesia** — Jakarta, Indonesia | Feb 2024 – Aug 2025

- Membangun dan memelihara fitur web & mobile production di beberapa proyek klien menggunakan React.js, Next.js, dan React Native; men-deploy 3 aplikasi dari prototype ke production.
- Membangun Educational Mobile App (React Native, Expo) dengan absensi berbasis geolocation, kamera & upload lampiran, serta persistensi token AsyncStorage; menghasilkan APK production-ready via Expo EAS.
- Mengintegrasikan REST API di seluruh proyek dengan pola Axios interceptor terpusat untuk refresh token, normalisasi error, dan deduplication request.
- Menyusun dokumentasi teknis (referensi API komponen, diagram alur data) untuk dua proyek berjalan, mempercepat onboarding anggota tim baru.

### Keahlian Teknis

| | |
|---|---|
| **Bahasa Pemrograman** | TypeScript, JavaScript, HTML5, CSS3 |
| **Framework** | Nuxt 2/3/4, Vue 2/3 (Composition API), React.js, Next.js 14/15 (App & Pages Router), React Native, Expo, Vite |
| **Styling** | Tailwind CSS, Vuetify, NativeWind, CSS Modules, shadcn/UI, Radix UI, CVA, Responsive & Mobile-First Design |
| **State & Data** | Pinia, TanStack Query, Zustand, Redux Toolkit (+ redux-persist), Context API, React Hook Form + Zod |
| **Real-time** | Socket.IO Client, WebSocket, typed event contract, optimistic update, presence & typing event |
| **Performa** | Core Web Vitals (LCP, CLS, FID), SSR/SSG/CSR, code splitting, lazy loading, optimasi gambar (AVIF/WebP), debounce & memoization |
| **Motion / Peta / OCR** | GSAP, Framer Motion, Leaflet, Tesseract.js |
| **AI / ML** | TensorFlow.js, MediaPipe (Hand Pose detection) |
| **Backend** | Node.js, Express.js, PostgreSQL, MySQL, MongoDB, Prisma, JWT, REST API |
| **Tooling** | Git (GitHub/GitLab), Expo EAS, Vite, Cloudinary, Postman, Figma, Vercel, Docker (basic) |
| **Keamanan** | Mitigasi XSS / CSRF / CSP, alur autentikasi JWT, RBAC, reCAPTCHA, enkripsi token |
| **Pengujian** | Jest, Vitest, React Testing Library |

### Pengalaman Proyek

#### Proyek Perusahaan

**NMS Akses Internet — Monitoring Jaringan Internet Nasional** · Mei 2026 – Sekarang<br>
Repo: internal PT Bangunindo Teknusa Jaya<br>
Stack: Nuxt 2 (legacy) → Nuxt 4 + Vue 3 + TypeScript, Vuetify, Tailwind, Pinia
*Sistem internal perusahaan — tidak dipublikasikan / tidak dapat diakses publik.*

- Menyelesaikan **modul frontend 10 siklus bisnis / 5 tahap (30 modul)**: data master → onboarding → monitoring → gangguan/prevensi → evaluasi → pembayaran, plus dukungan analitik/pengguna/arsip.
- **Fondasi data**: import site massal dengan mode simulasi sebelum masuk produksi, pemetaan provider/beam/kontrak PPK, BA Integrasi dengan **PDF auto-generate** dari template.
- **Operasional**: dashboard monitoring real-time (Up/Down/Warning · uptime/ping/SQF/traffic), **Troubleshoot Ticket 5 fase** (deteksi → investigasi → approval PMU → TTR → resolusi), Preventive Maintenance dengan form dinamis.
- **Evaluasi & bayar**: kalkulasi **skor SLA** (uptime 40% · ping 20% · SQF 20% · traffic 10% · DHCP 10%), rekonsiliasi dua arah dengan provider, BA Verifikasi (Start → Final), billing **Dasar − Penalti + Bonus**.
- **Dukungan**: 6 laporan analitik, manajemen pengguna 5 level (BPK read-only), sistem manajemen dokumen NMT — ditopang dokumentasi alur bisnis yang lengkap.


**PMT/BHT PMS AI — Platform Pembangunan Site BAKTI** · Agu 2026 – Sekarang<br>
Repo: internal PT Bangunindo Teknusa Jaya<br>
Stack: Nuxt 4 (migrasi dari Nuxt 3), Vue 3, TypeScript, Pinia, Vuetify, Tailwind CSS
*Sistem internal perusahaan — tidak dipublikasikan / tidak dapat diakses publik.*

- **Migrasi frontend Nuxt 3 → Nuxt 4** untuk sistem manajemen pembangunan site internet BAKTI (VSAT & Fiber Optic se-Indonesia) — **16 modul**.
- Lima blok satu alur kerja: perencanaan (Project Phase, Kontraktor, Site Information, Team) → material (Warehouse, Asset/BMN, Site Asset) → bukti & persetujuan (Form Laporan Integrasi, Manual Bulk Report, Approval, NMS Integration) → pemantauan (Dashboard PMU & Penyedia) → otorisasi.
- **Approval sebagai gerbang**: pekerjaan berubah dari "dikerjakan" menjadi "resmi diakui" sebelum site masuk pemantauan NMS.
- **Site Package** membatasi akses per kelompok site; fokus pada kualitas Form Laporan Integrasi (validasi input, integritas dokumen, upload jujur) — sisi frontend saja, backend tidak berubah.


**Varnion Bali — Company Profile Website** · Agu – Sep 2025<br>
Repo: gitlab.com/varnion/company-profile-bali · tim 4 orang<br>
Stack: Next.js 15 (App Router), React 19, Tailwind CSS v4, Framer Motion, AOS, Swiper, GitLab CI + Docker

- Membangun **halaman `/product` end-to-end** untuk company profile ISP hospitality di Bali: hero banner (varian desktop/mobile), carousel 3 produk (Keponet, Megalos, Vlepo), carousel aktivitas, slider testimoni 3 hotel premium (Alila, Tandjung Sari, Double Six), dan section lokasi dalam 3 minggu.
- Menerapkan **animasi scroll-based**: AOS (duration 900ms, offset 80px) untuk section panjang dan **Framer Motion variants** dengan trigger `whileInView` untuk urutan animasi hero (container → teks → CTA).
- Membangun **komponen layout reusable** (`MainLayout` + `Footer` dari nol), integrasi **metadata SEO lokal** dan **Google Analytics 4** di root layout.
- **Self-hosting font Causten** (18 font OTF + lisensi) dan direlokasi ke `public/` agar di-serve statis — tanpa request pihak ketiga dan bebas isu bundling.
- **Mobile-first**: varian background/typografi terpisah mobile vs desktop, slider anti-layout-shift, iterasi CTA hingga stabil; alur Git feature-branch `dev-rama` → `development` → `master` dengan deploy GitLab CI → Docker.


**Fiberzone — Platform Internet Fiber Korporat** · Jul 2025 – Apr 2026 · Live: fiberzone.id<br>
Stack: Next.js 15, React 19, TypeScript, Tailwind CSS, Zustand, Leaflet, Tesseract.js, GSAP + Framer Motion, Docker → Kubernetes (GitLab CI)

- Menguasai **alur langganan end-to-end**: cek coverage berbasis Leaflet, pemilihan paket, checkout, promo engine (BOGO, promo Rp0), pembayaran, invoice, dan status order.
- Menghadirkan **OCR client-side untuk KTP/NPWP** (Tesseract.js) dengan ekstraksi field otomatis, kompresi gambar, dan auto-fill form untuk mempercepat onboarding pelanggan.
- Memperkuat **keamanan**: token terenkripsi AES, route protection middleware, reCAPTCHA v3, dan alur lupa password → OTP → reset password yang lengkap.
- Membangun **resilience jaringan** (timeout 30 detik, retry exponential backoff, fallback yang aman) dan **maintenance mode tanpa rebuild** yang diaktifkan lewat environment variable.
- Memimpin **migrasi Next.js 14 → 15 / React 18 → 19** disertai optimasi gambar AVIF/WebP, lazy loading, penundaan analytics, dan reduksi bundle.


#### Proyek Pribadi

**GetJob — Platform Rekrutmen Multi-Peran** · Okt 2025 – Mei 2026 (Freelance/Project, satu-satunya FE)<br>
Repo: github.com/ramaalfin/fe-hiring-platform<br>
Stack: Next.js 14 (App Router, Edge Middleware), TypeScript, Tailwind + shadcn/Radix, TanStack Query, Zustand, React Hook Form + Zod, @hello-pangea/dnd, TensorFlow.js + MediaPipe

- Membangun seluruh frontend platform rekrutmen multi-peran dengan tiga dashboard terpisah — Admin, Employer, dan Kandidat — sebagai satu-satunya kontributor frontend.
- Mengimplementasikan **RBAC di Next.js Edge Middleware**: decode JWT, guard route lintas role, dan redirect otomatis berdasarkan peran yang diputuskan sebelum render.
- Menghadirkan **Kanban ATS 6 tahap** dengan drag-and-drop, **update UI optimis dengan rollback otomatis**, serta pengukuran latensi UI eksplisit via `performance.mark` (target <100 ms).
- Membangun autentikasi **magic link tanpa password** (login, registrasi, verifikasi email) beserta **silent token refresh** melalui Axios interceptor dengan replay request dan recursion guard.
- Merancang **form lamaran dinamis berbasis schema**: skema validasi Zod yang dibangun runtime dari flag requirement backend (`mandatory/optional/off`), tanpa form hardcoded.
- Mengintegrasikan **computer vision di browser** — TensorFlow.js Hand Pose + MediaPipe untuk capture foto otomatis lewat gesture 3 jari, sepenuhnya client-side.
- Menulis **audit aksesibilitas WCAG 2.1 AA** dan memperbaiki 7+ temuan (ARIA landmarks, label kontrol, focus trap modal, instruksi keyboard drag-and-drop).


**HeyHao — Dashboard Komunitas Berbayar (Web)** · Feb – Apr 2026<br>
Repo: github.com/ramaalfin/heyhao-fe<br>
Stack: React 19, TypeScript (strict), Vite 6, React Router v7, TanStack Query, Tailwind v4, Socket.IO, Chart.js, React Hook Form + Zod

- Membangun arsitektur **codebase React 19 + TypeScript berbasis fitur** (7 modul fitur, 21 halaman, 43 fungsi endpoint ber-tipe) dalam siklus build 6 minggu.
- Menghadirkan **sistem chat real-time di Socket.IO** dengan kontrak event client/server ber-tipe, antrean join room yang memperbaiki race condition auth/room, deduplikasi pesan dari sumber REST + realtime, typing indicator, dan presence online/offline.
- Menerapkan **penanganan sesi JWT yang transparan**: rotasi access/refresh token otomatis via response header Axios, boundary auth user/admin terpisah, pemulihan 401, dan route guard berbasis loader.
- Mengirimkan **modul revenue & payouts**: visualisasi revenue bulanan Chart.js, cek saldo, permintaan withdraw, riwayat payout, dan console persetujuan admin dengan upload bukti transfer di balik boundary auth `/admin` terpisah.
- Menyeragamkan data fetching dengan **TanStack Query** (satu hook ber-tipe per endpoint), **validasi Zod runtime** terhadap response API, dan penanganan error toast yang konsisten — dijaga oleh `tsc` strict dan ESLint 9 di pipeline build.


**HeyHao Mobile App — Aplikasi Komunitas Lintas Platform** · 2026<br>
Repo: github.com/ramaalfin/heyhao-app<br>
Stack: React Native 0.78, React 19, TypeScript, Redux Toolkit + redux-persist, Socket.IO, NativeWind, react-native-gifted-charts, Jest

- Membangun **aplikasi React Native berbasis fitur** untuk iOS dan Android: 9 modul fitur, 21 layar dengan TypeScript strict.
- Membangun **lapisan API Axios yang tangguh** — singleton client dengan class API per domain, interceptor request JWT, serta penanganan 401 dengan refresh token otomatis dan antrean/replay request bersamaan.
- Mengirimkan **alur checkout grup berbayar end-to-end**: API transaksi → WebView payment gateway → deteksi redirect sukses/gagal → struk sukses, disertai CRUD grup gratis/berbayar dengan upload aset multipart.
- Menghadirkan **dashboard analitik revenue** (react-native-gifted-charts): grafik bar bulanan, statistik grup/member VIP, dan riwayat payout dengan badge status serta masking nomor rekening.
- Menetapkan **standar kualitas**: 99 test case Jest yang mencakup alur refresh token, penanganan error, Redux slice, dan persist rehydration; ESLint (airbnb) + Prettier dengan path alias tersinkron di Babel, TypeScript, dan Jest.


### Pendidikan

**Sarjana Teknik Informatika (Bachelor of Information Technology)** — Indonesia | 2020 – 2024<br>
Universitas Bina Sarana Informatika · IPK: 4.00 / 4.00

### Bahasa

Bahasa Indonesia — Native · Bahasa Inggris — Professional Working Proficiency

---

## Catatan Akurasi (tidak ikut tercetak di PDF)

Dihapus dari CV lama karena tidak terverifikasi:
- "Lighthouse 95+ (up from 72)", "reduce load times by ~35%" (Fiberzone & summary)
- "50+ unit tests, coverage 35% → 85%" (Varnion)
- HeyHao: "full-stack Node.js/Express/Prisma backend", "query times −45%", "90+ Lighthouse", "code splitting"
- HeyHao Mobile: "50+ screens" → 21; "latency <50ms", "typing/presence/delivery confirmation", "TanStack Query", "−60% API calls", "−40% runtime errors", "image caching"
- Hiring System: "Prisma/PostgreSQL schema, 10x faster queries (500ms → 50ms)" — klaim backend, tidak ada di sumber frontend
- Three.js & i18n (JSON+Redux) di Varnion — tidak ada di sumber
- Judul "Hiring Management System" → **"GetJob — Multi-Role Hiring Platform"**
- Slide NMS menyebut stack "React, Next.js" → **salah**; repo terverifikasi Vue/Nuxt (Nuxt 2 → 4)

Sumber: [[fe-hiring-platform]], [[fiberzone]], [[heyhao-web]], [[heyhao-app]]
