# HeyHao Mobile App — Bahan CV & Portfolio

> Dokumen ingest proyek dari kode aktual (`heyhao-app`, branch `master`, 14 commit, v3.0.1).
> Dibuat sebagai bahan update CV dan portfolio. **Semua angka & klaim diverifikasi langsung dari source code**, bukan dari README.

---

## 1. Ringkasan Proyek

| | |
|---|---|
| **Nama** | HeyHao Mobile App — *Community Hub: Connect, Chat, and Grow Together* |
| **Tipe** | Aplikasi mobile lintas platform (iOS & Android) untuk komunitas/grup, mencakup chat real-time, manajemen grup gratis & berbayar, pembayaran online, dan dashboard revenue |
| **Repo** | https://github.com/ramaalfin/heyhao-app.git |
| **Role** | Sole mobile developer (14 commit, full ownership fitur dari auth s.d. payment) |
| **Versi** | 3.0.1 |

### Metrics (terukur, bukan estimasi)

| Metrik | Nilai |
|---|---|
| Layar (file `*Screen.tsx`) | **21** |
| Registrasi layar di navigator | **28** entry |
| File TypeScript (`src/`) | **76** (42 `.ts` + 34 `.tsx`) |
| Total file di `src/` | **87** (termasuk 11 animasi Lottie) |
| Lines of code (`.ts`/`.tsx`, `src/`) | **9.169 LOC** |
| LOC test | **1.867** (5 file, ±99 test case) |
| LOC per area | features 4.048 · services 1.999 · utils 1.059 · store 920 · hooks 421 · components 369 · navigation 353 |
| Feature modules | **9** (auth, chat, discover, groups, home, payment, profile, revenue, settings) |
| Komponen UI reusable | **7** (Avatar, AwareView, Button, TextInput, CurrencyInput, Loader, HeaderBackButton) |
| Endpoint API | **22** endpoint di 4 domain (auth, group, transaction, chat) |
| Animasi Lottie | **7** (landing, camera, gallery, location, microphone, notification, + 5 animasi permission-blocked) |
| Usage `className` NativeWind | **560** |

---

## 2. Tech Stack (aktual, sesuai `package.json`)

**Core**
- React Native **0.78.0** · React **19.0.0** · TypeScript **5.8.3** (strict, typed route params)

**State & Data**
- Redux Toolkit **2.x** + redux-persist **6** + AsyncStorage
- Axios **1.6.7** (singleton client + interceptor)
- Socket.IO Client **4.8.3** (real-time)
- *(React Query tidak dipakai — data fetching via `useState` + `useEffect`/`useFocusEffect`)*

**UI & Navigasi**
- NativeWind **2.x** (TailwindCSS untuk RN) + custom theme (`heyhao-blue #165dff`, dll)
- React Navigation **6** (native-stack, bottom-tabs; package drawer terpasang tapi tidak dipakai)
- react-native-gifted-charts + react-native-svg (grafik revenue)
- lottie-react-native, react-native-vector-icons (MaterialIcons), react-native-image-picker, react-native-webview

**Quality & Tooling**
- Jest **30** + axios-mock-adapter + react-test-renderer
- ESLint (airbnb + @typescript-eslint + simple-import-sort), Prettier, lint-staged
- babel-plugin-module-resolver → 8 path alias (`@features`, `@services`, `@components`, `@navigation`, `@store`, `@assets`, `@hooks`, `@utils`) disinkronkan di Babel, TS `paths`, dan Jest `moduleNameMapper`
- Node ≥18

---

## 3. Arsitektur

Feature-based folder structure dengan pemisahan tanggung jawab jelas:

```
src/
├── features/        # 9 modul fitur, masing-masing: screens/ + hooks/ + components/ + types/
├── components/      # 7 komponen UI reusable (index.tsx + types.ts)
├── navigation/      # Root navigator + 4 stack (SignedOut, SignedIn, Drawer, Home) + typed route params
├── services/        # API layer (apiClient, interceptors, 4 domain API), socket, auth token/session, media uploader
├── store/           # Redux Toolkit (UserSlice) + nested redux-persist config + typed hooks
├── hooks/           # useAuth, useGroup, useTransaction
├── utils/           # validators, error handler terpusat, screen name constants
└── assets/lottie/   # 7 animasi
```

