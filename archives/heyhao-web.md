# HeyHao Frontend — Ingest untuk CV & Portfolio

> Satu file berisi seluruh fakta, arsitektur, dan draft konten proyek **HeyHao Web Dashboard** (`heyhao-fe`) sebagai bahan update CV, portfolio, LinkedIn, dan bahan wawancara.
> **Aturan pakai:** bagian *"Draft"* boleh langsung dipakai. Bagian bertanda ⚠️ adalah klaim dari dokumen lama yang **belum terverifikasi** — jangan dipasang di CV sebelum dicek.

---

## 1. Project Snapshot

| Item | Detail |
|---|---|
| Nama proyek | HeyHao — Web Dashboard (frontend) |
| Tipe | Platform komunitas/creator berbayar: grup free & VIP, chat real-time, monetisasi, payout, panel admin |
| Role | Frontend Developer |
| Periode | 22 Feb 2026 – 06 Apr 2026 (± 6 minggu) |
| Repo | https://github.com/ramaalfin/heyhao-fe |
| Branch | `master` |
| Total commit | 50 (`feat` 40, `fix` 4, `refactor` 2, `docs` 3, other 1) |
| Skala kode | 118 file TS/TSX, **± 10.997 baris** kode di `src/` |
| Aplikasi terkait | `heyhao-app` (React Native mobile client, repo terpisah) |
| Lisensi | Proprietary |

**One-liner:**
> React + TypeScript dashboard for a paid-community platform: real-time Socket.IO chat, group/subscription management, revenue analytics, payout workflow, and a separate admin approval console — built on a feature-based architecture with a type-safe API layer.

---

## 2. Tech Stack (terverifikasi dari `package.json`)

| Kategori | Teknologi | Versi |
|---|---|---|
| UI library | React | **19** |
| Language | TypeScript | 5.7 (`strict: true`) |
| Build | Vite + `@vitejs/plugin-react-swc` | Vite 6 |
| Routing | React Router (`react-router`) | **v7** (data router + `loader`) |
| Server state | TanStack Query (React Query) | 5.66 |
| Forms | React Hook Form + Zod (`@hookform/resolvers`) | RHF 7.71 / Zod 3.24 |
| Styling | Tailwind CSS | **v4** (`@tailwindcss/vite`) |
| Charts | Chart.js + react-chartjs-2 | 4.5 / 5.3 |
| Realtime | Socket.IO Client | 4.8 |
| (Alternatif realtime) | Pusher JS (`ap1` cluster) | 8.4 — hanya di-declare, belum dipakai |
| HTTP | Axios + interceptors | 1.7 |
| Secure storage | react-secure-storage (encrypted localStorage) | 1.3 |
| Notifications | react-toastify | 11.0 |
| Date | dayjs + `Intl.DateTimeFormat` (`id-ID`) | 1.11 |
| Lint | ESLint 9 flat config + `typescript-eslint` + `eslint-plugin-react-hooks` + `@tanstack/eslint-plugin-query` | — |
| Scripts | `dev`, `build` (`tsc -b && vite build`), `lint`, `preview` | — |

**Env variables:** `VITE_API_URL` (base URL + `/api/v1`), `VITE_SOCKET_URL`, `VITE_PUSHER_APP_KEY`, `VITE_API_BASE_URL`.
**Dev setup:** Vite proxy `/api → http://localhost:3000` + `cors: true`.

> ⚠️ Catatan: `README.md` menyebut "React 18, React Router v6, Tailwind config.js, React.lazy code splitting, script `type-check`" — itu **tidak akurat** untuk kondisi kode sekarang. Pakai tabel di atas.

---

## 3. Arsitektur

