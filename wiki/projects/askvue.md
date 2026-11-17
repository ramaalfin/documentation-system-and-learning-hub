---
title: "AskVue"
type: project
created: 2026-10-09
updated: 2026-10-15
tags: [vue, nuxt, nuxt4, composition-api, ai, learning-project, askvue]
status: active
priority: high
related:
  - "../learning/askvue-vue-roadmap.md"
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
| Git | repo terpisah (branch `master`, 3 commit; perubahan Tahap 2 **& 3** belum di-commit) |
| Akses | wiki hanya **membaca/mencatat**; perubahan kode dilakukan di repo itu |

## Overview

Nuxt 4 + Vue 3 Composition API. Setiap topik yang dipelajari di
`wiki/concepts/` diimplementasikan sebagai fitur nyata di proyek ini, dan
sebaliknya setiap fitur punya halaman konsep pendukung.

**API publik (tanpa key)**: Pollinations.ai (streaming teks LLM) ·
Rick and Morty GraphQL · Wikipedia REST · ReqRes (auth JWT) · Nominatim OSM.

## Kondisi Saat Ini (2026-10-16)

Status: **Tahap 4 (teori + praktik) selesai** — 53 unit test lulus, **4/4 E2E
Playwright** (login mock ReqRes, chat mock SSE, persist reload, guard `/admin`),
`npm run build` sukses, smoke SSR produksi rute utama 200/302/404 sesuai.
Baru di Tahap 4: VueUse (`useDebounceFn`, `useEventListener`), Transisi/TransitionGroup
(bubble, sidebar, toast), Teleport + `ConfirmDialog` hapus riwayat, `v-memo`,
toast global `useToast` + `ToastStack`, plugin `error-handler`, unit test
`useChatStream` (mock ReadableStream), Playwright E2E.