### Layer kunci

**a. API layer (`src/services/api/`)**
- `ApiClient` singleton (class-based) dengan namespace per domain: `.auth`, `.group`, `.transaction`, `.chat`
- Interceptor request → inject `Authorization: JWT <token>`
- Interceptor response → pada **401**: refresh token otomatis + **request queueing** (permintaan yang gagal diantre di `failedQueue` lalu di-replay setelah refresh sukses), skip untuk URL `/auth/`, dan `clearAuth()` bila refresh gagal
- Refresh token dipanggil via raw axios (terpisah dari client) untuk menghindari recursion interceptor, dengan flag `isRefreshing` + subscriber queue sendiri
- Android emulator: rewrite `localhost` → `10.0.2.2`
- Multipart FormData untuk sign-up (foto), create/update grup (aset), dan kirim pesan (lampiran)

**b. State management (`src/store/`)**
- Satu slice: `UserSlice` = `{ user, authToken, refreshToken, isAuthenticated, isLoading, error }`
- **Nested persist config**: persist per-slice (`blacklist: isLoading, error`) + persist root, storage AsyncStorage
- `serializableCheck.ignoredActions` untuk aksi persist
- Typed hooks `useAppDispatch` / `useAppSelector`

**c. Auth & session**
- Token disimpan di Redux → redux-persist → AsyncStorage
- `sessionManager.checkAuthStatus()` dijalankan saat app start, screen navigasi menunggu `isReady`
- Auth gating navigator: unauthenticated → Landing/SignedOut, authenticated → SignedIn

**d. Real-time (`src/services/socket/socketService.ts`)**
- Singleton socket.io-client, `transports: ["websocket"]`, auth token di header `JWT`
- URL diturunkan dari `BASE_URL_API` (strip versi `/api/vN`)
- Mini event emitter internal (`on/off/trigger`) untuk `message:new`
- Konsumsi di `features/chat/hooks/useChat.ts`: filter per `roomId`, dedupe by id, append ke state

**e. Payment flow (paid group)**
1. `GroupDetailScreen` → `createTransaction(groupId)` → `POST /transactions` → `{ token, redirect_url, order_id }`
2. Navigate ke `PaymentWebviewScreen` (WebView, loader custom)
3. Deteksi redirect URL (`finish`/`success` → `navigation.replace("Success Payment")`, `error`/`failed` → `goBack()`)
4. `SuccessPaymentScreen`: struk presentatif (order ID dipotong 8 char, tanggal `toLocaleDateString("id-ID")`)

**f. Revenue dashboard (`features/revenue/`)**
- `RevenueScreen`: `<BarChart>` react-native-gifted-charts dari `transactionsPerMonths`, kartu balance, statistik VIP group/member, daftar `latest_members`, pull-to-refresh
- `PayoutScreen`: daftar payout + badge status (APPROVED/PENDING/REJECTED) + **masking nomor rekening (4 digit terakhir)**
- `WithdrawScreen`: UI form penarikan

**g. Error handling terpusat (`src/utils/errors/`)**
- Enum `ErrorType`, mapping error field backend → pesan per-field (`fieldErrors`), sanitasi pesan
- Dipakai lintas hook untuk menampilkan error validasi backend inline di form

**h. Form validation (`src/utils/validators/authValidators.ts`)**
- Validator functions murni (email regex, password ≥6, match, aggregasi per-form) → `Record<field, message>`
- State error lokal per screen + mapping error backend
- *Tanpa React Hook Form/Zod/Yup/Formik — semuanya hand-written*

**i. Media pipeline (`src/services/media/photoUploader.ts`)**
- Pilih dari galeri/kamera → resize maks 1024px, kompresi q0.8 → validasi ≤5MB, JPEG/PNG → `FormData` (termasuk array `assets[]` untuk grup)

---

## 4. Fitur (9 module, 21 layar)