### 3.1 Feature-based modular structure
```
src/
├── features/          # 7 modul fitur
│   ├── landing/       # Landing page (916 LOC)
│   ├── auth/          # sign-in/up, forgot & update password, logout, refresh token
│   ├── discover/      # eksplorasi grup & people, transaksi/join grup
│   ├── chat/          # chat real-time (Socket.IO)
│   ├── setting/       # akun, CRUD grup, aset grup
│   ├── revenue/       # dashboard revenue, withdraw, riwayat payout
│   └── admin/         # panel admin: listing & approval payout
├── shared/
│   ├── components/    # LayoutPage, LayoutAdminPage, Sidebar
│   └── utils/         # axios.ts, socket.ts, constant.ts, formatDate.ts, helper.ts
├── router.tsx         # data router + route guards
└── main.tsx
```
Setiap fitur memakai pola konsisten: `api/` → `hooks/` → `pages/` (+ `components/`, `schema/`/`utils/schema.ts`).

**Kuantitas:** 20 halaman, 17 komponen, **28 file API (43 fungsi endpoint)**, **32 custom React hooks**, 11 file Zod schema, 12 file memakai toast notification.

### 3.2 State management strategy
- **Server state:** TanStack Query (`queryKey`, `enabled`, `select`, invalidation) — 1 hook per endpoint.
- **Global UI state:** React Context.
- **Client realtime state:** custom hooks (`useSocket`, `useMessages`, `useTypingIndicator`, `useRoomPresence`).
- **Persistence:** `react-secure-storage` (token & profil user).

### 3.3 Routing & authorization
- `createBrowserRouter` (React Router v7 data router).
- 4 guard loader: `requireAuthLoader`, `requireAdminAuthLoader`, `requireNoAuthLoader`, `requireNoAdminAuthLoader` → redirect berbasis token di secure storage.
- **2 jalur auth terpisah:** user (`/home/*`) dan admin (`/admin/*`) dengan storage key berbeda (`AUTH_KEY` / `AUTH_ADMIN_KEY`).
- Total **23 entri route** (21 halaman + 2 layout parent `/home`, `/admin`).

### 3.4 API layer (type-safe)
- 3 axios instance: `instanceApi` (public), `instanceApiWithToken` (user), `instanceApiWithTokenAdmin` (admin).
- **Request interceptor:** `Authorization: JWT <token>` + header `X-Refresh-Token`.
- **Response interceptor:** rotasi token otomatis dari header `X-New-Access-Token` / `X-New-Refresh-Token` → ditulis ulang ke secure storage.
- **401 handling:** jika pesan berisi "refresh token"/"expired" → clear storage + redirect ke `/sign-in` (atau `/admin/sign-in`).
- Standar response `BaseResponse<T> { success, message, data }` divalidasi dengan Zod schema per endpoint.

### 3.5 Realtime layer (Socket.IO)
- Singleton class `SocketClient` (`src/shared/utils/socket.ts`, 209 LOC) dengan **typed event contract** (`ClientToServerEvents` / `ServerToClientEvents`) — compile-time safety untuk seluruh event.
- Event: `join:room`, `leave:room`, `message:send`, `typing:start/stop`, `message:read` ↔ `authenticated`, `room:joined/left`, `message:new`, `message:delivered`, `user:typing`, `user:online/offline`, `error`.
- **Auth handshake:** koneksi dibawa `auth: { token }`, state `authenticated` dipantau client.
- **Race-condition fix:** room yang di-`join` sebelum socket terautentikasi di-queue di `pendingRooms`, lalu di-flush saat event `authenticated` → join room selalu berhasil walau koneksi belum siap.
- Transports `["websocket", "polling"]` (fallback), auto re-join room.
- Message flow: **text → murni WebSocket**; **image → upload REST (FormData) lalu broadcast WebSocket**.
- Deduplication pesan by `id` (gabungan data historis REST + event realtime + pesan lokal).

---

## 4. Fitur (per modul)

### Auth & Session
- Sign up, sign in (mode user & mode admin), forgot password (link via token), update password, logout.
- JWT access + refresh token, **rotasi token otomatis** tanpa logout user, route protection via loader.
- Form tervalidasi Zod + React Hook Form.

### Chat (real-time)
- Room list dengan preview pesan terakhir & search (`ChatPage`, 490 LOC).
- `ActiveRoom` (462 LOC): stream pesan, grouping per tanggal, dedup, gallery modal untuk lampiran gambar.
- `FormSendMessage`: kirim teks via socket, upload gambar via REST, preview sebelum kirim, Enter-to-send.
- Typing indicator (auto-stop 3 detik), presence online/offline per room.
- Modals: `GroupInfoModal`, `PersonalInfoModal`, `SearchModal`, `GalleryModal`.

