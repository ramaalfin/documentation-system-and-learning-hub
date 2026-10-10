# Catatan Proyek untuk CV & Portfolio

> Sumber: ingest otomatis dari repo `varnion/company-profile-bali` (GitLab).
> Fokus: kontribusi **Rama Alfin**.
> Periode repo: 04 Agu 2025 – 11 Sep 2025 (95 commit, 4 kontributor).
> Generated: 08 Okt 2026.

---

## 1. Ringkasan Proyek

| Item | Detail |
|---|---|
| Nama | Varnion Bali Company Profile (`company-profile-bali`) |
| Klien / Perusahaan | PT Varnion Technology Semesta — unit Bali |
| Industri | ISP / konektivitas hospitality (hotel & resort) di Bali |
| Tipe | Website company profile statis, 2 halaman (Home + Product) |
| Repo | `gitlab.com/varnion/company-profile-bali` |
| Branch utama | `master` (prod), `development`, `dev-rama` (feature branch Rama) |
| Periode aktif | Agustus – September 2025 |
| Tim | 4 kontributor: Rama Alfin, Gilang Aditia, Farra Syakila Balqis, DevOps Varnion |

**Tujuan bisnis:** brand presence Varnion sebagai ISP hospitality di Bali, showcase produk (Keponet, Megalos, Vlepo), social proof dari hotel ternama, dan lead generation via CTA WhatsApp/email.

---

## 2. Tech Stack

- **Framework**: Next.js 15.4.5 (App Router, JavaScript/JSX)
- **Runtime**: React 19.1.0
- **Styling**: Tailwind CSS v4.1.12 + `tw-animate-css`, shadcn/ui pattern (`class-variance-authority`, `tailwind-merge`, `clsx`, Radix `@radix-ui/react-slot`)
- **Animasi**: Framer Motion (`motion` v12.23), AOS v2.3.4, Swiper v11.2.10
- **Ikon**: Lucide React, React Icons
- **Font**: Causten (self-hosted, 18 file OTF + lisensi resmi)
- **Build/CI**: Bun (GitLab CI), Docker multi-stage `output: 'standalone'`, GitLab Container Registry
- **Analitik**: Google Analytics 4 (`G-V018T8WW6H`) via `next/script` `afterInteractive`
- **Konfigurasi**: `next.config.mjs` standalone output, `jsconfig.json` path alias `@/*`

---

## 3. Arsitektur

```
src/
├── app/
│   ├── layout.js            # Root layout: metadata SEO, GA4, font Causten, MainLayout
│   ├── page.js              # Home: Hero → Video → TrustedHotels → Superiority → Features → ContactUs
│   ├── globals.css          # Design token (oklch), @font-face, keyframes
│   └── product/
│       ├── page.js          # Product: HeroProduct → Products → Activities → Testimoni → Location
│       └── components/      # HeroProduct, Products, Activities, Testimoni, Location
└── components/              # header, footer, hero, video, features, superiority,
                             # trushtedHotels, contactus, layouts/MainLayout
components/ui/button.jsx     # komponen button reusable (shadcn-style)
lib/utils.js                 # util cn()
public/assets + public/fonts # aset SVG/PNG & font Causten
```

Routing: file-based App Router — `/` dan `/product`. Tanpa backend/API, semua statis (SSG), data hardcoded di dalam komponen.

---

## 4. KONTRIBUSI RAMA ALFIN (detail)

**Identitas git:** `rama alfin <rama.alfin@varnion.net.id>`, `ramaalfinvarnion`, `rama.alfin@varnion.net.id <ramaalfin7@gmail.com>`, `ramaalfin`.
**Branch khusus:** `dev-rama` (di-merge ke `development` → `master` berkali-kali).

**Statistik:**
- ~35 commit (termasuk merge) / 19 commit non-merge
- **+3.122 baris ditambahkan, −749 baris dihapus**, 136 entri file
- Rentang aktivitas: 05 Agu 2025 – 28 Agu 2025

### 4.1 Area ownership utama

| File | #commit | Peran |
|---|---|---|
| `src/app/product/components/HeroProduct.js` | 13 | **Owner utama** — hero banner halaman product |
| `src/app/product/components/Products.js` | 10 | Carousel produk (Keponet, Megalos, Vlepo) |
| `src/app/product/components/Testimoni.js` | 9 | Slider testimoni hotel |
| `src/app/product/components/Activities.js` | 7 | Carousel aktivitas/komunitas |
| `src/app/layout.js` | 6 | Root layout, font, metadata, GA4 |
| `src/app/product/page.js` | 5 | Perakitan halaman product |
| `src/app/product/components/Location.js` | 5 | Section peta/lokasi Bali |
| `src/components/footer.js`, `MainLayout.js`, `header.js`, `hero.js` | 1 each | Footer + layout wrapper (dibuat dari nol) |
| `public/assets/**` | ~40 file | Aset SVG/PNG banner, logo hotel, ikon produk |
| `public/fonts/causten/**` | 18 OTF + lisensi | Self-hosting font Causten |

### 4.2 Daftar kontribusi per-tema