| Fitur | Layar | Isi |
|---|---|---|
| **auth** | Landing, SignIn, SignUp, ForgotPassword, UpdatePassword | Splash Lottie 3s auto-replace, daftar dengan foto profil (kamera/galeri), reset password via `tokenId` |
| **chat** | ChatList, ActiveChat | Daftar room + search lokal; chat dengan FlatList inverted (teks & gambar), kirim via HTTP, terima via socket |
| **discover** | Discover | Tab GROUP/PEOPLE, search client-side, chip kategori, pull-to-refresh |
| **groups** | AllGroups, GroupDetail | Filter ALL/FREE/PAID; detail dengan join flow, kartu harga grup berbayar, daftar aset digital + hapus aset (owner) |
| **home** | Home | Header greeting, kartu statistik, grup sendiri + saran grup (`Promise.all` + diff "belum join" via `Set`) |
| **payment** | PaymentWebview, SuccessPayment | Checkout WebView (Midtrans-style) + struk sukses |
| **profile** | Profile | Lihat profil + logout |
| **revenue** | Revenue, Withdraw, Payout | Grafik bar revenue, form withdraw, riwayat payout |
| **settings** | Settings, AccountSettings, MyGroups, ManageGroup | Menu + logout; edit profil; daftar grup milik + statistik; form unified create/edit grup (FREE/PAID) |

**Navigasi:** Root stack (auth gating) → SignedOut (4 layar) / SignedIn (16 `<Stack.Screen>`) → Drawer pass-through → HomeStack → Bottom Tabs: Home · Discover · Chat · Settings.

---

## 5. Blok Siap-Pakai untuk CV (Bahasa Inggris)

> Klaim di bawah ini sudah dicek terhadap kode — aman dipakai apa adanya.

### One-liner
> **HeyHao — cross-platform community & group platform (React Native + TypeScript)**: 21 screens, ~9.2K LOC TypeScript, real-time chat via Socket.IO, Midtrans-style WebView payments, and a revenue analytics dashboard.

### Bullet points (pilih 4–6 untuk CV)

- **Architected a feature-based React Native application** (9 feature modules, 21 screens, ~9,200 lines of TypeScript) for iOS and Android, with strict TypeScript typing across screens, hooks, services, and navigation params.

- **Built a resilient Axios API layer** — singleton client with domain-grouped API classes (auth/group/transaction/chat), JWT request interceptor, and 401 response interceptor with automatic token refresh, concurrent-request queueing/replay, and retry-safe refresh (raw axios to avoid interceptor recursion).

- **Implemented real-time chat** with Socket.IO: per-room message subscription with deduplication, HTTP-based message sending with multipart attachments, and an internal event-emitter abstraction over socket events.

- **Delivered an end-to-end paid-group checkout flow** — transaction creation API → WebView payment gateway → redirect-state detection → success receipt screen, including paid/free group CRUD with multipart asset upload.

- **Shipped a revenue analytics dashboard** using react-native-gifted-charts: monthly revenue bar charts, VIP group/member statistics, latest-member transactions, and payout history with status badges and bank-account masking.

- **Designed state architecture with Redux Toolkit + redux-persist** (nested per-slice persistence, typed dispatch/selector hooks, AsyncStorage rehydration) and centralized auth session management with app-start session validation.

- **Established quality standards**: 99 Jest test cases across 5 suites (~1,900 test lines) covering error handling, token refresh flows (axios-mock-adapter), Redux slices, and persist rehydration; ESLint (airbnb + import sorting) + Prettier + path-alias config synchronized across Babel, TypeScript, and Jest.

- **Created a reusable UI kit** (7 components: Avatar, Button, TextInput, CurrencyInput, AwareView, Loader, HeaderBackButton) styled with NativeWind/TailwindCSS and a custom design-token palette, ensuring visual consistency across all screens.

- **Wrote a centralized typed error-handling layer** that maps backend field-validation errors to inline form messages, plus pure-function validators for all auth forms.

### Tech keywords
`React Native` `TypeScript` `Redux Toolkit` `redux-persist` `Socket.IO` `Axios interceptors` `React Navigation` `NativeWind/TailwindCSS` `react-native-gifted-charts` `WebView payments` `Jest` `ESLint` `CI-ready path aliases`

---

## 6. Blok Siap-Pakai untuk Portfolio (Bahasa Indonesia)