```
askvue/
├── app/
│   ├── app.vue                 # NuxtRouteAnnouncer + NuxtPage
│   ├── assets/main.css         # @import "tailwindcss" + gaya .md-body (markdown output)
│   ├── pages/
│   │   ├── chat.vue            # Tahap 1–4: bubble list, streaming, Pinia, transisi, v-memo, hapus riwayat
│   │   ├── login.vue           # Tahap 2–3: form vee-validate + Zod, redirect ?redirect=
│   │   ├── katalog.vue         # Tahap 2–3: Vue Query vs Apollo, routeRules ssr:false
│   │   ├── admin.vue           # Tahap 3: proteksi middleware auth
│   │   ├── topik/[slug].vue    # Tahap 3: 12 topik + 404 createError
│   │   ├── artikel/index.vue   # Tahap 3: daftar Nuxt Content (prerender)
│   │   └── [...slug].vue       # catch-all Nuxt Content (detail artikel)
│   ├── middleware/
│   │   └── auth.ts             # Tahap 3: redirect /admin → /login?redirect=
│   ├── stores/                 # Tahap 3 (Pinia 4)
│   │   ├── chat.ts             #   riwayat + streaming, persist pick + afterHydrate
│   │   ├── user.ts             #   session (persist manual via plugin)
│   │   └── settings.ts         #   preferensi UI, persist pick
│   ├── composables/
│   │   ├── useChatStream.ts    # Tahap 2: fetch + ReadableStream parser SSE Pollinations
│   │   ├── useAnalytics.ts     # Tahap 3: track() wrapper (topik #62)
│   │   └── useToast.ts         # Tahap 4: toast global useState (bukan Pinia)
│   ├── utils/
│   │   ├── api-client.ts       # Tahap 2: pabrik axios + interceptor Bearer & refresh401
│   │   ├── login-schema.ts     # Tahap 2: skema Zod murni + validateLogin (diuji)
│   │   └── topics.ts           # Tahap 3: 12 topik (data statis utk /topik/[slug])
│   ├── components/
│   │   ├── ChatBubble.vue      # props role/content/streaming/createdAt, emit `copy`
│   │   ├── ChatInput.vue       # defineModel + prop `pending` (disabled saat streaming)
│   │   ├── MarkdownAnswer.vue  # marked + DOMPurify → v-html (sanitasi client-only)
│   │   ├── LayoutCard.vue      # named slot #header/#footer + default slot scoped
│   │   ├── ConfirmDialog.vue   # Tahap 4: Teleport + Transition + Escape (useEventListener)
│   │   ├── ToastStack.vue      # Tahap 4: render daftar toast (TransitionGroup)
│   │   └── Counter.vue / Alert.vue  # demo Nuxt Content (dipakai content/*.md)
│   └── plugins/
│       ├── lazy.ts             # direktif v-lazy (IntersectionObserver, universal)
│       ├── vue-query.ts        # Tahap 2: VueQueryPlugin + QueryClient (staleTime 30s)
│       ├── apollo.ts           # Tahap 2: ApolloClient + provideApolloClient (Rick and Morty)
│       ├── auth.client.ts      # Tahap 3: restore session Pinia (client-only)
│       ├── analytics.client.ts # Tahap 3: provide $analytics + hook page:finish
│       └── error-handler.ts    # Tahap 4: config.errorHandler → console.error + toast
├── content/artikel/            # Tahap 3: 2 artikel (prerender via routeRules + crawl)
├── tests/unit/                 # 7 file: stores(14), login-form(10), api-client(7),
│                               # ChatBubble(8), MarkdownAnswer(6), auth-middleware(3),
│                               # useChatStream(5) → 53 test
├── e2e/askvue.spec.ts          # Tahap 4: 4 skenario Playwright (login/chat/persist/admin)
├── playwright.config.ts        # Tahap 4: webServer dev :4321, chromium, baseURL localhost
├── vitest.config.ts            # jsdom, plugin-vue, alias ~ → app/, define import.meta.client
├── content/ + content.config.ts
├── nuxt.config.ts              # modules: content + @pinia/nuxt + persistedstate;
│                               # routeRules ssr:false /katalog, prerender /artikel/**,
│                               # prerender:false /admin; nitro.prerender.crawlLinks
└── package.json                # nuxt ^4.6, vue ^3.5.43, marked, dompurify, tailwindcss ^4.3,
                                # axios, zod ^3, vee-validate + @vee-validate/zod,
                                # @tanstack/vue-query, @apollo/client + @vue/apollo-composable,
                                # graphql ^16, pinia ^4, @pinia/nuxt, pinia-plugin-persistedstate,
                                # @vueuse/core ^15; vitest ^5, @testing-library/vue ^8, jsdom,
                                # @playwright/test ^1.64
```

Belum ada: Cypress (Tahap 5).

## Goals

- [x] Scaffold Tahap 1: Tailwind v4 + halaman `/chat` + bubble list (2026-10-09)
- [x] Unit test Vitest + Vue Testing Library untuk `ChatBubble` & `MarkdownAnswer` — 14/14 lulus
- [x] Streaming jawaban dari Pollinations (`fetch` + `ReadableStream`) — Tahap 2 (2026-10-15)
- [x] Axios interceptor JWT + form login vee-validate/Zod + Vue Query/Apollo — Tahap 2 (2026-10-15)
- [x] Pinia store + middleware auth + routeRules prerender + plugin analytics — Tahap 3 (2026-10-15)
- [x] Transisi/Teleport/v-memo/VueUse/errorHandler → toast + unit test useChatStream + E2E Playwright — Tahap 4 (2026-10-16)
- [ ] Tutup 4 gap roadmap: `options-api`, `cypress`, `vitepress`, `create-vue` — Tahap 5
- [ ] 75 topik `implement` selesai (lihat matriks)
- [ ] Coverage composable/store ≥80% (komponen + api-client + schema + store + middleware + useChatStream)

## Milestones

Ikuti rencana 6 tahap di [[askvue-progress]]:

