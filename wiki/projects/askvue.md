---
title: "AskVue"
type: project
created: 2026-10-09
updated: 2026-10-09
tags: [vue, nuxt, nuxt4, composition-api, ai, learning-project, askvue]
status: active
priority: high
related:
  - "../learning/askvue-vue-roadmap.md"
  - "../learning/vuejs-fundamentals.md"
  - "../concepts/single-file-components.md"
  - "../concepts/error-handling.md"
  - "../career/frontend-developer.md"
---

# AskVue

Platform belajar berbantuan AI — kendaraan praktik untuk seluruh jalur belajar
Vue di wiki ini (dual-loop **Teori ↔ Praktik**).

## Lokasi Repo

| | |
|---|---|
| Path absolut | `/Users/apple/Documents/work/my_project/askvue` |
| Path relatif (dari wiki) | `../../../work/my_project/askvue` |
| Git | repo terpisah (branch `master`, belum ada commit) |
| Akses | wiki hanya **membaca/mencatat**; perubahan kode dilakukan di repo itu |

## Overview

Nuxt 4 + Vue 3 Composition API. Setiap topik yang dipelajari di
`wiki/concepts/` diimplementasikan sebagai fitur nyata di proyek ini, dan
sebaliknya setiap fitur punya halaman konsep pendukung.

**API publik (tanpa key)**: Pollinations.ai (streaming teks LLM) ·
Rick and Morty GraphQL · Wikipedia REST · ReqRes (auth JWT) · Nominatim OSM.

## Kondisi Saat Ini (2026-10-09)

Status: **Tahap 1 (teori + praktik) selesai** — halaman `/chat` berjalan, 14 unit test lulus,
`npm run build` sukses, SSR `/chat` 200 OK. Repo belum di-commit.

```
askvue/
├── app/
│   ├── app.vue                 # NuxtRouteAnnouncer + NuxtPage
│   ├── assets/main.css         # @import "tailwindcss" + gaya .md-body (markdown output)
│   ├── pages/
│   │   ├── chat.vue            # Tahap 1: bubble list, sidebar topik, ringkasan sesi
│   │   └── [...slug].vue       # catch-all Nuxt Content (starter)
│   ├── components/
│   │   ├── ChatBubble.vue      # props role/content/streaming/createdAt, emit `copy`
│   │   ├── ChatInput.vue       # defineModel + @keydown.enter (shift+enter = newline)
│   │   ├── MarkdownAnswer.vue  # marked + DOMPurify → v-html (sanitasi client-only)
│   │   ├── LayoutCard.vue      # named slot #header/#footer + default slot scoped
│   │   ├── Counter.vue / Alert.vue  # demo Nuxt Content (dipakai content/*.md)
│   └── plugins/lazy.ts         # direktif v-lazy (IntersectionObserver, universal)
├── tests/unit/                 # ChatBubble.spec.ts, MarkdownAnswer.spec.ts (14 test)
├── vitest.config.ts            # jsdom, plugin-vue, alias ~ → app/
├── content/ + content.config.ts
├── nuxt.config.ts              # @nuxt/content + css main.css + vite plugin tailwindcss
└── package.json                # nuxt ^4.6, vue ^3.5.43, marked, dompurify, tailwindcss ^4.3,
                                # vitest ^5, @testing-library/vue ^8, jsdom
```

Belum ada: Pinia, Playwright, VueUse, streaming Pollinations (Tahap 2+).

## Goals

- [x] Scaffold Tahap 1: Tailwind v4 + halaman `/chat` + bubble list (2026-10-09)
- [x] Unit test Vitest + Vue Testing Library untuk `ChatBubble` & `MarkdownAnswer` — 14/14 lulus
- [ ] Streaming jawaban dari Pollinations (`fetch` + `ReadableStream`) — Tahap 2
- [ ] Tutup 4 gap roadmap: `options-api`, `cypress`, `vitepress`, `create-vue` — Tahap 5
- [ ] 75 topik `implement` selesai (lihat matriks)
- [ ] Coverage composable/store ≥80% (saat ini baru komponen presentasional)

## Milestones

Ikuti rencana 6 tahap di [[askvue-vue-roadmap]]:

| Tahap | Fokus | Verifikasi | Status |
|---|---|---|---|
| 1 (minggu 1–2) | Fondasi & template: `ChatBubble`, `LayoutCard`, `MarkdownAnswer` | Unit test VTL lulus | **Selesai (2026-10-09)** — 14/14 test, build + SSR lulus |
| 2 (minggu 3–4) | Data & forms: streaming, axios interceptor JWT, Vue Query, Apollo | Test interceptor + validasi form | Belum |
| 3 (minggu 5) | State, routing, SSR: Pinia `chat/user/settings`, `/chat` `/topik/[slug]` | E2E Playwright login → chat | Belum |
| 4 (minggu 6) | Kualitas: `v-memo`, error handler → toast, Lighthouse CI | Coverage ≥80% | Belum |
| 5 (minggu 7) | Tutup 4 gap (Options API modul admin, Cypress, `/docs`, playground create-vue) | Gap = 0 | Belum |
| 6 | Rekap matriks + sinkron `[[vuejs-fundamentals]]` | 75 implement selesai | Belum |

## Struktur Target

```
app/
├── components/   ChatInput, ChatBubble, MarkdownAnswer, LayoutCard, TopicCard
├── composables/  useChatStream, useDebounceSearch
├── pages/        chat, topik/[slug], artikel, admin, login
├── plugins/      analytics.client.ts, apollo.ts, auth.ts
├── stores/       chat, user, settings (Pinia)
└── server/api/   proxy Pollinations, auth ReqRes
docs/             # VitePress — dokumentasi komponen (gap ke-3)
tests/            # Vitest unit + Playwright E2E
```

## Technologies

- Nuxt 4 (Nitro, auto-import, server routes, middleware)
- Vue 3 Composition API + `<script setup>`
- Nuxt Content v3 (aktif), **Tailwind CSS v4** via `@tailwindcss/vite` + `@import 'tailwindcss'`
- marked (markdown → HTML) + **DOMPurify** (sanitasi sebelum `v-html`)
- Pinia, VueUse, TanStack Vue Query, Apollo, vee-validate + Zod *(Tahap 2+)*
- **Vitest 5 + Vue Testing Library 8 + jsdom** (sudah), Playwright, Cypress (Tahap 4–5)
- Pollinations.ai, Rick and Morty GraphQL, Wikipedia REST, ReqRes, Nominatim

## Sinkron dengan Wiki

| Dari wiki | Ke AskVue |
|---|---|
| [[askvue-vue-roadmap]] | Matriks 82 topik → tugas per tahap |
| `wiki/concepts/*` (19 halaman) | Teori tiap topik `implement` |
| [[vuejs-fundamentals]] | Progress skill di-update setiap tahap selesai |

Aturan dual-loop: **tidak menambah kode fitur tanpa halaman konsep, dan tidak
menulis konsep tanpa dipraktikkan di AskVue.**

## Lessons Learned

1. **Literal `</script>` di dalam string SFC memutus blok `<script setup>`** —
   errornya menyesatkan ("Element is missing end tag" menunjuk baris di tengah
   script). Fix: tulis `<\/script>` (escape) atau bangun string dari potongan.
   Penerapan: [[single-file-components]], [[template-compilation]].
2. **Sanitasi markdown di client saja (`onMounted`)** — `DOMPurify` butuh
   `window`; dengan render setelah mount, SSR tidak pernah memuat HTML mentah
   dari konten eksternal dan tidak memicu hydration mismatch (server & client
   sama-sama mulai dari placeholder). Penerapan: [[error-handling]] (pemrosesan
   konten tidak aman), `v-html` di [[template-directives]].
3. **Direktif yang dipakai di template wajib terdaftar saat SSR** —
   `plugins/lazy.client.ts` membuat direktif tak ter-resolve saat render server.
   Solusi: daftarkan universal (`plugins/lazy.ts`), biarkan hook-nya
   `IntersectionObserver`-guarded untuk client. Penerapan: [[custom-directives]].
4. **Tailwind v4 tidak memakai module Nuxt** — cukup `vite.plugins: [tailwindcss()]`
   dan `@import 'tailwindcss'` di CSS; `nuxt.config` menambah `css: ['~/assets/main.css']`.
5. **Vitest + VTL**: `globals: true` agar auto-cleanup jalan; `render()` mengembalikan
   `emitted()` dan `rerender()`. Test MarkdownAnswer harus `await findByTestId`
   karena HTML dihitung di `onMounted` (bukan sinkron saat mount).

## Related

- [[askvue-vue-roadmap]] — matriks 82 topik roadmap.sh × proyek ini
- [[vuejs-fundamentals]] — jalur belajar Vue
- [[vue-portfolio]] — proyek Vue lain (portfolio)
- [[frontend-developer]] — tujuan karir