### Discover & Payment
- Listing grup & people, pencarian (`SearchForm`, debounced).
- Detail grup, transaksi berbayar (`createTransaction`, `getTransactionDetail`), join grup gratis (`joinFreeGroup`), halaman `SuccessPayment`.
- Status transaksi: `PENDING` / `SUCCESS` / `FAILED` dengan warna badge.

### Setting / Group management
- CRUD grup: create, edit, detail, list grup milik sendiri.
- Manajemen aset grup (upload/delete asset), filter & display owner.
- Pengaturan akun.

### Revenue & Payout
- Dashboard revenue: grafik line tren bulanan (`ChartRevenue` — Chart.js, registrasi manual plugin, `useMemo` untuk options), statistik grup VIP, saldo (`/transactions/balance`).
- Withdraw (request payout → `POST /transactions/payouts`), riwayat payout, logo bank (BCA/Mandiri/BRI).
- Download/export file (`downloadAssets` helper).

### Admin console
- Route terpisah `/admin/*` dengan layout & axios instance sendiri.
- Listing payout admin, halaman approval (`/admin/approve/:id`) dengan **upload bukti transfer** dan update status via `PUT`.
- Tombol ban user dibedakan berdasarkan role owner grup.

### UX / cross-cutting
- Loading state, empty state, error handling, toast konsisten (12 file).
- Responsive mobile-first (breakpoint Tailwind), warna brand `heyhao-blue #0066FF` dll.
- Format tanggal locale Indonesia (`id-ID`).

---

## 5. Kuantitas & Metrik Kode (terverifikasi lokal)

| Metrik | Nilai |
|---|---|
| Total file di `src/` | 121 |
| File TypeScript (`.ts`) | 79 |
| File TSX (`.tsx`) | 39 |
| Total baris TS/TSX | 10.997 |
| Halaman (pages) | 20 |
| Komponen | 17 |
| File API / fungsi endpoint | 28 / 43 |
| Custom hooks | 32 |
| Zod schema file | 11 |
| Route entries | 23 (21 halaman) |
| Commit | 50 (39 `feat`) |
| Durasi pengembangan | ± 6 minggu |
| File terbesar | `LandingPage.tsx` (916), `EditGroupPage.tsx` (597), `CreateGroupPage.tsx` (516), `ChatPage.tsx` (490), `ActiveRoom.tsx` (462) |
| Testing | **Tidak ada unit test** di repo ini (lint + `tsc -b` sebagai gate) |
| Code splitting | **Belum ada** `React.lazy`/`Suspense` aktual di kode |

---

## 6. Draft: Bullet Points untuk CV

### 6.1 Versi Frontend (pakai ini untuk posisi FE)
- **Architected a feature-based React 19 + TypeScript codebase** (10.9k LOC, 7 feature modules, 21 page routes) with strict TypeScript, consistent `api → hooks → pages` layering, and 43 typed endpoint functions — enabling fast parallel feature delivery over a 6-week build.
- **Built a real-time chat system on Socket.IO** with a typed client/server event contract, singleton connection manager, room join-queue to fix an auth/room race condition, message deduplication across REST + realtime sources, typing indicators, and online/offline presence.
- **Implemented transparent JWT session handling** with Axios interceptors: automatic access/refresh token rotation via response headers, separate user/admin auth contexts, 401 recovery, and loader-based route guards — users stay logged in without manual re-auth.
- **Delivered a revenue & payouts module** with Chart.js monthly revenue visualization, balance lookup, withdrawal requests, payout history, and an admin approval console with proof-of-transfer upload behind a separate `/admin` auth boundary.
- **Standardized data fetching with TanStack Query** — one typed hook per endpoint, Zod runtime validation of API responses, cache invalidation triggered by realtime events, and toast-based error handling across 12+ screens.
- **Shipped end-to-end group & subscription flows**: discovery/search, paid checkout + success state, free-group join, group CRUD with asset management, and member/owner permissions in the UI.
- **Maintained code quality** with ESLint 9 flat config (react-hooks, react-refresh, TanStack Query plugin), strict `tsc` in build, and zero `any` leaks in the socket/API event layer.

