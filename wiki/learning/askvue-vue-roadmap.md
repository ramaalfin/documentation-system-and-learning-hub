---
title: "AskVue × Vue Roadmap (roadmap.sh) — Matriks Implementasi"
type: learning
created: 2026-10-09
updated: 2026-10-29
tags: [vue, nuxt, roadmap, askvue, learning-path, composition-api, pzn-style]
status: active
priority: high
related:
  - "../projects/askvue.md"
  - "../entities/programmer-zaman-now.md"
  - "../sources/tutorial-vuejs-dasar-pzn.md"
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

Halo teman-teman! 👋 Sebelum lihat tabelnya, mari jawab dua pertanyaan dulu —
biar kita tahu *kenapa* halaman ini ada.

**Kenapa sih butuh peta belajar Vue, padahal tinggal buka vuejs.org?**
Karena dokumentasi resmi itu *kamus*, bukan *buku kursus*. Kamus bagus kalau
sudah tahu mau cari apa; kalau belum, Anda malah tenggelam. Dan di kerja
nyata, teman-teman pasti pernah lihat 5 orang di satu tim pakai 5 gaya Vue
berbeda — itu karena tiap orang belajar sendiri-sendiri tanpa standar.
Peta ini fungsinya **standarisasi**: satu urutan, satu acuan, agar ilmu yang
didapat bisa dipakai bareng-bareng di tim.

**Kenapa belajar lewat proyek (AskVue), bukan sekadar nonton video?**
Analoginya seperti belajar renang: mendengarkan penjelasan 10 jam tidak
membuat Anda bisa renang — harus terjun. Di materi Vue kelas
[[tutorial-vuejs-dasar-pzn]] ( Programmer Zaman Now), Eko menyebutnya **3 hal
penting front-end: komponen, routing, dan state management**. Nah, ketiganya
dipelajari di sini dengan cara dipakai langsung di kode nyata — itulah proyek
**AskVue**: platform belajar berbantuan AI, Nuxt 4 + Vue 3 Composition API.

Kalau teman-teman mau jalur tontonan yang urut dan ramah pemula, saksikan
dulu kelas [[tutorial-vuejs-dasar-pzn]] dari awal sampai habis, sambil
praktik di halaman ini. Video = pendengarannya, halaman ini = peta
praktiknya, halaman `wiki/concepts` = kamusnya. Ketiganya saling melengkapi.

Checklist 82 topik **Vue Developer Roadmap 2026 (roadmap.sh/vue)** untuk
proyek AskVue — dari "kenapa template kayak gini" sampai "kapan pakai
virtual list". Semua materi teknis lengkap ada di halaman concepts; halaman
ini yang mengatur *urutan* dan *konteks kerjanya*.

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

### C–H (41–82) — Tahap 2 ke atas

