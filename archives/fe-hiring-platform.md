# GetJob — Frontend Hiring Platform
### Bahan Ingest untuk Update CV & Portfolio

> Sumber: repo `ramaalfin/fe-hiring-platform` (GitHub), branch utama.
> Dokumen ini merangkum proyek dari sisi **teknis, arsitektur, dampak, dan narasi** — siap dipakai untuk menyusun bullet CV, case study portfolio, dan bahan wawancara.

---

## 1. Ringkasan Proyek (Elevator Pitch)

**GetJob** adalah platform rekrutmen multi-peran (job marketplace) berbasis web dengan **3 dashboard terpisah** — Admin, Employer, dan Kandidat. Frontend dibangun dengan **Next.js 14 App Router + TypeScript**, menangani autentikasi passwordless (magic link), RBAC di edge middleware, pipeline rekrutmen berbentuk **Kanban ATS drag-and-drop**, dynamic form builder berbasis skema JSON dari backend, serta **foto capture berbasis gesture tangan** menggunakan TensorFlow.js Hand Pose + MediaPipe di browser.

| Aspek | Detail |
|---|---|
| Role di proyek | Frontend Engineer (satu-satunya kontributor frontend) |
| Periode | Okt 2025 — Mei 2026 (~7 bulan) |
| Status | Production-ready, deploy via Vercel |
| Versi | v3.0.0 |
| Repo | https://github.com/ramaalfin/fe-hiring-platform |
| Kode | ±10.900 baris TypeScript/TSX, 95 file, 34 commit |
| Versi terakhir dokumentasi | README v3.0.0 (Mei 2026) |

---

## 2. Tech Stack

| Kategori | Teknologi |
|---|---|
| Framework | Next.js 14.2 (App Router, Edge Middleware) |
| Bahasa | TypeScript (strict typing, generic API types) |
| Styling | Tailwind CSS, CVA (class-variance-authority), clsx, tailwind-merge |
| UI Library | Shadcn/UI + Radix UI (22 komponen), Lucide React |
| Server State | TanStack React Query v5 (query/mutation, cache, optimistic update) |
| Client State | Zustand |
| Form & Validasi | React Hook Form + Zod (`zodResolver`, dynamic schema) |
| Drag & Drop | `@hello-pangea/dnd` |
| AI/Computer Vision | TensorFlow.js, `@tensorflow-models/handpose`, MediaPipe Hands, WebGL backend |
| HTTP Client | Axios + interceptor (auto token refresh, request/response pipeline) |
| Auth | JWT (cookie-based access + refresh token), `jwt-decode`, `js-cookie` |
| Upload/Storage | Cloudinary, MinIO |
| Utilitas | date-fns, ua-parser-js, input-otp, next-themes (dark mode) |
| Deployment | Vercel (env-based config) |

---

## 3. Metrik Kuantitatif (untuk CV)

- **±10.900 LOC** TypeScript/TSX di 95 file komponen & logic.
- **34 commit** terstruktur (conventional commits: `feat`, `fix`, `refactor`, `docs`, `chore`) selama 7 bulan.
- **3 role dashboard** terproteksi (Admin / Employer / Kandidat) lewat 1 edge middleware.
- **22 komponen UI** reusable berbasis Shadcn/Radix.
- **60+ fungsi binding API** terpusat di `lib/api.ts` (typed query/mutation functions).
- **Debounce 300 ms** → klaim pengurangan render/recompute tidak perlu hingga ~90% pada search input.
- **React.memo** pada list card → klaim ~70% pengurangan operasi DOM untuk list besar.
- **Target performa drag-and-drop <100 ms** — diukur eksplisit dengan `performance.mark/measure` di KanbanBoard.
- **Audit a11y WCAG 2.1 AA** terdokumentasi (`ACCESSIBILITY_AUDIT.md`) dengan ≥7 temuan diperbaiki di kode.
- **0 komponen `any`** pada layer API types (`types/api.ts` 201 baris type definitions).

