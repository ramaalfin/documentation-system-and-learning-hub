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

Status: **scaffold Nuxt Content starter** — belum ada kode fitur AskVue.

```
askvue/
├── app/
│   ├── app.vue                 # NuxtRouteAnnouncer + NuxtPage
│   ├── pages/[...slug].vue     # catch-all: queryCollection → ContentRenderer
│   └── components/
│       ├── Counter.vue         # demo (ref + emit-free, scoped style)
│       └── Alert.vue           # demo (props + slot)
├── content/                    # index.md, about.md (Nuxt Content v3)
├── content.config.ts           # collection `content`, type page, source `**`
├── nuxt.config.ts              # modules: @nuxt/content
└── package.json                # nuxt ^4.6.0, vue ^3.5.43, @nuxt/content ^3.16.1, better-sqlite3
```

Belum terpasang: Tailwind, Pinia, Vitest, Playwright, VueUse, streaming chat.

## Goals

- [ ] Scaffold ulang sesuai Tahap 1: Tailwind v4 + halaman `/chat` + bubble list
- [ ] Streaming jawaban dari Pollinations (`fetch` + `ReadableStream`)
- [ ] Tutup 4 gap roadmap: `options-api`, `cypress`, `vitepress`, `create-vue`
- [ ] 75 topik `implement` selesai (lihat matriks)
- [ ] Test Vitest + Vue Testing Library lulus, coverage composable/store ≥80%

## Milestones

Ikuti rencana 6 tahap di [[askvue-vue-roadmap]]:

| Tahap | Fokus | Verifikasi |
|---|---|---|
| 1 (minggu 1–2) | Fondasi & template: `ChatBubble`, `LayoutCard`, `MarkdownAnswer` | Unit test VTL lulus |
| 2 (minggu 3–4) | Data & forms: streaming, axios interceptor JWT, Vue Query, Apollo | Test interceptor + validasi form |
| 3 (minggu 5) | State, routing, SSR: Pinia `chat/user/settings`, `/chat` `/topik/[slug]` | E2E Playwright login → chat |
| 4 (minggu 6) | Kualitas: `v-memo`, error handler → toast, Lighthouse CI | Coverage ≥80% |
| 5 (minggu 7) | Tutup 4 gap (Options API modul admin, Cypress, `/docs`, playground create-vue) | Gap = 0 |
| 6 | Rekap matriks + sinkron `[[vuejs-fundamentals]]` | 75 implement selesai |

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
- Nuxt Content v3 (sudah aktif), Tailwind CSS v4 (belum)
- Pinia, VueUse, TanStack Vue Query, Apollo, vee-validate + Zod
- Vitest, Vue Testing Library, Playwright, Cypress (1 spec)
- Pollinations.ai, Rick and Morty GraphQL, Wikipedia REST, ReqRes, Nominatim

## Sinkron dengan Wiki

| Dari wiki | Ke AskVue |
|---|---|
| [[askvue-vue-roadmap]] | Matriks 82 topik → tugas per tahap |
| `wiki/concepts/*` (12 halaman) | Teori tiap topik `implement` |
| [[vuejs-fundamentals]] | Progress skill di-update setiap tahap selesai |

Aturan dual-loop: **tidak menambah kode fitur tanpa halaman konsep, dan tidak
menulis konsep tanpa dipraktikkan di AskVue.**

## Lessons Learned

_Akan diupdate selama proyek berjalan_

## Related

- [[askvue-vue-roadmap]] — matriks 82 topik roadmap.sh × proyek ini
- [[vuejs-fundamentals]] — jalur belajar Vue
- [[vue-portfolio]] — proyek Vue lain (portfolio)
- [[frontend-developer]] — tujuan karir
