---
title: "SGDS: Anatomi Design System & Blueprint untuk Freelance"
type: analysis
created: 2026-11-26
updated: 2026-11-26
tags: [design-system, sgds, dokumentasi, nuxt-docs, freelance, ui-kit]
sources: [https://www.designsystem.tech.gov.sg/]
related: [../projects/freelance-design-system.md, ../career/ekosistem-freelance.md, ../projects/web-katalog.md]
status: active
priority: high
---

# SGDS: Anatomi Design System & Blueprint untuk Freelance

Analisis mendalam [Singapore Government Design System (SGDS) v3](https://www.designsystem.tech.gov.sg/) — dieksplorasi langsung dari websitenya pada 2026-11-26 — untuk dijadikan cetak biru membangun dokumentasi design system bagi proyek-proyek freelance (web/aplikasi). Keputusan arah: dokumentasi dibangun sebagai **seksi baru di nuxt-docs** (lihat [[freelance-design-system]]).

## 1. Apa itu SGDS

Design system resmi pemerintah Singapura yang dikelola GovTech. Tiga generasi (v1, v2, dan v3 yang aktif; v1/v2 tetap diakses lewat subdomain sendiri). Nilai jual v3 (dari halaman Get started):

- **Move faster** — bangun dari blok siap pakai, bukan dari nol.
- **Stay consistency** — satu standar antar produk pemerintah.
- **Accessibility first** — aksesibilitas bukan tambahan, tapi bawaan komponen.
- **Design to code in sync** — Figma library dan kode implementasi adalah satu sumber kebenaran yang sama.

Keempat nilai ini persis masalah yang dihadapi pekerja freelance multi-proyek: kecepatan, konsistensi antar klien, aksesibilitas tanpa effort ekstra, dan sinkronisasi desain↔kode. Itulah alasan SGDS adalah model yang tepat untuk ditiru.

## 2. Arsitektur Informasi (peta navigasi)

```
SGDS v3
├── Get started
│   ├── About us
│   ├── Design      (setup Figma workspace, UI kit, tokens di Figma)
│   ├── Develop     (install package, Tailwind, font, component library, utilities, AI)
│   └── Content
├── Foundations (9 halaman)
│   ├── Design tokens · Border · Colour · Iconography
│   └── Layer · Layout · Motion · Spacing · Typography
├── Components (~55 komponen, 1 halaman per komponen)
├── Templates (8 page template lengkap, dengan preview)
├── Blocks (51 blok layout siap pakai, dengan preview)
├── AI
│   ├── Introduction · Agent skills · Figma workflows
│   ├── Development workflows · Prompt tips
└── Stories (artikel thought-leadership, ~7 tulisan)
```

Tiga level "blok bangunan" yang dipisahkan dengan tegas — ini pola penting:

| Level | Isi | Analogi |
|---|---|---|
| **Foundations** | Token & aturan dasar (warna, tipografi, spacing) | Bahan baku |
| **Components** | Blok UI individual (button, input, table) | Bata |
| **Blocks** | Komposisi beberapa komponen jadi satu seksi halaman (hero, CTA, form) | Dinding |
| **Templates** | Halaman lengkap gabungan blocks (landing, catalogue, form page) | Ruangan |

## 3. Pola Halaman Komponen (inti yang paling layak ditiru)

Setiap halaman komponen (contoh: Accordion) mengikuti kerangka yang **sama persis** — konsistensi ini yang membuat dokumentasi terasa profesional:

1. **Judul + deskripsi 1 kalimat** + tombol keluar (GitHub, Storybook)
2. **Tab halaman**: `Design · Usage · Accessibility · Updates`
3. **Purpose** — 3 kartu "kapan pakai ini" (mis. "Hide supporting content", "Help users scan sections", "Keep details in context")
4. **Anatomy** — diagram komponen dengan penomoran bagian (1 Title, 2 Indicator, 3 Content …) + legenda
5. **Configuration** — demo **interaktif** per opsi: variant (Default/Border), density (Default/Compact/Spacious), state (Open/Disabled), slots (With slots/Text only) — masing-masing dengan tab switcher yang mengubah demo langsung
6. **Structure** — "Design tokens used" (token apa yang dipakai komponen ini)
7. **Usage** — "When to use" / "When not to use"
8. **Best practices**
9. **Accessibility considerations** — Built-in accessibility / Labels and content / Focus and interaction
10. **Keyboard interaction** — tabel tombol keyboard
11. **Updates** — changelog per komponen
12. **Roadmap** — apa yang akan datang
13. **Feedback & Bug Reports** — kanal kontribusi balik

Catatan teknis dari eksplorasi: halaman Accordion memuat ±50 blok kode (`<pre>/<code>`) yang bisa di-copy, 6 tab-switcher demo interaktif, tanpa Figma embed di halaman komponen (Figma ada di jalur "Get started → Design").

## 4. Foundations (9 halaman)

Design tokens · Border · Colour · Iconography · Layer · Layout · Motion · Spacing · Typography.

Pola yang menarik: **"Design tokens" adalah halaman tersendiri** di level foundations — token adalah kontrak antara desain dan kode, bukan sekadar variabel CSS. Halaman komponen kemudian merujuk balik token ("Design tokens used"), sehingga perubahan token dapat ditelusuri dampaknya.

Untuk implementasi freelance, token adalah lapisan yang paling menguntungkan: satu set token + tema per-klien menghasilkan tampilan berbeda tanpa menyentuh komponen.

## 5. Components (~55)

Accordion · Alert · Appnav · Badge · Breadcrumb · Button · Card group (Card / Icon card / Image card / Thumbnail card) · Checkbox · Close button · Combo box · Data table · Datepicker · Description list · Divider · Drawer · Dropdown · File upload · Footer · Icon button · Icon list · Input · Link · Mainnav · Masthead · Modal · Overflow menu · Pagination · Progress bar · Quantity toggle · Radio · Select · Sidebar · Sidenav · Skeleton · Spinner · Stepper · Subnav · Switch · System banner · Tab · Table · Table of contents · Textarea · Toast · Tooltip.

Implementasi v3: package web component `@govtechsg/sgds-web-component` (framework-agnostic, custom elements), utility class berbasis **Tailwind CSS v4**, wrapper React untuk SSR, TypeScript support.

## 6. Templates (8) & Blocks (51)

**Templates** (halaman lengkap, ada preview): Landing page · About us · Blog · Catalogue · Application management · Application shell (operational) · Form page · Multi-step form.

**Blocks** dikelompokkan per pola: cards (3/4 per column) · CTA (contained/full-bleed, primary/raised/alternate) · feature (image left/right 4:8, 6:6, 8:4; cards below; no image) · filter (checkboxes) · form (basic, fields per tipe, multi-step, sections) · header (page header ± breadcrumb) · hero (basic, center, image, fullbleed, background image) · stats (3–5 statistik, layout kanan).

Pola "preview per varian" (`/blocks/preview/hero-center`, `/templates/page-templates/preview/catalogue`) membuat katalog terasa seperti showroom: lihat dulu hasilnya, baru ambil kodenya.

## 7. Seksi AI (paling relevan untuk era sekarang)

- **Introduction** — "AI needs a source of truth": design system adalah konteks yang membuat output AI konsisten.
- **Agent skills** — skill/aturan yang bisa dikonsumsi AI agent.
- **Figma workflows** & **Development workflows** — alur kerja desain↔kode berbantuan AI.
- **Prompt tips** — cara memprompt agar output sesuai design system.

Inti pesannya: **dokumentasi design system yang terstruktur adalah "source of truth" untuk AI agent**. Dengan dokumentasi yang tepat, agent (termasuk asisten coding) menghasilkan UI yang konsisten dengan sistem, bukan UI karangan. Ini alasan kuat kenapa membangun dokumentasi semacam ini menaikkan produktivitas freelance — bukan cuma portfolio.

## 8. Stories

Artikel pendek bertema (Accessibility, Foundations, AI, Research) dengan tanggal publikasi — fungsi seperti blog: membangun kredibilitas dan menjelaskan "filosofi" sistem di balik halaman teknis. Opsional untuk v1 dokumentasi freelance, bagus untuk positioning jangka panjang.

## 9. Blueprint untuk design system freelance

### Apa yang ditiru (prioritas)

| Pola SGDS | Adaptasi freelance | Prioritas |
|---|---|---|
| Pemisahan Foundations / Components / Blocks / Templates | Struktur sama di seksi design-system nuxt-docs | ⭐⭐⭐ |
| Pola halaman komponen seragam (Purpose→Anatomy→Config→Usage→A11y) | Kerangka sama, tanpa tab Design/Updates dulu | ⭐⭐⭐ |
| Design tokens sebagai halaman + referensi silang | Token per-proyek; tema per-klien via CSS variables | ⭐⭐⭐ |
| Demo interaktif per variant | Komponen Vue live di Nuxt Content (lebih mudah dari web component) | ⭐⭐⭐ |
| Templates + Blocks ber-preview | Fokus kebutuhan freelance: landing, katalog, detail produk, kontak, form, admin | ⭐⭐⭐ |
| Get started: jalur Design / Develop / Content | Jalur ringkas: pakai di Figma, pakai di Nuxt, konten/komponen | ⭐⭐ |
| Seksi AI (agent skills, prompt tips) | File `AGENTS.md`/rules untuk agent + prompt tips per komponen | ⭐⭐ |
| Stories | Blog portfolio / studi kasus klien (nanti) | ⭐ |

### Apa yang disesuaikan (konteks freelance, bukan pemerintah)

1. **Skala**: 55 komponen terlalu banyak. Mulai dari ~20 komponen yang dipakai proyek nyata (web-katalog sudah membuktikan: hero, product card, gallery, filter sidebar, WhatsApp button, glass card, admin table, form input, dialog, dsb.).
2. **Multi-brand**: SGDS punya 1 merek; freelance butuh tema per-klien → token wajib dipisah dari komponen lebih awal.
3. **Conversion-first**: komponen khas proyek klien Indonesia (CTA WhatsApp, social proof, pricing) yang tidak ada di SGDS — justru ini nilai jual kit kita.
4. **Tidak perlu** Storybook terpisah: demo hidup di Nuxt Content sudah cukup untuk skala freelance.

### Peta implementasi ke seksi nuxt-docs (ringkas)

```
nuxt-docs/content/
└── 3.design-system/
    ├── 1.getting-started/   (filosofi, cara pakai, install)
    ├── 2.foundations/       (design-tokens, colour, typography, spacing, border, motion, layout)
    ├── 3.components/        (1 file per komponen, kerangka pola SGDS)
    ├── 4.blocks/            (hero, cta, feature, form, stats, header)
    ├── 5.templates/         (landing, katalog, detail produk, kontak, admin)
    └── 6.ai/                (agent-skills, prompt-tips)
```

Detail rencana, milestone, dan keputusan teknis: [[freelance-design-system]].

## 10. Kesimpulan

SGDS membuktikan dokumentasi design system yang baik = **konsistensi kerangka halaman + demo interaktif + token sebagai kontrak + pemisahan blok bangunan (foundations→components→blocks→templates) + dokumentasi untuk AI**. Lima elemen itu yang direplikasi untuk ekosistem freelance (lihat [[ekosistem-freelance]]), dengan skala dan komponen yang disesuaikan kebutuhan proyek web/aplikasi klien.

## Related

- [[freelance-design-system]] — proyek pembangunan design system + dokumentasinya
- [[ekosistem-freelance]] — posisi dokumentasi ini dalam ekosistem karir
- [[web-katalog]] — proyek nyata pertama yang jadi validasi kit
- [[frontend-developer]] — tujuan karir terkait