> Catatan: angka pengurangan % berasal dari dokumen internal `FRONTEND_FIXES.md`. Saat menulis CV, sebaiknya diformulasikan sebagai *"reduced unnecessary re-renders/computation"* atau siapkan justifikasi bila ditanya di interview.

---

## 4. Arsitektur & Struktur

```text
fe-hiring-platform/
├── app/
│   ├── (auth)/            # Publik: login, signup, magic-login/verify, magic-signup/verify
│   ├── (main)/            # Terproteksi
│   │   ├── _components/   # Header, Sidebar, ApplyForm, GestureCameraModal, JobList
│   │   ├── admin/         # /admin/home, /admin/job-list (+ CRUD lowongan)
│   │   ├── employer/      # /employer/dashboard (Kanban ATS), /employer/jobs
│   │   ├── home/          # Dashboard kandidat
│   │   ├── job-list/      # Search & filter lowongan
│   │   └── profile/       # Update profil & ganti password
│   ├── apply-success/  check-email/  confirm-account/
│   ├── forgot-password/  reset-password/
├── components/ui/         # 22 Shadcn components
├── context/               # auth-provider, query-provider, theme-provider
├── hooks/                 # use-auth, use-debounce, use-job-search, use-mobile, use-toast
├── lib/
│   ├── api.ts             # 382 baris — semua endpoint binding (typed)
│   ├── axios-client.ts    # 154 baris — interceptor refresh token
│   └── get-error-message.ts
├── middleware.ts          # 76 baris — RBAC routing di Edge
├── schemas/               # Zod schemas + buildSchema (dynamic form)
├── types/  utils/
```

**Prinsip arsitektur yang diterapkan:**
- Route group Next.js untuk memisahkan area publik vs terproteksi.
- Server state dipisahkan dari UI state (React Query vs local `useState`/Zustand).
- Seluruh akses API lewat satu modul terpusat (`lib/api.ts`) — mudah di-mock & diuji.
- Validasi ganda: Zod di client (form) dan skema field dari backend untuk form dinamis.

---

## 5. Fitur Utama per Peran

### 5.1 Autentikasi & Keamanan
- **Magic Link passwordless** untuk login & registrasi (`magic-login/verify`, `magic-signup/verify`) dengan one-time code via email.
- **JWT cookie-based** (access + refresh token), termasuk halaman `check-email`, `confirm-account`, `forgot-password`, `reset-password`, dan OTP input (`input-otp`).
- **Silent token refresh**: interceptor Axios menangkap `401`, memanggil `/auth/refresh`, menyimpan token baru, lalu **me-replay request yang gagal**; endpoint tertentu di-skip via header `x-skip-refresh`.
- **Edge Middleware RBAC** (`middleware.ts`): decode JWT di Edge, tiga guard route (candidate/admin/employer), proteksi lintas role (CANDIDATE tidak boleh masuk `/admin` atau `/employer`, dst.), plus auto-redirect user yang sudah login dari halaman publik.

### 5.2 Employer — Kanban ATS (fitur unggulan v3)
- Board **6 kolom status**: `APPLIED → SCREENING → INTERVIEW → OFFER → HIRED / REJECTED`.
- **Drag-and-drop** dengan `@hello-pangea/dnd` + **optimistic update**: kartu langsung berpindah di UI, request status dikirim asinkron, dan **rollback otomatis + toast error** bila server menolak; query di-invalidate untuk sinkronisasi.
- **Application Detail Modal** (536 baris): info kandidat, status history, dan field **catatan internal (notes)** yang bisa diedit employer.
- Manajemen lowongan employer: create/edit/delete (`/employer/jobs`, `/employer/jobs/new`, `/employer/jobs/[id]/edit`).
- `SearchInput` dengan **debounce 300 ms** + `FilterPanel` (job type, salary range slider, 464 baris).