| Tahap | Fokus | Verifikasi | Status |
|---|---|---|---|
| 1 (minggu 1–2) | Fondasi & template: `ChatBubble`, `LayoutCard`, `MarkdownAnswer` | Unit test VTL lulus | **Selesai (2026-10-09)** — 14/14 test, build + SSR lulus |
| 2 (minggu 3–4) | Data & forms: streaming, axios interceptor JWT, Vue Query, Apollo | Test interceptor + validasi form | **Selesai (2026-10-15)** — 30/30 test (7 interceptor + 9 form), build + SSR 4 rute lulus |
| 3 (minggu 5) | State, routing, SSR: Pinia `chat/user/settings`, `/topik/[slug]`, `/artikel`, middleware auth | Test store + middleware + persist, smoke SSR *(E2E Playwright digeser ke Tahap 4)* | **Selesai (2026-10-15)** — 48/48 test (baru 14 store + 3 middleware), build 40 route prerender, `/admin` 302 |
| 4 (minggu 6) | Kualitas: `v-memo`, error handler → toast, Lighthouse CI | Coverage ≥80% | **Selesai (2026-10-16)** — 53/53 test (baru 5 useChatStream), 4/4 E2E Playwright, build + smoke SSR |
| 5 (minggu 7) | Tutup 4 gap (Options API modul admin, Cypress, `/docs`, playground create-vue) | Gap = 0 | Belum |
| 6 | Rekap peta + sinkron `[[askvue-vue-roadmap]]` | 75 implement selesai | Belum |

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
- **axios 1.20 + interceptor JWT** (Bearer, refresh401 single-flight) *(Tahap 2, aktif)*
- **TanStack Vue Query** + **Apollo Client/vue-apollo** (katalog REST vs GraphQL) *(Tahap 2, aktif)*
- **Zod 3 + vee-validate 4** (`@vee-validate/zod` resolver) *(Tahap 2, aktif)*
- **Pinia 4 + @pinia/nuxt + pinia-plugin-persistedstate** — `chat`/`settings` persist otomatis (`pick`), `user` persist manual via `plugins/auth.client.ts` *(Tahap 3, aktif)*
- **Route middleware auth** + `routeRules` (prerender `/artikel/**` + crawlLinks, `ssr:false /katalog`, `prerender:false /admin`) *(Tahap 3, aktif)*
- **Vitest 5 + Vue Testing Library 8 + jsdom** (53 test) + **Playwright 1.64** (4 E2E, chromium) *(Tahap 4, aktif)*; Cypress (Tahap 5)
- **VueUse 15** — `useDebounceFn` (pencarian topik), `useEventListener` (Escape modal) *(Tahap 4, aktif)*
- **Transition/TransitionGroup/Teleport/v-memo** — bubble, sidebar, toast, ConfirmDialog *(Tahap 4, aktif)*
- Pollinations.ai (SSE streaming), Rick and Morty GraphQL, Wikipedia REST, ReqRes, Nominatim

## Sinkron dengan Wiki

| Dari wiki | Ke AskVue |
|---|---|
| [[askvue-vue-roadmap]] | Peta 82 topik → halaman materi per topik |
| `wiki/concepts/*` (26 halaman terkait Vue, 31 file total) | Teori tiap topik `implement` |
| [[askvue-progress]] | Rencana tahap + progress skill di-update setiap tahap selesai |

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
6. **`gql` tidak diekspor `@vue/apollo-composable`** — build Nuxt gagal dengan
   `MISSING_EXPORT` (rolldown). Fix: `import { gql } from '@apollo/client/core'`
   terpisah dari `import { useQuery } from '@vue/apollo-composable'`.
   Penerapan: [[graphql-with-vue]].
7. **Peer dependency versi spesifik saat instalasi** — `@vee-validate/zod@4.15`
   hanya menerima `zod@^3` (zod 4 jadi `invalid`), `@apollo/client` hanya
   `graphql@^15/^16` (graphql 17 `invalid`). Selalu cek `npm ls <pkg>` sesudah
   install. Penerapan: [[forms-validation]], [[graphql-with-vue]].
8. **Anti-loop refresh 401**: setel `_retry` SEBELUM `await` refresh, dan bagi
   SATU promise refresh antar request bersamaan (single-flight) — tanpa keduanya,
   401 beruntun menghasilkan refresh storm; tanpa `setToken` di demo refresh,
   replay memakai token lama sehingga tampak "gagal padahal refresh sukses".
   Penerapan: [[axios-interceptors]].
