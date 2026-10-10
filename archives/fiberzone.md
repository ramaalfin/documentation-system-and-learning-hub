# Fiberzone Website (Varnion) — Bahan CV & Portfolio: Rama Alfin

> Sumber: analisis repo `gitlab.com/varnion/nexus/fiberzone/fe-website` (branch `rama-dev`), commit 2025-07-22 → 2026-04-02.
> Identitas git: `ramaalfinvarnion <rama.alfin@varnion.net.id>`, `ramaalfin <ramaalfin7@gmail.com>`, `rama alfin`.

---

## 1. Ringkasan Proyek

**Fiberzone** — website resmi ISP (internet service provider) milik Varnion: katalog paket internet, cek coverage area, checkout/berlangganan online (alamat → paket → order → pembayaran → status), OCR KTP/NPWP, blog, promo, dan download app. Dibangun sebagai aplikasi Next.js yang di-deploy via Docker ke Kubernetes (GitLab CI).

| | |
|---|---|
| **Peran** | Frontend Engineer — kontributor utama / lead alur langganan & checkout |
| **Timeline** | Jul 2025 – Apr 2026 (± 9 bulan aktif) |
| **Stack** | Next.js 15 (App/Pages hybrid, SSR), React 19, Tailwind CSS, Material Tailwind + shadcn/Radix UI, Zustand, Axios, GSAP + Framer Motion, Leaflet/React-Leaflet, Tesseract.js (OCR), CryptoJS, reCAPTCHA v3, Swiper, react-toastify |
| **Metode kerja** | Trunk `development` + personal branch `rama-dev` / `dev-rama-*`, review & merge via GitLab MR, kolaborasi dengan ~10 engineer lain (backend, DevOps, designer) |
| **Repo** | 654 commit total · 572 commit non-merge |

---

## 2. Angka Kontribusi (bisa langsung dipakai di CV)

- **307 commit non-merge (54% dari seluruh commit non-merge repo)** — kontributor dengan commit terbanyak.
- **+48.144 / −29.890 baris kode** di seluruh repo (termasuk aset).
- **81 dari 189 file source inti (43%)** — author *primer* (kontributor dengan commit terbanyak) untuk file tersebut, mencakup seluruh lapisan: `pages/`, `components/`, `utils/services`, `utils/store`, `utils/hooks`, dan `middleware.js`.
- **135 file source** disentuh/di-author (di luar ~1.900 aset `public/`): 57 file `components/`, 34 `utils/`, 30 `pages/`, plus config root.
- **307 commit**: 202 commit perbaikan bug (`fix`) dan 51 commit fitur baru (`feat`).
- Author utama untuk **seluruh halaman alur berlangganan, auth/OTP, maintenance, download, legal**, serta **service layer & store** inti.

Konteks tim (bukti "banyak author"): 20+ identitas git aktif — Habib Mahaasin, Rifdo Shah, Gilang Aditia, Zidhaan, Farra Syakila, Fadela Numah, DevOps/Ryuinferno (CI-CD & Docker), dll. Rama fokus di domain **flow langganan/checkout, coverage, OCR, security, dan performance**.

---

## 3. Kontribusi Utama per Domain

### A. Alur Berlangganan & Checkout (end-to-end)
- Membangun/menggarap seluruh journey **`/berlangganan`**: entry → cek alamat/coverage → pilih paket → order → pembayaran → **status order & status payment** → invoice (`pages/berlangganan/*`, `components/Layouts/subscribeLayout/*`).
- **Order & payment integration**: order summary, order detail, integrasi endpoint order/payment, penanganan status **202 & 422 saat checkout**, alur *bypass payment* & **promo 0 rupiah** (redirect langsung ke order detail).
- **Promo engine front-end**: check promo, nominal potongan, promo **BOGO** (label kondisional *buy-one-get-one*), param baru di endpoint check promo, perhitungan sub-total/total/discount price di detail order.
- **CRUD alamat instalasi**: create/edit/delete customer installation address, alamat berdasarkan **ODP**, alamat multiple homepass, validasi wajib cek homepass sebelum simpan alamat, auto-check homepass setelah pilih, floor/nomor rumah, kode pos terformat.
- Field compliance bisnis: **`is_pph` / `pph_status` (mandatory–optional)**, `is_deleteable` pada address list, parameter `installation_address_id`, add-on item & delete item.
- Bug-fixing intensif (**±96 commit** menyentuh address/invoice/payment/promo/order/coverage/home, dari total 202 commit `fix`) pada address form, invoice, payment status, pagination, dan home page.