### 5.3 Admin
- Dashboard ringkasan (`/admin/home`) + manajemen lowongan (`/admin/job-list`).
- Admin menentukan **requirement field** saat membuat lowongan: `mandatory | optional | off` per field (contoh: `photoProfile`, `phoneNumber`) — inilah yang memicu form dinamis di sisi kandidat.

### 5.4 Kandidat
- Browse & **pencarian lowongan**: keyword (debounced), job type, rentang gaji, pagination (`keepPreviousData` agar tidak berkedip saat ganti halaman, `staleTime` 30 s).
- **Dynamic Application Form**: `ApplyForm.tsx` merender field berdasarkan JSON requirement dari backend; schema Zod dibangun runtime oleh `buildSchema()` (mandatory → validasi required, optional → `.optional().nullable()`, off → disembunyikan).
- **Gesture-based photo capture**: kandidat mengangkat **3 jari** ke webcam → countdown → foto diambil otomatis (`GestureWebcamCapture.tsx`, `GestureCameraModal.tsx`, overlay kanvas `DrawHand.tsx`).
- Halaman sukses apply + status aplikasi.

---

## 6. Deep Dive Teknis (bahan wawancara / case study)

### 6.1 Silent Token Refresh di Axios
Masalah: token kedaluwarsa di tengah sesi → user dilempar keluar.
Solusi: interceptor response `401` → cek `refresh_token` cookie → POST `/auth/refresh` dengan header `x-skip-refresh` (mencegah rekursi) → simpan token baru → **retry request asli** dengan config yang sama. Jika refresh gagal → bersihkan cookie + redirect ke `/`. Endpoint auth (magic link, logout) dikecualikan lewat flag header.
**Pembicaraan**: recursion guard, replay-mechanism, dan pemisahan concern antara auth flow dan API flow.

### 6.2 Optimistic Update dengan Rollback (Kanban)
Alur: `onDragEnd` → update local state **sebelum** request → `performance.mark` (ukur latensi UI, target <100 ms) → `await updateApplicationStatusFn()` → sukses: `invalidateQueries` (sync dengan server); gagal: **rollback local state** + `toast({ title: "Status update failed" })` + perbarui modal detail agar konsisten.
**Pembicaraan**: trade-off optimistic vs pessimistic UI, konsistensi cache React Query, UX feedback <100 ms.

### 6.3 Dynamic Form + Dynamic Validation
Backend mengirim objek `{ fullName: "mandatory", photoProfile: "off", ... }` per lowongan → frontend:
1. `buildSchema(req)` menghasilkan objek Zod secara runtime (mandatory → `.min(1)`, optional → `.optional().nullable()`, off → disembunyikan).
2. `zodResolver(schema)` dipasang ke React Hook Form.
3. Field dirender kondisional (foto hanya jika bukan `"off"`, penanda `*` jika `mandatory`).
**Pembicaraan**: schema-driven UI, menghindari hardcode form, kontrak data frontend–backend.

### 6.4 Computer Vision di Browser (Gesture Capture)
Pipeline: `handpose.load()` (model TF.js, backend WebGL) → `setInterval` loop `estimateHands(video)` → fungsi `countRaisedFingers(landmarks)` → jika jumlah jari = 3 → mulai countdown → `capturePhoto()` (frame video ke canvas → dataURL) → kirim sebagai `photoProfile` dalam payload apply.
**Pembicaraan**: inference di client-side (privasi data, zero server cost), throttling deteksi dengan interval, fallback UI bila webcam ditolak.

### 6.5 Performa Search & List
`useDebounce(300ms)` → keyword bersih dimasukkan ke `queryKey` React Query (per kombinasi filter ada cache sendiri) → `keepPreviousData` mencegah flicker → `useMemo` bergantung pada nilai ter-debounce (bukan input mentah) → `memo()` pada item list.
**Pembicaraan**: menghubungkan debounce + cache key + memoization sebagai satu strategi.