9. **Parser SSE harus menyangga potongan baris** — satu `reader.read()` bisa
   berisi beberapa baris penuh + potongan di tengah baris; simpan sisa di buffer
   (`lines.pop()`), proses hanya baris `data:` valid, abaikan `[DONE]` dan baris
   rusak agar satu chunk jelek tidak mematikan seluruh stream.
   Penerapan: [[data-fetching-patterns]] bagian D.
10. **`pinia.use()` sebelum `app.use(pinia)` menahan plugin di antrean `toBeInstalled`** —
    di unit test (tanpa Vue app) plugin persist tidak pernah jalan; `$persist` hilang,
    localStorage kosong. Fix: pasang plugin lalu `createApp({render}).use(pinia)`.
    Penerapan: [[pinia-state-management]] bagian plugin & testing.
11. **Subscriber persist di-flush lewat job queue Vue — assertion harus `await`** —
    setelah mutasi, `localStorage` belum terisi sampai microtask berikutnya; test
    sinkron selalu gagal. Sama halnya stub auto-import Nuxt (`defineNuxtRouteMiddleware`)
    wajib `vi.hoisted` (dieksekusi sebelum import modul middleware).
    Penerapan: [[pinia-state-management]], [[nuxt-routing-middleware]].
12. **Nuxt Content v3: `.all()`/`.first()`, bukan `.find()` (API v2)** — error
    `find is not a function` tertangkap `useAsyncData` sehingga halaman diam-diam
    menampilkan "Belum ada artikel" (200 OK). Frontmatter `date` ada di `meta.date`
    dan **tidak bisa** `.order('date')` (500, kolom tidak ada) → sort di JS.
    Penerapan: [[nuxt-ssr-plugins]] bagian SSG/Nuxt Content.
13. **`routeRules: { '/x/**': { prerender: true } }` tidak mengekspansi child** —
    butuh `nitro.prerender.crawlLinks: true` agar link dari list diikuti; dan
    halaman yang dijaga middleware (`/admin`) harus `prerender: false`, kalau tidak
    ter-build jadi meta-refresh statis — user yang login pun tetap diusir.
    Penerapan: [[nuxt-ssr-plugins]] bagian SSG & routeRules.
14. **Klik Playwright sebelum hydration = native form submission** — listener
    `@submit` belum terpasang saat Vue masih hydrate; browser mengirim GET form
    (URL berubah jadi query string) dan test tampak "login gagal" meski kode benar.
    Fix: `await page.waitForLoadState('networkidle')` setelah `goto` sebelum interaksi.
    Penerapan: [[vue-testing]] bagian E2E.
15. **`useDebounceFn` VueUse menggantikan pola setTimeout manual** — mengembalikan
    fungsi debounced + auto-cleanup saat scope habis (tidak perlu
    `onBeforeUnmount(clearTimeout)`); catatan: paketnya `@vueuse/core` (instalasi
    `vueuse` mentah 404). `useEventListener(window, 'keydown', ...)` juga
    auto-cleanup utk Escape modal. Penerapan: [[vueuse]].
16. **`v-memo` pada `v-for` streaming: bubble lama skip patch** — deps
    `[role, content, streaming]`; tanpa flag `streaming` di deps, bubble asisten
    yang sedang mengetik tidak tampil diperbarui. Menyetel `app.config.errorHandler`
    **mematikan log otomatis Vue** — handler wajib `console.error` sendiri; toast
    global memakai `useState` Nuxt (transient), bukan Pinia.
    Penerapan: [[vue-performance]] bagian v-memo, [[vue-debugging]] bagian D.

## Related

- [[askvue-vue-roadmap]] — peta 82 topik roadmap.sh × proyek ini
- [[askvue-progress]] — rencana 6 tahap & log kemajuan jalur belajar Vue
- [[vue-portfolio]] — proyek Vue lain (portfolio)
- [[frontend-developer]] — tujuan karir