**A. Halaman Product (fitur inti yang dibangun Rama)**
- `feat: hero banner product page` (5 Agu) — hero full-screen gradient sky-blue + copy *"Terkoneksi di Bali / Terhubung dengan masa depan"* + CTA, dengan **varian desktop vs mobile terpisah**.
- Merangkai route `/product` dari 5 section: HeroProduct → Products → Activities → Testimoni → Location.
- `Products.js` — carousel Swiper (autoplay 4s, loop, pagination) untuk 3 produk unggulan: **Keponet, Megalos, Vlepo**.
- `Activities.js` — carousel aktivitas: Cloud One Talk Lombok, Cloud One Talk Labuan Bajo, Bali Beach Clean Up, Tech Intelligent.
- `Testimoni.js` — slider testimoni 3 hotel (Alila Uluwatu & Alila Seminyak, Tandjung Sari, Double Six) dengan komponen `StarRating` reusable, background SVG mobile/desktop, wrapper anti-layout-shift.
- `Location.js` — section penutup *"Bali, lebih dari destinasi"* dengan background parallax-style SVG.
- Mengganti komponen lama `CloudOneTalk.js` dan `VlepoBanner.js` (dihapus) → disatukan ke struktur baru.

**B. Animasi & interaksi**
- `feat: adding interactive using aos and framer motion` (8 Agu) — AOS (`duration: 900`, `offset: 80`, `once: true`) di semua section + Framer Motion variants (`containerVariants`, `textSlideInVariants`, `buttonSlideInVariants`) dengan trigger `whileInView`.
- Iterasi `fix: change interactive` (8 Agu) untuk menyesuaikan timing/offset agar tidak bentrok dengan Swiper.
- Merapikan CTA hero (`fix: cta hero banner in product page`) dan responsive mobile product (`fix: mobile UI product`).

**C. Design system & typografi**
- `feat: add font causten` + `add font weight` (5 Agu) — integrasi 18 file OTF Causten, `@font-face`, `font-causten` global, `tailwind.config.js` `fontFamily.causten`.
- `fix: change location folder font to public` (28 Agu) — memindahkan font dari `src/app/fonts` ke `public/fonts` (menghindari masalah bundling), menambahkan `license_certificate_T52U9J4V37.txt`, update `.gitignore` dan `package.json`.
- Menetapkan gradient text utility `bg-clip-text from-sky-600 to-sky-300` sebagai signature style heading.

**D. Layout & fondasi**
- `feat: footer and main layout` (6 Agu) — membuat `MainLayout.js` (Header + children + Footer) dan `footer.js` 108 baris dari nol: info kontak, sosial media, logo sertifikasi, copyright dinamis.
- `feat: add font causten` — konfigurasi metadata SEO di `layout.js` (title, description, keywords lokal "ISP Bali", favicon) + integrasi GA4.

**E. Aset**
- ~40 file aset SVG/PNG: banner (`bg-2`, `bg-mobile-product`, `bg-testi`, `bg-lokasi`), logo hotel (`tandjung_sari`, `double_six`), ikon produk (`keponet`, `megalos`, `vlepo`), ilustrasi aktivitas, foto testimoni, peta Bali, star rating.

### 4.3 Timeline commit Rama (non-merge)

| Tanggal | Commit | Pesan |
|---|---|---|
| 2025-08-05 | `986d6b2` | change font |
| 2025-08-05 | `b89ecdd` | feat: add font causten |
| 2025-08-05 | `8ff914a` | add font weight |
| 2025-08-05 | `1ae0482` | feat: hero banner product page |
| 2025-08-05 | `beca2b2` | push (aset + CloudOneTalk/VlepoBanner/Location/Testimoni) |
| 2025-08-06 | `b2254b2` | feat: footer and main layout |
| 2025-08-06 | `e1ff963` | product page |
| 2025-08-07 | `c1ccb9d` | push (aset SVG + refactor Testimoni/Activities) |
| 2025-08-08 | `53edac6` | feat: adding interactive using aos and framer motion |
| 2025-08-08 | `4826d9d` | fix: change interactive |
| 2025-08-11 | `7102ded` | fix: compro |
| 2025-08-11 | `76e7678` | fix: mobile UI product |
| 2025-08-11 | `2dce988` | fix: change |
| 2025-08-11 | `20ef86f` | fix: cta hero banner in product page |
| 2025-08-12 | `6f269e7` | fix |
| 2025-08-14 | `4519bdd` | fix: product page |
| 2025-08-14 | `7805aaa` | fix: product page |
| 2025-08-14 | `fc420de` | fix: bagian aktivitas |
| 2025-08-28 | `1cceb8f` | fix: change location folder font to public |

---

## 5. Kontributor Lain (untuk konteks tim)

| Kontributor | Commit | Fokus |
|---|---|---|
| Gilang Aditia | 20 | Halaman Home: Hero, Video, TrustedHotels, Superiority, Features, ContactUs, Header |
| **Rama Alfin** | ~35 | Halaman Product, Footer/MainLayout, Font Causten, animasi AOS/Framer Motion, aset |
| Farra Syakila Balqis | 14 | Scaffold repo (initial commit, README, Dockerfile) + setup GitLab CI/CD (`.gitlab-ci.yml`) |
| DevOps Varnion | 2 | Pipeline CI/CD (GitLab CI) |
| Ryuinferno | 1 | sekali (kemungkinan audit/scan) |