### 6.2 Versi Fullstack (pakai hanya jika backend juga dikerjakan)
> ⚠️ Repo ini **hanya frontend**. Klaim backend (Express, Prisma, PostgreSQL, Helmet, rate-limit, indexing, dll) ada di `CV_EXPERIENCE_FULLSTACK.md` lama — **pastikan repo backend benar-benar milikmu dan kamu bisa menjelaskannya** sebelum dipakai di CV.

### 6.3 Metrik yang perlu diverifikasi dulu ⚠️
Klaim dari dokumen lama yang **tidak terbukti dari kode**:
- "<50ms message latency", "1000+ concurrent connections"
- "90+ Lighthouse performance", "<1s initial load", "<100ms page transitions"
- "reducing runtime errors by ~40%", "reducing query times by ~45%"
- "code splitting with React.lazy" (belum ada di kode), "virtual scrolling" (belum ada)
- "reducing form boilerplate by ~60%"

Cara verifikasi: jalankan Lighthouse di build produksi, ukur bundle `dist/`, dan ukur latency socket dari dev tools. Setelah dapat angka, baru pasang.

---

## 7. Draft: Portfolio / Case Study (untuk website portfolio)

### Title
**HeyHao — Real-time Paid Community Dashboard** (React 19 · TypeScript · Socket.IO · TanStack Query · Tailwind)

### Problem
Komunitas berbayar butuh satu tempat untuk mengelola grup free/VIP, mengobrol secara real-time, memantau pemasukan, dan mencairkan dana — sementara admin perlu alur persetujuan payout yang terpisah dan aman. Tantangan teknis utamanya: menyinkronkan state realtime dengan cache server-state, dan menjaga sesi pengguna tetap hidup tanpa mengorbankan keamanan token.

### Solution (apa yang dibangun)
1. **Arsitektur feature-based** — 7 modul fitur dengan pola `api → hooks → pages`, 43 fungsi endpoint ber-tipe, 32 custom hooks, 11 Zod schema.
2. **Chat real-time** — singleton `SocketClient` dengan kontrak event TypeScript dua arah, antrean `pendingRooms` untuk menghilangkan race condition join-room sebelum autentikasi, deduplication pesan, typing indicator, presence.
3. **Sesi aman** — Axios interceptors untuk rotasi access/refresh token via header, dua boundary auth (user/admin) dengan route loader guards.
4. **Monetisasi** — flow discover → checkout → success, dashboard revenue (Chart.js), withdraw, riwayat payout, dan console admin untuk approve payout + upload bukti.
5. **Kualitas** — strict TypeScript, ESLint flat config, Zod di setiap response API, loading/empty/error state konsisten, layout responsive mobile-first.

### Result / Impact
- 10.9k LOC dalam ± 6 minggu, 50 commit, 20 halaman, 0 dependency pada state-management library berat (React Query + Context cukup).
- Sesi pengguna tidak terputus saat token kedaluwarsa (rotasi otomatis).
- Alur admin payout terpisah dan tervalidasi dari sisi user.
- *(isi angka terverifikasi dari bagian 6.3 setelah diukur)*

### Tech highlights untuk ditampilkan
```
Action → Socket.IO → Server broadcast → Client hook → React Query invalidation → UI auto-update
```

### Screenshots / demo (isi sendiri)
- Landing page, Chat room, Revenue chart, Group management, Admin approval.

### Tagline pendek
- **Card 1 kalimat:** "Real-time chat, group monetization, and payout approval — a type-safe React dashboard for a paid community platform."
- **Card 2 kalimat:** "Built a feature-based React 19 + TypeScript dashboard with Socket.IO chat, JWT refresh flows, revenue analytics, and an admin payout console — 10.9k LOC shipped in 6 weeks."

---

## 8. Draft: LinkedIn Post (ringkas)