### B. Coverage & Peta (geospasial)
- **`useCheckCoverage.js` (275 baris)**: cek coverage berdasarkan lat/lng, radius area, `multiple_projects`, `single_result`, dedup via ref (`isCheckingRef`, `lastCheckedLocationRef`) untuk mencegah race condition & double API call.
- Integrasi **Leaflet/react-leaflet**: pemilihan lokasi, marker titik lokasi, komponen alamat (`leafletComponent.js`, `yourLocation.js`).
- Normalisasi data wilayah: provinsi/kota/kecamatan/kelurahan, latitude/longitude, format kode pos, state/city/district/subdistrict saat check coverage.

### C. OCR Dokumen (KTP & NPWP)
- **OCR client-side dengan Tesseract.js** untuk KTP & NPWP (`useOcrKtp.js`, `useOcrNpwp.js`) dengan **ekstraksi field otomatis** (`extract-ktp-fields.js`, `extract-npwp-fields.js`) → auto-fill form alamat & identitas.
- **Kompresi gambar ke JPEG ≤ 2 MB** sebelum OCR/upload (`image-compress.js`) + validasi tipe file & ukuran, UI loading toast progresif (loading → kompres → OCR).
- Komponen upload: `OcrKtpInput`, `OcrNpwpInput`, `IdentityInput`, `NPWPInput`, `useIdentityUpload`, `useNpwpUpload`, termasuk perbaikan bug upload (nomor identitas, tipe identitas sebagai parameter NPWP, preview UI, clearing PDF validation).

### D. Auth & Security
- **Enkripsi access & refresh token dengan CryptoJS AES** (`utils/crypto.js`) + helper cookie terenkripsi (`utils/secureCookies.js`) dan rotasi **refresh token** (`refreshToken.js`).
- **Route protection di `middleware.js`**: guard path berlangganan berbasis cookie, redirect New User ke flow buat alamat, cleanup cookie.
- **reCAPTCHA v3** (`ReCaptchaProvider`) di login & register, payload `type` pada login, **regex validasi full name** di register.
- Flow account recovery lengkap: **forgot password → verify OTP → reset password** (`pages/forgot-password`, `verify-otp`, `reset-password` + layout & store terkait).
- Axios interceptor (`axiosInterceptor.js`, 101 baris) untuk attach token & penanganan error auth terpusat.

### E. Resilience & Error Handling (2026)
- **Retry dengan exponential backoff** (maks 2 percobaan), **timeout 30 detik**, `validateStatus` dikonfigurasi di seluruh instance Axios.
- Semua service function **fail-safe** (return array kosong, validasi tipe response) agar UI tidak crash saat API down.
- Pesan error ramah **bahasa Indonesia** + error logging komprehensif untuk API & network failure.
- Null-safety pada banner/blog/response kosong (`handle null for blog`, null checks + key props).