### 6.6 Aksesibilitas (WCAG 2.1 AA)
Dokumentasi audit eksplisit (`ACCESSIBILITY_AUDIT.md`), di antaranya:
- `role="region"` + `aria-label` pada board kanban; instruksi keyboard drag-drop yang **visually hidden** tapi terbaca screen reader.
- `aria-labelledby` menghubungkan header kolom dengan droppable zone (`useId()`).
- `aria-roledescription="draggable application card"` + `aria-describedby` pada kartu.
- Label aksesibel pada search/sort/button (bukan hanya placeholder).
- **Focus trap manual** pada modal detail (meng intercept `Tab`/`Shift+Tab`).
**Pembicaraan**: a11y pada komponen drag-and-drop yang secara default sulit diakses.

---

## 7. Kualitas & Rekam Jejak Engineering

- **Conventional commits** rapi: `feat(employer):`, `fix(apply-form):`, `refactor(auth):`, `docs:`, `chore:`.
- **Dokumen teknis** melekat di repo: `README.md` (changelog v1→v3, setup, struktur, roadmap), `ACCESSIBILITY_AUDIT.md`, `FRONTEND_FIXES.md`.
- **Defensive coding**: pesan error terpusat (`get-error-message.ts`), try/catch pada decode JWT, guard untuk tiap status API.
- **Config**: `.env.example`, `.gitignore` (token & `.env` tidak di-commit), `next.config.mjs` ringan.
- **Roadmap terbuka** (belum dikerjakan, jangan diklaim): Vitest/Playwright E2E, analytics dashboard, saved jobs, React Native, Lighthouse >90, i18n.

---

## 8. Bullet CV Siap Pakai (Bahasa Indonesia)

**Frontend Engineer — GetJob, Hiring Platform** *(Okt 2025 — Mei 2026, Freelance/Project)*
- Membangun frontend platform rekrutmen multi-peran dengan **Next.js 14 App Router + TypeScript** (±10.900 LOC, 95 file), menopang 3 dashboard: Admin, Employer, dan Kandidat.
- Mengimplementasikan **RBAC di Next.js Edge Middleware** dengan dekode JWT — proteksi lintas role dan redirect otomatis berdasarkan peran pengguna.
- Mengembangkan **Kanban ATS 6 tahap** dengan drag-and-drop (`@hello-pangea/dnd`), **optimistic update + rollback otomatis**, dan pengukuran latensi UI eksplisit (target <100 ms).
- Membangun **autentikasi passwordless magic link** (login/registrasi/verifikasi email) beserta **silent token refresh** via Axios interceptor dengan replay request dan recursion guard.
- Merancang **dynamic application form**: field & validasi Zod dibangun runtime dari skema requirement backend (`mandatory/optional/off`), tanpa hardcode form di frontend.
- Mengintegrasikan **computer vision di browser** — deteksi pose tangan TensorFlow.js + MediaPipe untuk foto capture otomatis lewat gesture 3 jari, sepenuhnya client-side.
- Menerapkan **search & filter lowongan** (keyword, tipe, gaji, pagination) dengan debounce 300 ms, cache React Query, dan `keepPreviousData` untuk pengalaman tanpa flicker.
- Menulis **audit aksesibilitas WCAG 2.1 AA** dan memperbaiki ≥7 temuan (landmark/ARIA roles, `aria-labelledby`, label kontrol, focus trap modal, instruksi keyboard drag-and-drop).
- Optimalisasi performa: `React.memo` pada list, `useMemo` dengan dependensi ter-debounce, serta dokumentasi hasil optimasi (`FRONTEND_FIXES.md`).

---

## 8b. Bullet CV (English Version)

