---
title: "Web Katalog Meja & Kursi Kayu Solid"
type: project
created: 2026-11-26
updated: 2026-11-26
tags: [web-katalog, katalog-produk, nuxt, cms, whatsapp, freelance]
related: [../career/ekosistem-freelance.md, freelance-design-system.md, ../analyses/sgds-design-system-anatomy.md]
status: active
priority: high
---

# Web Katalog Meja & Kursi Kayu Solid

## Overview

Katalog online + CMS admin untuk bisnis meja & kursi kayu solid (custom order) — target pasar kafe, restoran, bar, area rekreasi di Indonesia. Konversi penjualan lewat WhatsApp deep-link (tanpa payment gateway). Lokasi repo: `/Users/apple/Documents/work/my_project/web-katalog`. Penerapan nyata pertama dari ekosistem ([[ekosistem-freelance]]) dan calon validasi design system ([[freelance-design-system]]).

**Tech stack**: Nuxt 4 (Vue 3, TS strict) · Tailwind CSS v4 + glassmorphism · shadcn-vue · Pinia · `@nuxt/image` · lucide icons (Poppins). Backend terpisah (rencana): **Go + GORM + PostgreSQL** di `NUXT_PUBLIC_API_BASE` (`http://localhost:8080/api/v1`).

## Status saat ini (2026-11-30)

- ✅ FE publik lengkap: home, katalog + filter (7 kategori ruang, 6 jenis kayu, 7 finishing), detail produk + galeri + varian, portofolio, kontak, WhatsApp CTA, SEO composable.
- ✅ FE admin lengkap (UI): list/buat/edit produk, portofolio, pengaturan, layout sidebar.
- ✅ **Redesign home page (2026-11-30)** dengan inspirasi Figma "Cooking Template by Flowbase" (navbar, categories, "Simple and tasty recipes", CTA, footer): navbar menu terpusat + ikon Instagram + CTA; kategori kartu ringkas + tombol outline "Lihat Semua Kategori"; "Produk Terbaru Kami" heading highlight-marker + grid 3 kolom + kartu promo gelap "Butuh ukuran khusus?"; CTA dua kolom "Setiap ruang layak furnitur terbaik" + chip melayang (custom ukuran/garansi); footer horizontal (brand+WA | navigasi+kategori+kontak | copyright+admin+sosmed).
- ✅ **De-AI look + design system resmi (2026-11-30)**: design system (tokens/components/blocks) diport ke web-katalog dengan tema klien "kayu" (override semantic layer); glassmorphism & gradien dihapus total (flat white/cream ala mockup); hero band flat + ilustrasi SVG flat + stiker bulat; kartu produk/kategori flat; footer solid gelap. Catatan: foto masih placeholder SVG — **ganti dengan foto produk asli** untuk hasil final.
- ⚠️ 4 TODO "ganti dengan API call": dummy list admin, placeholder fetch edit, simulasi form kontak, submit `produk/baru` tanpa handler.
- ⚠️ Belum ada `/admin/login`, middleware proteksi route, error/404 page.
- ⚠️ Belum repo git (perlu `git init` + commit awal) — **semua hasil redesign belum terlindungi versi**.
- 📄 **System thinking BE sudah dibuat** (2026-11-26): `docs/system-thinking-backend.md` di repo — kontrak API (mengikuti `types/api.ts` yang sudah dipakai FE), model data PostgreSQL, urutan pembangunan F0–F5, keputusan terbuka.

## Goals

- [x] F0 — Amankan FE: git init + commit, bereskan 4 TODO internal FE *(git init masih tertunda — diputuskan user 2026-11-30 menunggu sesi repo)*
- [ ] F1 — Auth: login admin + JWT + middleware proteksi — **✅ SELESAI 2026-11-30**: BE (be-katalog, 9/9 test) + FE (`/admin/login` + `middleware/admin-auth` di 6 halaman admin) + smoke test user + verifikasi end-to-end redirect & 401
- [ ] F2 — Products read API (katalog publik hidup) — **✅ SELESAI 2026-12-02**: BE (4 endpoint: /products, /products/:slug, /admin/products, /stats + seed 3 produk + contract test 9/9) + wiring FE (stores/admin.ts → dashboard KPI & tabel produk data asli; katalog publik otomatis hidup via useProducts existing) + **rombak admin ala template Tally** (sidebar grup, topbar, breadcrumb, KPI cards, tabel, tema kayu)
- [ ] F3 — Products write + upload (admin CRUD hidup)
- [ ] F4 — Portfolio + settings + contact
- [ ] F5 — Hardening + deploy
- [ ] **SDD (Software Design Document) BE** — ✅ **dibuat 2026-11-30** (`docs/software-design-document.md`): layout modul Go (handler→service→repository + interface), kontrak API detail dengan contoh JSON (login, products, ProductInput nested, uploads, contact, settings), DDL lengkap 9 tabel (index + CHECK + soft delete), 4 sequence diagram (login, list+filter, transaksi create, upload), rantai middleware + JWT claims, tabel validasi per field, env config, strategi testing (contract test vs types/api.ts = jaring pengaman drift), task breakdown F1–F5, 5 keputusan terkunci
- [ ] Dokumentasikan sebagai case study design system / ekosistem

## Timeline

- Start Date: 2026-11-09 (scaffold FE)
- Status: **Planning (fase BE)** — FE selesai, system thinking BE selesai 2026-11-26, implementasi BE setelah FE dirapikan

## Milestones

### Milestone 1 — Fondasi aman (F0–F1)
- [ ] git init + commit snapshot
- [ ] 4 TODO FE beres + `/admin/login` + middleware
- [ ] BE auth endpoint + seed admin
- Status: Not Started

### Milestone 2 — Katalog hidup (F2–F3)
- [ ] GET products + filter/pagination
- [ ] CRUD produk + upload gambar
- Status: Not Started

### Milestone 3 — Lengkap & produksi (F4–F5)
- [ ] Portfolio, settings, contact
- [ ] Validasi, seed data, deploy
- Status: Not Started

## Resources

- Dokumen perencanaan BE: `docs/system-thinking-backend.md` (repo web-katalog) — kontrak API, model data, fase
- Referensi pola auth/middleware: proyek AskVue

## Technologies

- Nuxt 4 · Vue 3 · TypeScript · Tailwind CSS v4 · shadcn-vue · Pinia
- Backend: Go · GORM · PostgreSQL (rencana)

## Lessons Learned

_(akan diisi saat implementasi)_

## Related

- [[ekosistem-freelance]] — posisi proyek dalam ekosistem
- [[freelance-design-system]] — kit yang akan divalidasi lewat proyek ini
- [[sgds-design-system-anatomy]] — blueprint dokumentasi
