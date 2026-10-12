---
title: "AskVue × Vue Roadmap (roadmap.sh) — Matriks Implementasi"
type: learning
created: 2026-10-09
updated: 2026-10-09
tags: [vue, nuxt, roadmap, askvue, learning-path, composition-api]
status: active
priority: high
related:
  - "../projects/askvue.md"
  - "../learning/vuejs-fundamentals.md"
  - "../concepts/vue-template-fundamentals.md"
  - "../concepts/template-syntax.md"
  - "../concepts/template-directives.md"
  - "../concepts/single-file-components.md"
  - "../concepts/props.md"
  - "../concepts/component-events.md"
  - "../concepts/component-registration.md"
  - "../concepts/component-v-model.md"
  - "../concepts/fallthrough-attributes.md"
  - "../concepts/custom-directives.md"
  - "../concepts/error-handling.md"
  - "../concepts/template-compilation.md"
---

# AskVue × Vue Roadmap — Matriks Implementasi

Checklist 82 topik **Vue Developer Roadmap 2026 (roadmap.sh/vue)** untuk proyek
**AskVue** — platform belajar berbantuan AI, Nuxt 4 + Vue 3 Composition API.

**Sumber**: `roadmap.sh/vue` (konten diambil 2026-10-09 dari repo
`github.com/kamranahmedse/developer-roadmap`, folder `roadmaps/vue/content/` — 82 topik).

**API publik AskVue**: Pollinations.ai (streaming teks LLM, tanpa key) ·
Rick and Morty GraphQL (`rickandmortyapi.com/graphql`) · Wikipedia REST
(`en.wikipedia.org/api/rest_v1`) · ReqRes (auth JWT) · Nominatim OSM (geocoding).

## Legenda

| Aksi | Arti |
|---|---|
| `implement` | Wajib muncul sebagai kode/fitur di AskVue |
| `gap` | Belum ada di fitur inti — tambah task khusus |
| `baca` | Alternatif library: cukup dipahami, jangan diimplement |
| `coret` | Dicoret dari scope (keputusan pemilik proyek) |

Referensi `[[…]]` = materi sudah dicatat di `wiki/concepts`.

## Ringkasan Cakupan

| Aksi | Jumlah | Keterangan |
|---|---|---|
| `implement` | 71 | Terjawab oleh fitur AskVue |
| `gap` | 4 | `options-api`, `cypress`, `vitepress`, `create-vue` |
| `baca` | 5 | `vuetify`, `quasar`, `element-ui`, `vuelidate`, `formkit` |
| `coret` | 2 | `capacitor`, `mobile-apps` |
| **Total** | **82** | Setelah 4 gap ditutup → 75 implementasi |

## Urutan Baca (1–82)