**Frontend Engineer — GetJob, Multi-Role Hiring Platform** *(Oct 2025 — May 2026)*
- Built a Next.js 14 (App Router) + TypeScript hiring platform frontend (~10.9K LOC, 95 files) serving three isolated dashboards: Admin, Employer, and Candidate.
- Implemented **role-based access control in Next.js Edge Middleware** with JWT decoding, cross-role route guards, and automatic role-based redirects.
- Delivered a **6-stage Kanban ATS** with drag-and-drop, **optimistic UI updates with automatic rollback**, and explicit UI latency measurement (target <100 ms).
- Built **passwordless magic-link authentication** (login, signup, email verification) plus **silent token refresh** through Axios interceptors with request replay and recursion guards.
- Designed **schema-driven dynamic application forms**: Zod validation schemas generated at runtime from backend requirement flags (`mandatory/optional/off`), removing hardcoded forms.
- Integrated **in-browser computer vision** — TensorFlow.js Hand Pose + MediaPipe for automatic photo capture via a 3-finger gesture, fully client-side.
- Shipped job search & filtering (keyword, type, salary range, pagination) using 300 ms debounce, React Query caching, and `keepPreviousData` for flicker-free UX.
- Authored a **WCAG 2.1 AA accessibility audit** and fixed 7+ findings (landmark/ARIA roles, `aria-labelledby`, control labels, modal focus trap, keyboard drag-and-drop instructions).
- Optimized rendering with `React.memo` and debounce-aware `useMemo`, documented in `FRONTEND_FIXES.md`.

---

## 9. Narasi Portfolio / Case Study (draft)

**Judul:** *GetJob — Multi-Role Hiring Platform with Kanban ATS & In-Browser Gesture Capture*

**Problem.** Proses rekrutmen tersebar di banyak tools; employer kesulitan melihat pipeline kandidat, kandidat harus mengisi form berbeda tiap lowongan, dan proses upload foto/selfie merepotkan di mobile.

**Solution.** Satu aplikasi Next.js dengan tiga peran. Employer mendapat Kanban ATS drag-and-drop; kandidat mendapat form yang otomatis menyesuaikan requirement tiap lowongan; foto diambil cukup dengan gesture tangan di depan webcam.

**My role.** End-to-end frontend: arsitektur, auth, RBAC, semua dashboard, aksesibilitas, dan optimasi performa.

**Key technical decisions.**
1. *Edge middleware + JWT decode* → keputusan route di server sebelum render, aman & cepat.
2. *Optimistic update di Kanban* → UX terasa instan; rollback + toast menjaga kejujuran data.
3. *Schema-driven form* → menambah field lowongan baru = perubahan di backend saja.
4. *CV di client-side* → tidak ada foto yang dikirim ke server untuk inference, mengurangi biaya & risiko privasi.

**Results.**
- 3 dashboard terproteksi berjalan dari satu codebase.
- Search & list tetap responsif (debounce + cache + memo).
- Audit aksesibilitas WCAG 2.1 AA terdokumentasi dan temuan utama diperbaiki.
- Dokumentasi lengkap (README + changelog + audit + fix log) memudahkan onboarding.

**Challenges & learnings.**
- Menjaga konsistensi cache React Query saat update optimis → dipelajari kapan harus invalidate vs rollback.
- Drag-and-drop sulit diakses screen reader → ditambah ARIA live instructions & focus trap.
- Refresh token berisiko rekursi → diatasi dengan header flag `x-skip-refresh`.

---

## 10. Tautan & Artefak

| Artefak | Lokasi |
|---|---|
| Repo | https://github.com/ramaalfin/fe-hiring-platform |
| Dokumentasi utama | `README.md` (changelog v1.0 → v3.0) |
| Audit aksesibilitas | `ACCESSIBILITY_AUDIT.md` |
| Log optimasi performa | `FRONTEND_FIXES.md` |
| Middleware RBAC | `middleware.ts` |
| API layer | `lib/api.ts` |
| Axios interceptor | `lib/axios-client.ts` |
| Kanban board | `app/(main)/employer/_components/KanbanBoard.tsx` |
| Gesture capture | `app/(main)/_components/GestureWebcamCapture.tsx` |
| Dynamic form | `app/(main)/_components/ApplyForm.tsx` + `schemas/buildSchema.ts` |

---

*Dihasilkan dari inspeksi kode repo pada 8 Okt 2026.*