### F. Performance & Modernisasi
- **Upgrade Next.js 14.2.35 → 15.2.3 dan React 18 → 19** (termasuk adaptasi `router.events` yang dihapus di Next 15).
- **Image optimization**: format AVIF/WebP, device sizes, responsive `sizes`, lazy loading banner/blog, `priority` untuk konten above-the-fold.
- Optimasi bundle: **SWC minification**, pemindahan import Swiper CSS ke komponen spesifik, defer Google Analytics (`afterInteractive`), font **preconnect/preload** di `_document.js`.
- **Migrasi package manager** berkali-kali sesuai kebutuhan tim: npm → pnpm → bun → npm (`bun.lock`, `pnpm-lock.yaml`, `package-lock.json`), plus penyesuaian `next.config.js`.

### G. Maintenance Mode (Zero-downtime)
- **Maintenance mode berbasis env var** `MAINTENANCE_MODE=true` di `middleware.js`: DevOps cukup set env + restart, **tanpa rebuild**; bypass path statis (`/_next`, favicon, robots, sitemap), redirect ke `/maintenance` (halaman **612 baris**, `pages/maintenance/index.jsx`), dan blokir akses `/maintenance` saat mode normal.

### H. Analytics, Banner & Konten
- **Microsoft Clarity** di `pages/_document.js` (setup + perbaikan project id).
- **Banner integration via Nexus Admin endpoint** + fitur **redirect & click tracking banner** untuk menaikkan jumlah views (instrumentasi klik → service `api.js`).
- **Blog section**: integrasi endpoint blog (migrasi base URL dari nexus admin), limit 3 item, thumbnail handling.
- Halaman **Download** dengan animasi scroll GSAP (`FrameScrollGSAP`, `FadeInCta`, `FeatureTextOverlay` desktop & mobile), halaman **legal** (privacy policy & terms & conditions), footer & navbar, home section (product V2, ads, FAQ, services, promote, contact).

### I. Kualitas Kode & Fondasi Repo
- Setup **ESLint + Prettier** (`.eslintrc.json`, `.prettierrc.json`, `eslint-config-prettier`, `eslint-plugin-prettier`) dan `.vscode/settings.json`.
- Kontribusi pada `package.json`, `next.config.js`, `tailwind.config.js`, `components.json`, `.gitignore`.
- Bekerja dalam alur **GitLab MR** (`rama-dev` → `development`), dokumentasi internal (`DOCUMENTATION.md`).

---

## 4. Arsitektur yang Disentuh

```
utils/services/   → API layer: api.js (655 baris), authApiV2, addressApiV2,
                    oderApi, promoApi, blogsApi, appSettingApi
utils/store/      → Zustand: address-storev2 (815), auth-store-v2 (307),
                    order/payment/product/promo/transaction/user store
utils/hooks/      → useCheckCoverage, useOcrKtp, useOcrNpwp, useIdentityUpload,
                    useNpwpUpload, useMapping, useDebounce
components/       → Layouts/subscribeLayout (14 file), Fragments/Form (OCR & alamat),
                    ui (shadcn), HomeSection, Download, Provider/reCAPTCHA
pages/            → berlangganan, form-berlangganan, auth (forgot/reset/otp),
                    download, maintenance, legal, index
middleware.js     → maintenance gate + route protection
```

---

## 5. Poin siap-pakai untuk CV

**Versi Bahasa Indonesia (ringkas):**

- Frontend Engineer **Fiberzone (Varnion)** — website ISP berbasis **Next.js 15/React 19**, dikembangkan bersama tim 10+ engineer (2025–2026).
- **Kontributor utama (307 commit, 54% dari total repo; 81 dari 189 file inti)** pada alur langganan online end-to-end: cek coverage, pemilihan paket, checkout, promo (BOGO/promo 0), pembayaran, invoice, hingga status order.
- Membangun fitur **OCR KTP/NPWP client-side (Tesseract.js)** dengan ekstraksi field otomatis, kompresi gambar, dan auto-fill form — mempercepat onboarding pelanggan.
- Menerapkan **keamanan token terenkripsi (AES/CryptoJS), route protection via Next.js middleware, reCAPTCHA v3**, serta flow lupa password/OTP.
- Meningkatkan performa: **upgrade Next 14→15 & React 18→19**, optimasi gambar AVIF/WebP, lazy loading, defer analytics, dan reduksi bundle.
- Menambahkan **resilience layer** (timeout 30s, retry exponential backoff, fallback aman) sehingga UI tetap stabil saat API bermasalah.
- Menghadirkan **maintenance mode zero-rebuild** via environment variable di middleware (DevOps tinggal set env).