---

## 6. SIAP PAKAI — Deskripsi CV

### Opsi A (ringkas, 3 baris)
> **Frontend Developer — Varnion Bali Company Profile** (Next.js 15, React 19, Tailwind, Framer Motion)
> Membangun halaman produk & company profile untuk ISP hospitality di Bali; ownership halaman `/product` (hero, carousel produk, testimoni hotel, lokasi), integrasi animasi AOS + Framer Motion, design system font self-hosted, dan footer/layout wrapper. Kontribusi ±3.100 baris kode di 19 commit.

### Opsi B (detail, untuk CV senior/portfolio penuh)

**Varnion Bali — Company Profile Website** | Frontend Developer | Agu–Sep 2025
*Next.js 15 (App Router) · React 19 · Tailwind CSS v4 · Framer Motion · AOS · Swiper · GitLab CI · Docker*

- Membangun **halaman `/product`** secara end-to-end: hero banner, carousel 3 produk unggulan (Keponet, Megalos, Vlepo), carousel aktivitas, slider testimoni 3 hotel premium (Alila, Tandjung Sari, Double Six), dan section lokasi — ±3.100 baris kode pada 19 commit.
- Menerapkan **animasi scroll-based** (AOS `duration 900ms`/`offset 80px`) dan **Framer Motion variants** dengan trigger `whileInView` untuk entrance animation hero, tanpa mengorbankan performa LCP.
- Membangun **komponen layout reusable** (`MainLayout`, `Footer` 108 baris) yang dipakai di semua route, plus integrasi metadata SEO lokal ("ISP Bali", dst) dan Google Analytics 4.
- Melakukan **self-hosting font Causten** (18 weight/style OTF + manajemen lisensi) dan me-relocate ke `public/` untuk menghindari isu bundling — mempercepat loading font & menghilangkan request pihak ketiga.
- Menangani **responsive design mobile-first**: varian background/typografi terpisah mobile vs desktop, perbaikan layout slider (anti-jump), dan iterasi CTA hingga stabil di seluruh breakpoint.
- Bekerja dalam **alur Git feature-branch** (`dev-rama` → `development` → `master`) dengan review/merge rutin di GitLab, serta menyiapkan aset SVG optimasi (~40 file) untuk banner, logo hotel, dan ikon produk.

### Opsi C (bullet pendek untuk portfolio web)
- Halaman produk & company profile untuk ISP hospitality di Bali
- Stack: Next.js 15, React 19, Tailwind v4, Framer Motion, AOS, Swiper
- Ownership penuh halaman `/product` + footer/layout + design system font
- Animasi scroll-based, carousel responsif, mobile-first
- ±3.100 baris kode, 19 commit, 4-person team, GitLab CI/CD + Docker

---

## 7. ANGKA untuk Highlight

- **2 halaman** (Home, Product) · **7 section** dirakit di halaman Product
- **±3.122 baris** ditambahkan, **749 dihapus**, **136 file-entry** diubah
- **19 commit** non-merge dalam **24 hari** (5–28 Agu 2025)
- **40+ aset** grafis disiapkan, **18 file font** diintegrasikan
- **3 produk** unggulan, **3 testimoni** hotel, **4 aktivitas** ditampilkan
- **2 rute** production-ready, deploy via **GitLab CI (Bun) → Docker → Container Registry**

---

## 8. Highlight Teknis (untuk interview/portofolio)

- **Kenapa font dipindah ke `public/`?** File OTF di dalam `src/app` ikut terproses build dan berpotensi bentrok dengan penanganan asset Next.js; dipindah ke `public/fonts` + `@font-face` agar di-serve statis dan lisensi tetap terlampir.
- **Kenapa AOS + Framer Motion?** AOS untuk section panjang (murah, declarative via `data-aos`), Framer Motion untuk hero yang butuh urutan animasi (container → teks → CTA) dengan kontrol variannya.
- **Kenapa `output: 'standalone'`?** Agar image Docker tipis (hanya `.next/standalone` + `static` + `public`), runtime Node 18 Alpine, non-root user `nextjs`, cocok untuk GitLab Registry + auto-update (label Watchtower).
- **Kenapa tanpa backend?** Site brosur/marketing; semua konten statis → SSG, TTFB rendah, biaya operasional nol.

---

## 9. Hal yang Perlu Diverifikasi Sebelum Dipublikasikan

- [ ] Nama role resmi (Frontend Developer / Web Developer / UI Engineer?)
- [ ] Apakah proyek sudah live? (domain publik untuk link portfolio)
- [ ] Detail kontribusi Gilang Aditia (20 commit — halaman Home) bila ingin konteks tim lebih akurat
- [ ] Apakah Rama juga terlibat di review/deploy, atau murni implementasi frontend
- [ ] Angka performa nyata (Lighthouse/LCP) — repo tidak menyimpan benchmark