Nomor = urutan visual [roadmap.sh/vue](https://roadmap.sh/vue). Kolom "Halaman wiki"
= tempat materinya dicatat (kosong = belum ada halaman, umumnya Tahap 2+).
Setiap halaman concepts juga punya penanda `roadmap-order:` + blok "Urutan baca".

### A. Fundamentals (1–20) — seluruhnya sudah ada halaman

| #   | Topik                   | Halaman wiki                                                                   |
| --- | ----------------------- | ------------------------------------------------------------------------------ |
| 1   | templates               | [[template-syntax]] · [[vue-template-fundamentals]] · [[template-compilation]] |
| 2   | components              | [[component-registration]] · [[single-file-components]]                        |
| 3   | conditional-rendering   | [[template-directives]]                                                        |
| 4   | rendering-lists         | [[template-directives]]                                                        |
| 5   | binding-events          | [[template-syntax]] · [[event-handling]]                                       |
| 6   | events                  | [[component-events]]                                                           |
| 7   | event-handling          | [[event-handling]]                                                             |
| 8   | input-bindings          | [[template-syntax]] · [[component-v-model]]                                    |
| 9   | computed-properties     | [[reactivity-fundamentals]]                                                    |
| 10  | watchers                | [[reactivity-fundamentals]]                                                    |
| 11  | lifecycle-hooks         | [[lifecycle-hooks]]                                                            |
| 12  | single-file-components  | [[single-file-components]]                                                     |
| 13  | attribute-inheritance   | [[fallthrough-attributes]]                                                     |
| 14  | component-registration  | [[component-registration]]                                                     |
| 15  | props                   | [[props]]                                                                      |
| 16  | slots                   | [[slots]]                                                                      |
| 17  | provide--inject         | [[provide-inject]]                                                             |
| 18  | inline--method-handlers | [[event-handling]]                                                             |
| 19  | global-properties       | [[global-properties]]                                                          |
| 20  | async-components        | [[async-components]]                                                           |

### B. Template & Directives (21–40) — sudah ada halaman

| # | Topik | Halaman wiki |
|---|---|---|
| 21 | directives | [[template-directives]] |
| 22–24 | v-if / v-else / v-else-if | [[template-directives]] |
| 25 | v-for | [[template-directives]] |
| 26 | v-show | [[template-directives]] |
| 27 | v-model | [[template-directives]] · [[component-v-model]] |
| 28 | v-on | [[template-directives]] · [[event-handling]] |
| 29 | v-bind | [[template-directives]] · [[template-syntax]] |
| 30 | v-text | [[template-directives]] |
| 31 | v-html | [[template-directives]] |
| 32 | v-slot | [[template-directives]] · [[slots]] |
| 33 | v-once | [[template-directives]] |
| 34 | v-pre | [[template-directives]] |
| 35 | v-cloak | [[template-directives]] |
| 36 | event-modifiers | [[template-directives]] · [[event-handling]] |
| 37 | key-modifiers | [[template-directives]] · [[event-handling]] |
| 38 | mouse-button-modifiers | [[template-directives]] · [[event-handling]] |
| 39 | modifiers | [[template-directives]] · [[event-handling]] |
| 40 | custom-directives | [[custom-directives]] |

### C–H (41–82) — Tahap 2 ke atas, halaman menyusul

| # | Topik | Aksi | Catatan |
|---|---|---|---|
| 41 | composition-api | implement | prasyarat sudah ada: [[reactivity-fundamentals]] |
| 42 | options-api | **gap** | ditutup di Tahap 5 |
| 43–48 | api-calls, api-styles, fetch, axios, apollo, tanstack-query | implement | Tahap 2 |
| 49–51 | forms, forms-handling, vee-validate | implement | Tahap 2 |
| 52–53 | vuelidate, formkit | **baca** | alternatif, tidak diimplement |
| 54–62 | state-management, pinia, vue-router, routing, ssr, ssg, app-configurations, nuxtjs, plugins | implement | Tahap 3; sebagian tersentuh [[global-properties]], [[provide-inject]], [[lifecycle-hooks]] |
| 63–66 | tailwind-css, transition, transition-group, teleport-components | implement | Tahap 4 (tailwind masuk praktik Tahap 1) |
| 67–69 | vuetify, quasar, element-ui | **baca** | alternatif UI |
| 70–72 | performance, optimizing-renders, debugging | implement | Tahap 4 |
| 73 | error--warn-handler | implement | sudah ada: [[error-handling]] |
| 74–76 | vitest, vue-testing-library, playwright | implement | Tahap 4 |
| 77 | cypress | **gap** | ditutup di Tahap 5 |
| 78 | vueuse | implement | Tahap 4 |
| 79–80 | vitepress, create-vue | **gap** | ditutup di Tahap 5 |
| 81–82 | mobile-apps, capacitor | **coret** | di luar scope |

---

## A. Fundamentals (20 topik)

| Topik | Aksi | Tugas di AskVue / referensi |
|---|---|---|
| templates | implement | `[[template-syntax]]`, `[[vue-template-fundamentals]]` |
| components | implement | Struktur halaman: `ChatView`, `LessonCard`, `MarkdownAnswer` |
| conditional-rendering | implement | `v-if`/`v-else` state loading/error/streaming · `[[template-directives]]` |
| rendering-lists | implement | `v-for` daftar pesan & daftar topik (key wajib) |
| binding-events | implement | `v-on` handler kirim pesan, shortcut `@click` |
| events | implement | Custom emit: `ChatInput` → `@send`, `@retry` · `[[component-events]]` |
| event-handling | implement | Debounce search topik, handler tombol stop-stream |
| input-bindings | implement | `v-model` pada textarea prompt · `[[template-syntax]]` |
| computed-properties | implement | `computed` total token/jawaban ter-rangkum |
| watchers | implement | `watch` query pencarian (debounced), `watchEffect` untuk theme |
| lifecycle-hooks | implement | `onMounted` muat riwayat chat, `onBeforeUnmount` tutup stream |
| single-file-components | implement | Seluruh app SFC `<script setup>` · `[[single-file-components]]` |
| attribute-inheritance | implement | `inheritAttrs: false` + `v-bind="$attrs"` pada `BaseModal` · `[[fallthrough-attributes]]` |
| component-registration | implement | Global: komponen Nuxt auto-import; lokal: register manual 1× · `[[component-registration]]` |
| props | implement | Props tipe + default pada `ChatBubble` · `[[props]]` |
| slots | implement | Named & scoped slot pada `LayoutCard` (default/empty/footer) |
| provide--inject | implement | `provide/inject` theme + feature flag lintas layout |
| inline--method-handlers | implement | `@click="count++"` di komponen kecil (sadari keberadaannya) |
| global-properties | implement | Plugin Nuxt: `app.config.globalProperties.$analytics` |
| async-components | implement | `defineAsyncComponent` editor Markdown + `<Suspense>` loader |

## B. Template & Directives (20 topik)

| Topik | Aksi | Tugas / referensi |
|---|---|---|
| directives | implement | Pemahaman sintaks directive · `[[template-directives]]` |
| v-if / v-else / v-else-if | implement | State empty/loading/error pada panel jawaban |
| v-for | implement | List riwayat percakapan (key = id) |
| v-show | implement | Toggle sidebar topik (frekuensi tinggi) |
| v-model | implement | Custom `v-model` pada `MarkdownToggle` · `[[component-v-model]]` |
| v-on | implement | Shortcut `@`, `@submit.prevent` pada form |
| v-bind | implement | `:src`, `:href`, `:class` dinamis |
| v-text / v-html | implement | `v-html` render markdown jawaban **+ DOMPurify** (wajib sanitasi) |
| v-slot | implement | Scoped slot daftar topik (akses progress per item) |
| v-once / v-pre / v-cloak | implement | Pakai alami: `v-once` statis, `v-pre` blok kode, `v-cloak` anti-FOUC |
| event-modifiers | implement | `.prevent`, `.stop`, `.capture` |
| key-modifiers | implement | `.enter` kirim pesan, `.esc` tutup modal |
| mouse-button-modifiers | implement | `.right` context menu topik |
| modifiers | implement | `.trim`/`.number`/`.lazy` pada input |
| custom-directives | implement | `v-lazy` gambar, `v-copy` salin kode, `v-tooltip` · `[[custom-directives]]` |

## C. API Styles & Data (8 topik)

| Topik | Aksi | Tugas |
|---|---|---|
| composition-api | implement | `<script setup>` + `ref/reactive/computed/watch` di semua fitur |
| options-api | **gap** | 1 modul legacy sengaja dibuat dengan Options API (mis. `AdminReport.vue`) + catatan kapan dipakai |
| api-calls | implement | Nitro `$fetch` (server) + `$fetch` client |
| api-styles | implement | REST (Wikipedia, ReqRes) vs GraphQL (Rick and Morty) — dokumentasikan perbedaan |
| fetch | implement | `fetch` native untuk streaming Pollinations (`ReadableStream`) |
| axios | implement | Axios instance + interceptor token (ReqRes JWT) sebagai perbandingan `$fetch` |
| apollo | implement | `@vue/apollo-composable` untuk query katalog topik GraphQL |
| tanstack-query | implement | `@tanstack/vue-query` cache topik/riwayat + `staleTime` |

## D. Forms (5 topik)

| Topik | Aksi | Tugas |
|---|---|---|
| forms | implement | Form login + form feedback/user name |
| forms-handling | implement | Submit async, error binding, disabled state saat streaming |
| vee-validate | implement | `vee-validate` + Zod schema (login, validasi prompt) |
| vuelidate | **baca** | Alternatif — cukup dibaca, tidak diimplement |
| formkit | **baca** | Alternatif — cukup dibaca, tidak diimplement |

## E. State, Routing, SSR (9 topik)

| Topik | Aksi | Tugas |
|---|---|---|
| state-management | implement | Pemisahan: server state (query) vs client state (Pinia) |
| pinia | implement | Store `chat`, `user`, `settings` (+ `persist` untuk preferensi) |
| vue-router | implement | Nuxt pages = Vue Router (auto) — pahami `navigateTo` |
| routing | implement | `/chat`, `/topik/[slug]`, `/artikel`, `/admin` |
| ssr | implement | Default Nuxt: komponen di-render server |
| ssg | implement | `routeRules: { '/artikel/**': { prerender: true } }` |
| app-configurations | implement | `nuxt.config` (runtimeConfig, modules, routeRules) |
| nuxtjs | implement | Inti proyek: Nitro, server routes, auto-import, middleware auth |
| plugins | implement | Plugin Nuxt: `analytics.client.ts`, `apollo.ts`, `auth.ts` |

## F. UI & Effects (7 topik)

| Topik | Aksi | Tugas |
|---|---|---|
| tailwind-css | implement | Tailwind v4 — satu sistem styling proyek |
| transition | implement | Fade/slide bubble chat baru |
| transition-group | implement | Animasi daftar riwayat saat item ditambah/dihapus |
| teleport-components | implement | `<Teleport to="body">` untuk modal shortcut & theme picker |
| vuetify | **baca** | Alternatif UI lib — tidak dipakai (pilih Tailwind) |
| quasar | **baca** | Alternatif UI lib — tidak dipakai |
| element-ui | **baca** | Alternatif (Vue 2 era) — tidak dipakai |

## G. Performance & Quality (8 topik)

| Topik | Aksi | Tugas |
|---|---|---|
| performance | implement | Lighthouse CI budget, `usePerformanceObserver`, bundle analysis |
| optimizing-renders | implement | `v-memo` list topik, `shallowRef`, virtual list untuk riwayat panjang |
| debugging | implement | Vue DevTools + Nuxt DevTools, source maps dev |
| error--warn-handler | implement | `app.config.errorHandler` + Nuxt `onError` → toast + log · `[[error-handling]]` |
| vitest | implement | Unit test composable `useChatStream`, store Pinia, `lib/sanitize` |
| vue-testing-library | implement | Component test `ChatBubble`, `MarkdownAnswer` |
| playwright | implement | E2E: login → kirim pesan → streaming tampil → simpan riwayat |
| cypress | **gap** | 1 spec Cypress untuk alur auth (atau catat keputusan: Playwright saja) |

## H. Platform & Tooling (5 topik)

| Topik | Aksi | Tugas |
|---|---|---|
| vueuse | implement | `useDark`, `useDebounceFn`, `useIntersectionObserver`, `useStorage` |
| vitepress | **gap** | Folder `/docs` — situs dokumentasi AskVue (komponen + API + arsitektur) |
| create-vue | **gap** | 1 app kecil via `create-vue` (Vite SPA murni) sebagai playground pembanding Nuxt |
| mobile-apps | **coret** | Tidak diimplementasikan |
| capacitor | **coret** | Tidak diimplementasikan |

---

## Cara Kerja: Teori ↔ Praktik (dual-loop)

Proyek AskVue **adalah** kendaraan belajar — setiap iterasi menghasilkan dua hal
yang saling mengunci: halaman materi di `wiki/concepts` dan kode di AskVue.

Siklus per iterasi (±1 minggu, satu tahap di bawah):

1. **Ambil topik** dari matriks di atas (sesuai tahap)
2. **Teori** — baca materi resmi roadmap (vuejs.org guide, Nuxt docs) → rangkum
   jadi halaman baru di `wiki/concepts/` (atau perbarui yang sudah ada)
3. **Praktik** — implementasikan topik itu sebagai fitur nyata di AskVue
4. **Verifikasi** — tulis test (Vitest / Vue Testing Library) untuk fitur itu
5. **Sinkron** — centang matriks, tambah Progress Log, perbarui `[[vuejs-fundamentals]]`

Aturan: **tidak menambah kode fitur tanpa halaman konsep, dan tidak menulis
konsep tanpa dipraktikkan di AskVue.**

## Rencana 6 Tahap (Teori + Praktik)

### Tahap 1 — Fondasi & Template (minggu 1–2) · grup A + B

| Teori (topik roadmap)                                                                      | Halaman concepts                                                                             | Praktik AskVue                                                                          |
| ------------------------------------------------------------------------------------------ | -------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------- |
| templates, conditional-rendering, rendering-lists, binding-events, events                  | sudah ada: `[[template-syntax]]`, `[[template-directives]]`, `[[vue-template-fundamentals]]` · **baru**: `[[event-handling]]` | Scaffold Nuxt 4 + Tailwind; halaman `/chat` dengan bubble list                          |
| single-file-components, component-registration, props                                      | sudah ada: `[[single-file-components]]`, `[[component-registration]]`, `[[props]]`           | Komponen `ChatBubble` (props tipe + emit `@copy`)                                       |
| slots, provide--inject, attribute-inheritance, async-components                            | **baru**: `[[slots]]`, `[[provide-inject]]`, `[[async-components]]` · sudah ada: `[[fallthrough-attributes]]` | `LayoutCard` (named/scoped slot), `defineAsyncComponent` editor markdown + `<Suspense>` |
| computed-properties, watchers, lifecycle-hooks, inline--method-handlers, global-properties | **baru**: `[[reactivity-fundamentals]]`, `[[lifecycle-hooks]]`, `[[global-properties]]` (inline-handler di `[[event-handling]]`) | `computed` ringkasan sesi, `watch` debounce pencarian, `onMounted` muat riwayat         |
| directives + v-* + modifiers + custom-directives                                           | sudah ada: `[[template-directives]]` (diperdalam: v-text, v-html, v-cloak, modifier lengkap), `[[custom-directives]]` | `v-html` markdown + DOMPurify, `v-lazy`, `@keydown.enter` kirim pesan                   |

**Verifikasi Tahap 1**: unit test `ChatBubble` & `MarkdownAnswer` (Vitest + VTL) lulus.
**Status 2026-10-09**: teori (topik 1–40) dan praktik Tahap 1 selesai — 14/14 unit test
lulus, build + SSR bersih. Sisa: `defineAsyncComponent` + `<Suspense>` (editor markdown).

### Tahap 2 — Data & Forms (minggu 3–4) · grup C + D

| Teori                                                            | Halaman concepts                                                | Praktik AskVue                                                   |
| ---------------------------------------------------------------- | --------------------------------------------------------------- | ---------------------------------------------------------------- |
| composition-api (ref/computed/watch deep), api-calls, api-styles | **baru**: `composition-api.md`, `data-fetching-patterns.md`     | Streaming jawaban Pollinations via `fetch` + `ReadableStream`    |
| fetch vs axios                                                   | **baru**: `axios-interceptors.md`                               | Axios instance + interceptor JWT (ReqRes), perbandingan `$fetch` |
| tanstack-query, apollo                                           | **baru**: `vue-query.md`, `graphql-with-vue.md`                 | Cache katalog topik (Vue Query) + query GraphQL Rick and Morty   |
| options-api                                                      | **baru**: `options-api-vs-composition.md`                       | *(masuk Tahap 5 — dipakai untuk modul admin)*                    |
| forms, forms-handling, vee-validate                              | **baru**: `forms-validation.md`                                 | Form login + validasi Zod, state error/disabled saat streaming   |
| vuelidate, formkit                                               | cukup `baca` — catat di `forms-validation.md` bagian alternatif | tidak diimplement                                                |

**Verifikasi Tahap 2**: test interceptor refresh token + test validasi form gagal/sukses.

### Tahap 3 — State, Routing & SSR (minggu 5) · grup E

| Teori | Halaman concepts | Praktik AskVue |
|---|---|---|
| state-management, pinia | **baru**: `pinia-state-management.md` | Store `chat` + `user` + `settings` (persist preferensi) |
| vue-router, routing | **baru**: `nuxt-routing-middleware.md` | `/chat`, `/topik/[slug]`, `/artikel`, `/admin` + middleware auth |
| ssr, ssg, app-configurations, nuxtjs, plugins | **baru**: `nuxt-ssr-plugins.md` | `routeRules` prerender `/artikel/**`, plugin `analytics.client.ts` + `auth.ts` |

**Verifikasi Tahap 3**: E2E Playwright login → chat → riwayat tersimpan.

### Tahap 4 — Kualitas & Performa (minggu 6) · grup G

| Teori | Halaman concepts | Praktik AskVue |
|---|---|---|
| performance, optimizing-renders | **baru**: `vue-performance.md` | `v-memo` daftar topik, virtual list riwayat, bundle analysis |
| debugging, error--warn-handler | sudah ada: `[[error-handling]]` · **baru**: `vue-debugging.md` | `app.config.errorHandler` → toast + log |
| vitest, vue-testing-library, playwright | **baru**: `vue-testing.md` | Test composable `useChatStream`, store, E2E alur chat |

**Verifikasi Tahap 4**: coverage composable/store ≥80%, Lighthouse CI pass.

### Tahap 5 — Tutup 4 Gap (minggu 7)

| Gap | Halaman concepts | Praktik AskVue |
|---|---|---|
| options-api | `options-api-vs-composition.md` (selesai dari Tahap 2) | Modul `/admin/report` sengaja ditulis dengan Options API |
| cypress | catatan perbandingan di `vue-testing.md` | 1 spec Cypress alur auth |
| vitepress | — | Folder `/docs` — dokumentasi komponen AskVue |
| create-vue | — | Playground Vite SPA murni (pembanding Nuxt) |

### Tahap 6 — Review & Rekap

- [ ] Rekap matriks: target **75 topik `implement` + 5 `baca`** selesai
- [ ] Sinkronkan `[[vuejs-fundamentals]]` (progress skill) dan `wiki/index.md`
- [ ] Catat sisa gap / materi lanjutan di Progress Log

## Progress Log

### 2026-10-09
- Fetch `roadmap.sh/vue` (82 topik) dari repo GitHub roadmap.sh (halaman utama hanya SVG, konten diambil dari `roadmaps/vue/content/`)
- Keputusan: proyek **AskVue** (Nuxt 4 + Composition API) sebagai kendaraan seluruh materi
- Dicoret: `capacitor`, `mobile-apps` · Alternatif baca-saja: Vuetify/Quasar/Element UI, Vuelidate, FormKit
- Gap teridentifikasi: `options-api`, `cypress`, `vitepress`, `create-vue`
- Diselaraskan dengan 12 halaman di `wiki/concepts` (lihat kolom referensi)

### 2026-10-09 (Tahap 1 — teori selesai)
- Konvensi baru: halaman concepts wajib **lengkap & detail** per dokumentasi resmi Vue/Nuxt (lihat `wiki/conventions.md`)
- 7 halaman concepts baru: `[[slots]]` (766), `[[provide-inject]]` (623), `[[async-components]]` (642),
  `[[reactivity-fundamentals]]` (711), `[[lifecycle-hooks]]` (813), `[[event-handling]]` (791),
  `[[global-properties]]` (693)
- `[[template-directives]]` diperdalam (+343 baris): v-text, v-html, v-cloak, modifier lengkap
  (event/key/mouse/.exact), contoh `.sync` Vue 2 yang basi diperbaiki
- Penanda urutan baca `roadmap-order:` + blok "Urutan baca" di semua halaman concepts (1–40 tercakup);
  daftar nominal 1–82 ada di bagian **Urutan Baca (1–82)** halaman ini

### 2026-10-09 (Tahap 1 — praktik selesai)
Repo `Documents/work/my_project/askvue`:

| Baris rencana Tahap 1 | Implementasi | Topik roadmap terpasang |
|---|---|---|
| Scaffold Nuxt 4 + Tailwind; `/chat` bubble list | Tailwind v4 via `@tailwindcss/vite`, `app/pages/chat.vue` (sidebar topik `v-show`, list `v-for` + key, empty state `v-if/v-else`) | 1–4, tailwind-css, routing |
| `ChatBubble` (props tipe + emit `@copy`) | `app/components/ChatBubble.vue` + tombol Salin + indikator streaming | 6, 15, 20 |
| `LayoutCard` slot, `defineAsyncComponent` + `<Suspense>` | `LayoutCard.vue` (#header/#footer + default slot scoped). `defineAsyncComponent`/`<Suspense>` **belum** (butuh modul editor markdown — dijadwalkan Tahap 1 lanjutan/Tahap 2) | 16, 17, 20 (sebagian) |
| `computed` ringkasan, `watch` debounce, `onMounted` riwayat | `sessionSummary` computed; debounce pencarian topik 250 ms; riwayat localStorage di `onMounted` + persist via `watch deep` | 9, 10, 11, 18, 19 |
| `v-html` + DOMPurify, `v-lazy`, `@keydown.enter` | `MarkdownAnswer.vue` (marked + DOMPurify, sanitasi client-side), `plugins/lazy.ts` direktif `v-lazy` (IntersectionObserver), `ChatInput.vue` Enter kirim / Shift+Enter newline | 31, 40, 28, 37 |

**Verifikasi**: `npm test` → **14/14 lulus** (ChatBubble 8, MarkdownAnswer 6);
`npm run build` sukses (8.7 d); SSR `/chat`, `/`, `/about` → 200 tanpa error.
Sisa Tahap 1: `defineAsyncComponent` + `<Suspense>` untuk editor markdown.


## Related

- [[askvue]] — halaman proyek AskVue (status, milestones, path repo)
- [[vuejs-fundamentals]] — jalur belajar Vue yang sedang berjalan
- [[vue-portfolio]] — proyek Vue sebelumnya
- [[frontend-developer]] — tujuan karir