> **HeyHao Dashboard — selesai dibangun. 💻**
>
> Frontend untuk platform komunitas berbayar: grup free & VIP, chat real-time, analytics revenue, dan alur payout dengan console admin terpisah.
>
> **Stack:** React 19 · TypeScript (strict) · Vite 6 · TanStack Query · Socket.IO · Tailwind 4 · React Hook Form + Zod · Chart.js
>
> **3 hal yang paling menarik dikerjakan:**
> 1. **Real-time chat** — singleton socket client dengan kontrak event ber-tipe, plus antrean room join untuk menghilangkan race condition sebelum autentikasi.
> 2. **Session tanpa putus** — Axios interceptor merotasi access/refresh token otomatis dari response header, dua boundary auth (user/admin), route loader guards.
> 3. **Feature-based architecture** — 7 modul fitur, 43 API function, 32 hooks, 11 Zod schema; 10.9k LOC dalam 6 minggu.
>
> #React #TypeScript #SocketIO #TanStackQuery #TailwindCSS #Vite

---

## 9. Draft: Bahan Wawancara / Talking Points

**Q: Ceritakan fitur paling challenging.**
→ Chat real-time: sinkronisasi WebSocket dengan React Query. Tiga sumber pesan (REST historis, event realtime, optimis lokal) harus di-deduplicate; room join sempat gagal karena event socket belum terautentikasi ketika komponen mount — diselesaikan dengan `pendingRooms` queue yang di-flush saat event `authenticated`.

**Q: Bagaimana menangani keamanan token?**
→ Token disimpan di `react-secure-storage` (encrypted), akses 15 menit / refresh 7 hari; request interceptor menyisipkan `Authorization: JWT` + `X-Refresh-Token`, response interceptor menulis token baru dari header `X-New-Access-Token`/`X-New-Refresh-Token`; 401 → clear + redirect. Boundary terpisah untuk admin (`AUTH_ADMIN_KEY`, axios instance sendiri, route `/admin/*`).

**Q: Bagaimana state management-mu?**
→ Server state di TanStack Query (queryKey, `enabled`, `select`, invalidation), UI global di Context, realtime di custom hooks, persistence di secure storage. Tanpa Redux — dipilih sesuai kebutuhan.

**Q: Bagaimana menjaga kualitas kode?**
→ strict TS + `noUnusedLocals/Parameters`, ESLint flat config (react-hooks, react-refresh, TanStack Query plugin), Zod runtime validation di response API, `tsc -b` jadi bagian dari `npm run build`.

**Q: Apa yang akan kamu tingkatkan?**
→ Unit/E2E test (saat ini belum ada), route-based code splitting (`React.lazy`), virtual scrolling untuk list panjang, PWA/dark mode, i18n.

---

## 10. Roadmap / Backlog (untuk section "What's next")

- [ ] Unit test (Vitest + React Testing Library) & E2E (Playwright)
- [ ] Route-based code splitting + bundle analyzer
- [ ] Virtual scrolling untuk message/list panjang
- [ ] PWA & dark mode
- [ ] Export Excel/PDF untuk laporan transaksi
- [ ] Drag & drop upload asset grup
- [ ] i18n (id/en)
- [ ] Aktivasi Pusher sebagai fallback transport atau ganti total ke Socket.IO
- [ ] Error tracking (Sentry) + analytics

---

## 11. Checklist Verifikasi Sebelum Publish

- [ ] Ukur Lighthouse (performance/a11y/best practices) di build produksi → catat angkanya.
- [ ] Ukur ukuran bundle `dist/` (gzip) → catat.
- [ ] Ukur latency chat aktual (DevTools → Network → WS) → catat.
- [ ] Putuskan: pakai versi **Frontend** (6.1) atau tambah klaim fullstack (6.2) — hanya jika backend memang dikerjakan sendiri.
- [ ] Hapus angka klaim lama (6.3) yang tidak bisa diverifikasi.
- [ ] Screenshot 5 layar utama untuk portfolio.
- [ ] Sinkronkan `README.md` (versi React/Router/Tailwind sudah usang).