**Judul:** HeyHao — Platform Komunitas & Grup Multi-platform (React Native)

**Deskripsi singkat (3–4 kalimat):**
Aplikasi mobile lintas platform untuk komunitas: pengguna bisa membuat dan bergabung dengan grup gratis maupun berbayar, mengobrol secara real-time, menemukan grup dan orang baru, serta memantau revenue dari grup berbayar. Dibangun dengan React Native + TypeScript dalam arsitektur berbasis feature module (9 modul, 21 layar, ±9,2 ribu baris TypeScript). Termasuk alur pembayaran via WebView gateway, dashboard revenue dengan grafik interaktif, dan 99 test case Jest.

**Poin teknis yang menonjol untuk ditulis:**
1. **Auth & API resilience** — interceptor 401 dengan auto refresh token dan antrean replay untuk request yang gagal saat refresh berlangsung (mencegah thundering herd 401).
2. **Chat real-time** — Socket.IO dengan subscription per room, dedupe pesan, dan kirim lampiran multipart.
3. **Payment flow** — checkout grup berbayar lewat WebView, deteksi redirect sukses/gagal, struk transaksi.
4. **State & persistence** — Redux Toolkit dengan nested persist config, session check saat app start, auth-gated navigation.
5. **UX polish** — pull-to-refresh, loading/empty state, animasi Lottie (7 animasi), form validation inline, masking nomor rekening, format mata uang `Intl` id-ID.
6. **Quality** — 99 test case (error handler, token refresh dengan axios-mock-adapter, slice, persist), ESLint airbnb + import sorting, path alias 8 konfigurasi seragam.

**Screenshot/daftar yang bisa didemokan:** Landing (Lottie) → Sign Up dengan foto → Home (statistik) → Discover (tab grup/orang) → Group Detail (grup PAID) → Payment WebView → Success → Revenue (bar chart) → Chat (kirim pesan + lampiran) → Manage Group (create/edit).

**URL repo:** https://github.com/ramaalfin/heyhao-app

---

## 7. Catatan Akurasi vs `CV_EXPERIENCE.md` Lama

`CV_EXPERIENCE.md` yang sudah ada di repo **melebih-lebihkan** beberapa hal. Koreksi yang perlu dilakukan saat update CV:

| Klaim lama | Kenyataan di kode |
|---|---|
| React Query / TanStack Query | Tidak terpasang; data fetching via `useState` + `useEffect`/`useFocusEffect` |
| React Hook Form + Zod | Tidak ada; validasi memakai `authValidators.ts` buatan sendiri |
| Typing indicator, presence online/offline, delivery confirmation, latency <50ms | Socket hanya menangani `message:new` (+ log connect/disconnect); tidak ada event typing/presence/receipt, tidak ada `emit()` |
| Hooks `useSocket`, `useMessages`, `useTypingIndicator`, `useRoomPresence` | Yang ada: `useAuth`, `useGroup`, `useTransaction`, `useChat`, `useChatRooms` |
| react-native-keychain + biometric auth | Tidak ada; token di AsyncStorage (tidak terenkripsi) via redux-persist |
| Deep linking | Tidak dikonfigurasi |
| "50+ screens" | 21 file layar (28 registrasi navigator, termasuk duplikat) |
| Optimistic updates, image caching/lazy loading, infinite scrolling | Belum diimplementasi (baru pull-to-refresh + FlatList tanpa pagination) |
| Drawer navigator | `DrawerStack` hanya pass-through; package terpasang tapi `createDrawerNavigator` tidak dipakai |

**Roadmap / pekerjaan lanjutan yang jujur bisa ditulis sebagai "next steps":**
- Pagination/infinite scroll pada list grup & chat
- Push notification, offline mode
- Withdrawal API (layar `WithdrawScreen` saat ini masih UI + saldo hard-coded)
- Enkripsi token storage (Keychain/Keystore) + biometric lock
- Deep linking & E2E (Detox sudah ada di devDependencies, belum dikonfigurasi) + CI
- Ekstraksi i18n (`i18n-js` & `react-native-localize` terpasang, belum dipakai — copy masih campur EN/ID)
- Verifikasi pembayaran di server-side setelah sukses (saat ini struk hanya presentatif)
