---
title: "Freelance Design System + Dokumentasi Web"
type: project
created: 2026-11-26
updated: 2026-11-26
tags: [design-system, dokumentasi, nuxt-docs, sgds, ui-kit, freelance]
sources: [https://www.designsystem.tech.gov.sg/]
related: [../analyses/sgds-design-system-anatomy.md, ../career/ekosistem-freelance.md, web-katalog.md]
status: active
priority: high
---

# Freelance Design System + Dokumentasi Web

## Overview

Membangun design system untuk kebutuhan proyek web/aplikasi freelance **dari awal**, beserta dokumentasi web-nya yang mengikuti pola [SGDS](https://www.designsystem.tech.gov.sg/) (Foundations → Components → Blocks → Templates, halaman komponen seragam, demo interaktif, design tokens). Keputusan sesi 2026-11-26: dokumentasi dibangun sebagai **seksi baru di nuxt-docs** (bukan repo terpisah). Blueprint detail: [[sgds-design-system-anatomy]].

Tujuan ganda: (1) mempercepat delivery proyek klien dengan blok siap pakai yang konsisten, (2) jadi artefak portfolio/positioning karir — termasuk "source of truth" untuk AI agent (pola seksi AI SGDS).

## Goals

- [ ] Design tokens lengkap (colour, typography, spacing, border, radius, shadow, motion, layout) + mekanisme tema per-klien (CSS variables)
- [ ] ~20 komponen inti terdokumentasi dengan kerangka halaman seragam ala SGDS (Purpose → Anatomy → Configuration → Usage → Best practices → Accessibility)
- [ ] Blocks untuk pola yang dipakai proyek klien: hero, CTA, feature, form, stats, header
- [ ] Templates: landing, katalog, detail produk, kontak, form, admin shell
- [ ] Dokumentasi live di nuxt-docs (demo Vue interaktif per variant)
- [ ] Seksi AI: aturan agent + prompt tips agar output konsisten dengan sistem

## Scope (v1, disesuaikan konteks freelance — bukan 55 komponen SGDS)

**Foundations**: design-tokens, colour, typography, spacing, border+radius, shadow/layer, motion, layout.

**Components** (prioritas dari pola yang dipakai web-katalog & freelance-kit):
button, input, textarea, select, checkbox/radio, badge, card (product/glass), dialog/modal, dropdown, table (admin), pagination, tabs, accordion, toast, skeleton/spinner, navbar, footer, breadcrumb, sidebar (admin), **WhatsApp CTA** (komponen khas — nilai jual vs SGDS).

**Blocks**: hero (3 varian), product grid + filter, feature/about, stats, CTA band, contact form, gallery.

**Templates**: landing page, katalog, detail produk, halaman kontak, multi-step form, admin CRUD shell.

## Architecture (dokumentasi)

```
nuxt-docs/content/3.design-system/
├── 1.getting-started/   filosofi, cara pakai di Figma & di Nuxt
├── 2.foundations/       1 file per fondasi
├── 3.components/        1 file per komponen (kerangka SGDS)
├── 4.blocks/            komposisi siap pakai
├── 5.templates/         halaman lengkap ber-preview
└── 6.ai/                agent-skills, prompt-tips
```

Demo interaktif = komponen Vue hidup (Nuxt Content components), menggantikan tab-switcher Storybook SGDS. Token dijadikan halaman tersendiri + referensi silang "tokens used" per komponen (pola SGDS). Sumber materi awal: UI kit HTML freelance-kit (di git history) + glassmorphism/wood-theme web-katalog sebagai studi kasus tema ke-2.

## Timeline

- Start Date: 2026-11-26 (analisis & arsitektur selesai)
- End Date: TBD
- Status: Planning

## Milestones

### Milestone 1 — Foundations & token (Minggu 1) — **in progress (2026-11-30)**
- [x] Audit token dari freelance-kit UI kit (git history: skala SGDS gray/brand/status, spacing 4-point, radius, Inter) + web-katalog (wood-tone + glass, shadcn HSL + Tailwind v4 @theme)
- [x] Definisikan token inti + strategi tema per-klien: arsitektur 3 layer (primitive → semantic → component), override `data-theme`, studi kasus tema wood-tone
- [x] Halaman foundations di nuxt-docs: `content/3.design-system/` — landing, getting-started (index + theming), foundations (design-tokens, colour, typography, spacing, border, layer, motion, layout) = 11 file
- [ ] Review nilai default (brand default merah SGDS, Inter) — konfirmasi user
- Status: In Progress

### Milestone 2 — Komponen inti (Minggu 2–3) — **selesai teknis (2026-11-30)**
- [x] 10 komponen pertama (button, input, card, badge, dialog, table, navbar, footer, toast, WhatsApp CTA) — CSS token-driven (`app/assets/css/ds/tokens.css` + `components.css`, dibaca dari `--ds-*` semantic tanpa nilai mentah) + demo live interaktif (`app/components/content/ds/*.vue`, 8 file; dialog buka/tutup Escape ✅, toast auto-dismiss ✅)
- [x] Kerangka halaman komponen seragam (ala SGDS: Purpose → Anatomy → Configuration → Structure/tokens → Usage → Best practices → Accessibility → Keyboard) — 11 halaman di `content/3.design-system/3.components/` + template kerangka didokumentasikan di index-nya
- [x] Verifikasi render di dev server: 10/10 halaman Live Preview tampil; gotcha: nama file `DsWhatsAppCtaDemo` → rename `DsWhatsappCtaDemo` (mapping kebab-case MDC)
- [ ] Review konten & demo oleh user
- Status: In Progress (menunggu review)

### Milestone 3 — Blocks & templates (Minggu 4) — **selesai teknis (2026-11-30)**
- [x] Blocks hero/CTA/feature/form/stats — `blocks.css` (5 block, mobile-first grid) + 5 demo Vue live (hero split+center, CTA full-bleed+contained, feature left+reverse, form section dengan submit feedback, stats 3/4 kolom) + 6 halaman dokumentasi di `content/3.design-system/4.blocks/`
- [x] Templates landing, katalog, detail produk — 3 demo Vue full-page (komposisi navbar→hero→stats→feature→CTA→footer; page header→filter→product grid; breadcrumb→detail+harga+WA CTA) + 4 halaman dokumentasi di `content/3.design-system/5.templates/` (anatomy, struktur, kustomisasi per klien, best practices, a11y). **+Template ke-4: Admin shell (2026-11-30)** — didokumentasikan dari rombakan admin web-katalog (sidebar+topbar+page header seragam, stat tile tenang, tabel data+dialog hapus, form section+sticky actions)
- [x] Verifikasi render: 8/8 halaman Live Preview tampil, 0 console error
- [ ] Review konten & demo oleh user
- Status: In Progress (menunggu review)

### Milestone 4 — Publikasi & AI (Minggu 5) — **selesai teknis (2026-11-30)**
- [x] Seksi AI di `content/3.design-system/6.ai/`: index (AI butuh source of truth, tabel konteks→output), agent-skills (aturan siap salin untuk AGENTS.md/rules + peta cepat kapan pakai apa + cara agent konsumsi llms.txt/MCP), prompt-tips (pola prompt per tugas, tabel baik vs buruk, checklist validasi output)
- [x] Rapihin branding nuxt-docs (sekalian tuntasnya hygiene Fase 1): llms.domain → `https://ramaalfin.github.io/nuxt-docs` (⚠️ TODO sesuaikan saat deploy), llms.sections + Design System (sebelumnya hilang), header/footer/toc GitHub → ramaalfin/nuxt-docs (link Nuxt official dibuang), credits branded, html lang → id, getting-started 3 halaman ditulis ulang dari boilerplate (Introduction, Instalasi design system, Panduan dokumentasi incl. llms.txt/MCP)
- [x] Verifikasi: 6 halaman baru render tanpa boilerplate; llms.txt: domain baru ✓, seksi Design System + halaman AI masuk ✓, URL tanpa double-slash ✓; 0 link nuxt-ui-templates tersisa
- [x] Deploy ke domain produksi — **LIVE di https://ramaalfin.github.io/nuxt-docs (2026-11-30)**: build NITRO_PRESET=github-pages (400 routes + OG images), push main + gh-pages (npx gh-pages), Pages diaktifkan via API (source: gh-pages branch). llms.domain sudah cocok tanpa perubahan
- [x] Review konten & demo oleh user — **disetujui 2026-11-30**
- Status: **v1 LUNAS — live di produksi**

## Resources

- [SGDS v3](https://www.designsystem.tech.gov.sg/) — blueprint utama ([[sgds-design-system-anatomy]])
- freelance-kit `uikit/` (di git history) — materi desain awal
- nuxt-docs — platform (Nuxt 4 + Nuxt Content + Nuxt UI)

## Technologies

- Nuxt 4 + Nuxt Content 3 (MDC, demo components)
- Tailwind CSS v4 + CSS custom properties (design tokens)
- Nuxt UI 4 (fondasi komponen yang di-extend, bukan dari nol)

## Lessons Learned

_(akan diisi saat implementasi)_

## Related

- [[sgds-design-system-anatomy]] — blueprint analisis
- [[ekosistem-freelance]] — posisi proyek dalam ekosistem
- [[web-katalog]] — proyek validasi