| # | Topik | Aksi | Catatan |
|---|---|---|---|
| 41 | composition-api | [[composition-api]] | selesai (teori); prasyarat: [[reactivity-fundamentals]] |
| 42 | options-api | **gap** | teori selesai: [[options-api-vs-composition]]; praktik ditutup di Tahap 5 |
| 43–45 | api-calls, api-styles, fetch | [[data-fetching-patterns]] | selesai (teori) |
| 46 | axios | [[axios-interceptors]] | selesai (teori) |
| 47 | apollo | [[graphql-with-vue]] | selesai (teori) |
| 48 | tanstack-query | [[vue-query]] | selesai (teori) |
| 49–51 | forms, forms-handling, vee-validate | [[forms-validation]] | selesai (teori) |
| 52–53 | vuelidate, formkit | **baca** | alternatif — ringkasan di [[forms-validation]] bagian E |
| 54–55 | state-management, pinia | [[pinia-state-management]] | selesai (teori Tahap 3) |
| 56–57 | vue-router, routing | [[nuxt-routing-middleware]] | selesai (teori Tahap 3) |
| 58–62 | ssr, ssg, app-configurations, nuxtjs, plugins | [[nuxt-ssr-plugins]] | selesai (teori Tahap 3); sebagian tersentuh [[global-properties]], [[provide-inject]], [[lifecycle-hooks]] |
| 63–66 | tailwind-css, transition, transition-group, teleport-components | [[tailwind-css]] · [[vue-transitions]] · [[teleport-dynamic-components]] | **selesai (teori + praktik Tahap 4**; tailwind praktik Tahap 1; transisi/teleport praktik Tahap 4; #67–69 baca ringkas di [[tailwind-css]] bagian H) |
| 67–69 | vuetify, quasar, element-ui | **baca** | ringkasan di [[tailwind-css]] bagian H |
| 70–72 | performance, optimizing-renders, debugging | [[vue-performance]] · [[vue-debugging]] | **selesai (teori + praktik Tahap 4**; v-memo, errorHandler→toast) |
| 73 | error--warn-handler | sudah ada: [[error-handling]] · ringkas di [[vue-debugging]] | **selesai (teori + praktik Tahap 4**; plugin error-handler + ToastStack) |
| 74–76 | vitest, vue-testing-library, playwright | [[vue-testing]] | **selesai (teori + praktik Tahap 4**; test useChatStream + 4 E2E Playwright) |
| 77 | cypress | **gap** | ditutup di Tahap 5 |
| 78 | vueuse | [[vueuse]] | **selesai (teori + praktik Tahap 4**; useDebounceFn + useEventListener) |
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

Nah, sekarang bagaimana cara belajarnya? Seperti gaya kelas
[[tutorial-vuejs-dasar-pzn]]: **langsung praktik dulu, teori menyusul di
atas proyek yang hidup** — bukan sebaliknya. Proyek AskVue *adalah* kendaraan
belajar: setiap iterasi menghasilkan dua hal yang saling mengunci, halaman
materi di `wiki/concepts` dan kode di AskVue. Kenapa harus dua-duanya?
Karena menulis konsep tanpa mempraktikkan = hafalan yang lupa seminggu
kemudian; menulis kode tanpa paham konsepnya = copy-paste yang tidak paham
kenapa jalan.

Siklus per iterasi (±1 minggu, satu tahap di bawah):

1. **Ambil topik** dari matriks di atas (sesuai tahap) — sambil tonton bagian
   video yang relevan di [[tutorial-vuejs-dasar-pzn]] kalau butuh penjelasan
   verbal
2. **Teori** — baca materi resmi roadmap (vuejs.org guide, Nuxt docs) → rangkum
   jadi halaman baru di `wiki/concepts/` (atau perbarui yang sudah ada)
3. **Praktik** — implementasikan topik itu sebagai fitur nyata di AskVue
4. **Verifikasi** — tulis test (Vitest / Vue Testing Library) untuk fitur itu
5. **Sinkron** — centang matriks, tambah Progress Log di halaman ini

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
**Status teori 2026-10-09**: 7 halaman concepts Tahap 2 selesai (total 7.258 baris) —
`[[composition-api]]` (880), `[[options-api-vs-composition]]` (723), `[[data-fetching-patterns]]` (1.171),
`[[axios-interceptors]]` (1.080), `[[graphql-with-vue]]` (1.183), `[[vue-query]]` (896),
`[[forms-validation]]` (1.325). Rantai "Urutan baca" #41→#53 tersambung penuh.
**Status praktik 2026-10-15**: selesai — 30/30 test, build + SSR 4 rute lulus (tabel di Progress Log).

### Tahap 3 — State, Routing & SSR (minggu 5) · grup E

| Teori | Halaman concepts | Praktik AskVue |
|---|---|---|
| state-management, pinia | **baru**: `pinia-state-management.md` | Store `chat` + `user` + `settings` (persist preferensi) |
| vue-router, routing | **baru**: `nuxt-routing-middleware.md` | `/chat`, `/topik/[slug]`, `/artikel`, `/admin` + middleware auth |
| ssr, ssg, app-configurations, nuxtjs, plugins | **baru**: `nuxt-ssr-plugins.md` | `routeRules` prerender `/artikel/**`, plugin `analytics.client.ts` + `auth.ts` |

**Verifikasi Tahap 3** *(disesuaikan 2026-10-15 — keputusan pemilik wiki)*:
test integrasi Vitest (store Pinia + middleware auth + persist riwayat) + smoke SSR.
E2E Playwright login → chat → riwayat **digeser ke Tahap 4** bersama teorinya (topik #74–76) —
alasan: aturan dual-loop, teori Playwright belum punya halaman konsep.
**Status praktik 2026-10-15**: selesai — 48/48 test, build 40 route ter-prerender
(crawlLinks), smoke produksi `/admin` → 302 login (tabel di Progress Log).

### Tahap 4 — Kualitas & Performa (minggu 6) · grup G

| Teori | Halaman concepts | Praktik AskVue |
|---|---|---|
| tailwind-css, transition, transition-group, teleport-components | **baru**: `tailwind-css.md`, `vue-transitions.md`, `teleport-dynamic-components.md` (#67–69 baca ringkas di `tailwind-css.md` bagian H) | ✅ TransitionGroup bubble + Transition sidebar/toast, `ConfirmDialog` Teleport hapus riwayat (tailwind sudah dari Tahap 1) |
| performance, optimizing-renders | **baru**: `vue-performance.md` | ✅ `v-memo` bubble streaming (virtual list & bundle analysis di luar scope demo) |
| debugging, error--warn-handler | sudah ada: `[[error-handling]]` · **baru**: `vue-debugging.md` | ✅ `plugins/error-handler.ts` → `console.error` + toast global `useToast`/`ToastStack` |
| vitest, vue-testing-library, playwright | **baru**: `vue-testing.md` | ✅ `tests/unit/useChatStream.spec.ts` (5 test, mock ReadableStream SSE) + `e2e/askvue.spec.ts` (4 skenario: login, chat mock, persist reload, guard admin) |
| vueuse | **baru**: `vueuse.md` | ✅ `useDebounceFn` pencarian topik, `useEventListener` Escape modal |

**Verifikasi Tahap 4 (tercapai)**: 53/53 unit test, 4/4 E2E Playwright, build sukses + smoke SSR.
*Lighthouse CI & coverage ≥80%*: belum — jadi sisa tindak lanjut setelah Tahap 5.

### Tahap 5 — Tutup 4 Gap (minggu 7)

| Gap | Halaman concepts | Praktik AskVue |
|---|---|---|
| options-api | `options-api-vs-composition.md` (selesai dari Tahap 2) | Modul `/admin/report` sengaja ditulis dengan Options API |
| cypress | catatan perbandingan di `vue-testing.md` | 1 spec Cypress alur auth |
| vitepress | — | Folder `/docs` — dokumentasi komponen AskVue |
| create-vue | — | Playground Vite SPA murni (pembanding Nuxt) |

### Tahap 6 — Review & Rekap

- [ ] Rekap matriks: target **75 topik `implement` + 5 `baca`** selesai
- [ ] Sinkronkan `wiki/index.md` dan cek kesehatan link (`scripts/health.sh`)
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
| `LayoutCard` slot, `defineAsyncComponent` + `<Suspense>` | `LayoutCard.vue` (#header/#footer + default slot scoped). `defineAsyncComponent`/`<Suspense>` **belum** (butuh modul editor markdown — digeser ke Tahap 3) | 16, 17, 20 (sebagian) |
| `computed` ringkasan, `watch` debounce, `onMounted` riwayat | `sessionSummary` computed; debounce pencarian topik 250 ms; riwayat localStorage di `onMounted` + persist via `watch deep` | 9, 10, 11, 18, 19 |
| `v-html` + DOMPurify, `v-lazy`, `@keydown.enter` | `MarkdownAnswer.vue` (marked + DOMPurify, sanitasi client-side), `plugins/lazy.ts` direktif `v-lazy` (IntersectionObserver), `ChatInput.vue` Enter kirim / Shift+Enter newline | 31, 40, 28, 37 |

**Verifikasi**: `npm test` → **14/14 lulus** (ChatBubble 8, MarkdownAnswer 6);
`npm run build` sukses (8.7 d); SSR `/chat`, `/`, `/about` → 200 tanpa error.
Sisa Tahap 1: `defineAsyncComponent` + `<Suspense>` untuk editor markdown.


### 2026-10-09 (Tahap 2 — teori selesai)
- 7 halaman concepts baru (semua dengan blok "Urutan baca" #41–#53, frontmatter `roadmap-order`):
  `[[composition-api]]` (880) · `[[options-api-vs-composition]]` (723, gap #42 — praktik Tahap 5) ·
  `[[data-fetching-patterns]]` (1.171, #43–45) · `[[axios-interceptors]]` (1.080, #46) ·
  `[[graphql-with-vue]]` (1.183, #47) · `[[vue-query]]` (896, #48) · `[[forms-validation]]` (1.325, #49–53)
- URL resmi diverifikasi; koreksi dicatat di bagian Sumber masing-masing (MDN `Using_Fetch`, apollo
  v4 `/guide-composable/*`, tanstack `reference/functions/useQuery`, vee-validate `logaretm.com/v4`)
- Referensi silang basi di `[[custom-directives]]`, `[[data-fetching-patterns]]`, `[[axios-interceptors]]`,
  `[[graphql-with-vue]]`, `[[vue-query]]` diperbarui (teks "belum ada halaman" → wikilink)
- `wiki/index.md`: seksi baru "8. API, Data & Forms" (seksi lama 8–9 digeser ke 9–10)
- Endpoints praktik terverifikasi via curl: Pollinations `POST /openai` (SSE `data: {...}` delta),
  ReqRes `POST /api/login` (200 + token), Rick and Morty GraphQL `characters(page:1)` (tanpa `limit`)
- Berikutnya: praktik Tahap 2 di repo AskVue (streaming, axios JWT, Vue Query, GraphQL, form login Zod)

### 2026-10-15 (Tahap 2 — praktik selesai)
Repo `Documents/work/my_project/askvue` (deps baru: axios, zod ^3, vee-validate + @vee-validate/zod,
@tanstack/vue-query, @apollo/client + @vue/apollo-composable, graphql ^16):

| Baris rencana Tahap 2 | Implementasi | Topik roadmap terpasang |
|---|---|---|
| Streaming Pollinations `fetch` + `ReadableStream` | `app/composables/useChatStream.ts` (parser SSE buffer-based + `onChunk` inkremental + AbortController); `chat.vue` memakainya, fallback balasan canned bila gagal | 43, 45 |
| Axios instance + interceptor JWT (ReqRes) | `app/utils/api-client.ts` — pabrik `createApiClient`: request Bearer, response 401 → refresh single-flight + replay `_retry`; `app/composables/useAuth.ts` (login/logout/stand-in refresh) | 46, 44 |
| Form login + validasi Zod | `app/utils/login-schema.ts` (skema Zod murni + `validateLogin`) + `app/pages/login.vue` (`useForm`/`useField`, resolver `@vee-validate/zod`, error `aria-invalid`/`role=alert`, anti double-submit) | 49, 50, 51 (52–53 baca) |
| Cache katalog topik (Vue Query) | `app/plugins/vue-query.ts` (QueryClient, staleTime 30s) + `app/pages/katalog.vue` panel REST ReqRes `/api/unknown` — `useQuery` queryKey, `placeholderData: keepPreviousData`, pagination | 48 |
| Query GraphQL Rick and Morty | `app/plugins/apollo.ts` (`provideApolloClient`) + panel katalog `useQuery(gql, { page: ref })` variabel reaktif | 47 |
| State error/disabled saat streaming | `ChatInput` prop `pending` (disable + label "Mengetik…"), bubble `streaming` + `role=status` "sedang mengetik…" | 50 |

**Verifikasi Tahap 2**: `npm test` → **30/30 lulus** (baru: api-client 7 — lampir token, 401→refresh→replay,
single-flight, anti-loop, gagal-refresh→logout, non-401 tak tersentuh; login-form 9 — skema murni 4,
submit kosong/invalid, sukses→`router.push`, gagal→pesan error);
`npm run build` sukses (8s); SSR `/`, `/chat`, `/login`, `/katalog` → 200 tanpa error.
Belum: unit test `useChatStream`/`useAuth` (jadwal Tahap 4), `defineAsyncComponent` + `<Suspense>`.

### 2026-10-15 (Tahap 3 — praktik selesai)
Repo `Documents/work/my_project/askvue` (deps baru: pinia ^4, @pinia/nuxt,
pinia-plugin-persistedstate):

| Baris rencana Tahap 3 | Implementasi | Topik roadmap terpasang |
|---|---|---|
| Store Pinia `chat` + `user` + `settings` | `app/stores/` — `chat` (riwayat+streaming, persist `pick` + `afterHydrate` reset flag), `settings` (persist `pick`), `user` (session, persist **manual** via `plugins/auth.client.ts`); `useAuth.ts` dihapus, `login.vue`/`chat.vue` di-refactor ke store | 54, 55 |
| `/chat`, `/topik/[slug]`, `/artikel`, `/admin` | `pages/topik/[slug].vue` (12 topik `utils/topics.ts` + 404 `createError`), `pages/artikel/index.vue` + catch-all (Nuxt Content), `pages/admin.vue` (`definePageMeta middleware auth`), `middleware/auth.ts` → redirect `/login?redirect=` | 56, 57 |
| `routeRules` prerender `/artikel/**`, plugin analytics + auth | `nuxt.config.ts`: `prerender /artikel/**` + `nitro.prerender.crawlLinks`, `ssr:false /katalog` (Nuxt 4 tidak punya `definePageMeta({ssr:false})`), `prerender:false /admin`; `plugins/analytics.client.ts` + `composables/useAnalytics.ts` | 58–62 |

**Verifikasi Tahap 3**: `npm test` → **48/48 lulus** (baru: stores 14 — CRUD riwayat,
reset `streaming` saat hydrate, persist `pick`, restore pinia baru; auth-middleware 3 —
redirect unauth + param `redirect=`, lanjut bila sudah login; login-form di-rewrite
mock `api-client` → 10); `npm run build` sukses → **40 route ter-prerender**
(termasuk 2 detail artikel, 12 topik); smoke produksi: 9 rute 200, `/topik/tidak-ada`
404, `/admin` **302 → `/login?redirect=/admin`**.
Gotcha tercatat: `pinia.use()` sebelum install app menahan plugin (`toBeInstalled`);
subscriber persist di-flush async (butuh `await` di test); Nuxt Content v3 `.all()`
(bukan `.find()`) dan `.order('meta.date')` → 500 (sort di JS); `/admin` wajib
`prerender:false` (bukan meta-refresh statis).
Belum: E2E Playwright + unit test `useChatStream` (jadwal Tahap 4), `defineAsyncComponent` + `<Suspense>`.

### 2026-10-16 (Tahap 4 — teori selesai)
- 7 halaman concepts baru (9.221 baris, semua dengan blok "Urutan baca" #63–#78 & frontmatter `roadmap-order`):
  `[[tailwind-css]]` (962, #63 + ringkasan baca #67–69 di bagian H) ·
  `[[vue-transitions]]` (1.384, #64–65) ·
  `[[teleport-dynamic-components]]` (1.014, #66) ·
  `[[vue-performance]]` (1.511, #70–71) ·
  `[[vue-debugging]]` (918, #72 + ringkas #73 → `[[error-handling]]`) ·
  `[[vue-testing]]` (2.014, #74–76) ·
  `[[vueuse]]` (1.418, #78)
- URL docs resmi diverifikasi via fetch; koreksi dicatat di bagian Sumber masing-masing
  (mis. `vuejs.org/guide/extras/performance` pindah ke `guide/best-practices/performance`;
  `useDebounceFn` di kategori VueUse `shared/` tanpa opsi leading/trailing;
  chapter `scaling-up/debugging` dihapus dari docs Vue — diganti Tooling + DevTools).
- Rantai urutan baca #62→#63→…→#78 tersambung; `[[error-handling]]` (#73) dan
  `[[nuxt-ssr-plugins]]` (#62) diperbarui menautkan halaman baru.
- `wiki/index.md`: seksi baru "12. Performance & Quality" (7 entri).
- Berikutnya: praktik Tahap 4 di repo AskVue (transisi/teleport, v-memo/virtual list,
  errorHandler→toast, VueUse, test useChatStream + E2E Playwright).

### 2026-10-16 (Tahap 4 — praktik selesai)
- Deps baru di AskVue: `@vueuse/core` ^15, `@playwright/test` ^1.64 (+ chromium).
- Fitur (dual-loop teori→praktik):
  - `chat.vue`: `useDebounceFn` (pencarian topik), `<TransitionGroup name="bubble">`,
    `v-memo="[role, content, streaming]"`, `<Transition name="slide">` sidebar,
    tombol "Hapus riwayat" → `ConfirmDialog` (Teleport + Escape via `useEventListener`),
    toast "Pesan disalin" pindah ke infra toast global.
  - Baru: `ConfirmDialog.vue`, `ToastStack.vue`, `composables/useToast.ts` (`useState`
    — bukan Pinia, toast transient), `plugins/error-handler.ts` (`config.errorHandler`
    → `console.error` + toast; Vue mematikan log otomatisnya sendiri saat handler diset).
  - `stores/chat.ts`: action `clearHistory()`.
  - `login.vue`: tambah `.prevent` pada `@submit` (belt-and-suspenders).
- Test: `tests/unit/useChatStream.spec.ts` (5: akumulasi delta+onChunk, buffer baris
  terpotong, baris rusak diabaikan, HTTP error, fetch reject) → **53/53 unit**.
  `playwright.config.ts` + `e2e/askvue.spec.ts` (4 skenario, semua API di-mock:
  ReqRes login, Pollinations SSE, persist reload, guard /admin) → **4/4 E2E**.
- Verifikasi akhir: build sukses; smoke SSR `/`, `/chat`, `/login`, `/artikel`,
  `/topik/[slug]` 200, `/admin` 302, topik tak dikenal 404.
- Gotcha E2E: klik Playwright sebelum hydration Vue = native form GET submission
  (URL jadi query string) — fix `waitForLoadState('networkidle')` setelah `goto`.
- Sisa Tahap 4 (tindak lanjut setelah Tahap 5): Lighthouse CI, coverage ≥80%.
- Berikutnya: **Tahap 5** — tutup 4 gap (`options-api` modul `/admin/report`,
  Cypress, VitePress `/docs`, playground `create-vue`).

## Related

- [[askvue]] — halaman proyek AskVue (status, milestones, path repo)
- [[tutorial-vuejs-dasar-pzn]] — sumber utama gaya & urutan belajar (kelas Vue dasar PZN); tontonan pendamping urut #1–82
- [[programmer-zaman-now]] — entitas sumber gaya narasi
- [[vue-portfolio]] — proyek Vue sebelumnya
- [[frontend-developer]] — tujuan karir