**Versi English (portfolio / LinkedIn):**

- Frontend Engineer on **Fiberzone**, a production ISP platform (Next.js 15, React 19, Zustand, Tailwind) built collaboratively with a 10+ engineer team.
- **Top contributor: 307 non-merge commits (54% of the repo) and primary author of 81/189 core source files.**
- Owned the end-to-end **online subscription & checkout flow**: coverage check, package selection, ordering, promo engine (BOGO, Rp0 promo, discount computation), payment, invoice, and order status.
- Shipped **client-side OCR for KTP/NPWP** (Tesseract.js) with automatic field extraction, image compression, and form auto-fill to speed up customer onboarding.
- Hardened security: **AES-encrypted tokens, middleware-based route protection, reCAPTCHA v3**, and full forgot-password/OTP recovery flow.
- Drove performance work: **Next.js 14→15 / React 18→19 migration**, AVIF/WebP image optimization, lazy loading, deferred analytics, bundle reduction.
- Built **network resilience** (30s timeouts, exponential backoff retry, graceful fallbacks) and a **zero-rebuild maintenance mode** toggled by environment variable.

---

## 6. Narasi Portfolio (paragraf singkat)

> Pada proyek Fiberzone (Varnion) saya bekerja sebagai Frontend Engineer di tengah tim yang terdiri dari lebih dari 10 kontributor. Saya menjadi kontributor dengan commit terbanyak (307 commit, 54% dari total) dan author primer untuk 43% file source inti. Fokus utama saya adalah **alur berlangganan end-to-end** — mulai dari cek coverage area berbasis peta, pemilihan paket, checkout, promo (termasuk BOGO dan promo Rp0), pembayaran, hingga status order dan invoice — serta **modul OCR KTP/NPWP** berbasis Tesseract.js yang melakukan kompresi gambar dan ekstraksi field otomatis untuk mempercepat pengisian formulir pelanggan. Di sisi keamanan saya mengimplementasikan enkripsi token dengan AES, route protection melalui Next.js middleware, reCAPTCHA v3, dan flow lupa password/OTP. Saya juga menangani **upgrade Next.js 14→15 & React 18→19**, optimasi gambar AVIF/WebP dan bundle, lapisan resilience API (timeout, retry exponential backoff, fallback), serta **maintenance mode tanpa rebuild** yang dikontrol lewat environment variable — sehingga tim DevOps dapat mengaktifkan mode maintenance cukup dengan merestart server.

---

## 7. Bukti / referensi cepat (commit penting)

| Tanggal | Commit | Topik |
|---|---|---|
| 2025-10-16 | `cc4bfe8` / `b3c9dd5` | Enkripsi access & refresh token (CryptoJS) |
| 2025-11-14 | `5c33d35` | reCAPTCHA v3 di login/register |
| 2025-11-10 | `906119c`, `a850569` | Forgot password page & flow |
| 2025-10-03 → 10-08 | `3350d1f`, `1e3aa79`, `9d890e9` | Order, order summary, order detail |
| 2025-12-12 | `6956313` | Promo 0 & redirect bypass payment |
| 2026-01-26 | `fec78bb`, `49d380b` | Banner integration + click/redirect tracking |
| 2026-03-05 | `3db0543` | Maintenance mode (middleware + halaman 612 baris) |
| 2026-03-27 | `faf5a98` | Upgrade Next 15 / React 19 + optimasi performa |
| 2026-04-02 | `0dff66c` | Resilience: timeout, retry backoff, error handling |
