---
title: "Vue Roadmap — Peta Topik AskVue"
type: learning
created: 2026-10-09
updated: 2026-11-12
tags: [vue, nuxt, roadmap, askvue, learning-path, peta, hierarchy, roadmap-sh]
status: active
priority: high
related:
  - askvue-progress.md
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

# Vue Roadmap — Peta Topik AskVue

Halo teman-teman! 👋 Sebelum lihat petanya, mari jawab tiga pertanyaan dulu —
biar kita tahu *kenapa* halaman ini ada dan *kenapa* bentuknya begini.

**Kenapa sih butuh peta belajar Vue, padahal tinggal buka vuejs.org?**
Karena dokumentasi resmi itu *kamus*, bukan *buku kursus*. Kamus bagus kalau
sudah tahu mau cari apa; kalau belum, Anda malah tenggelam. Dan di kerja
nyata, teman-teman pasti pernah lihat 5 orang di satu tim pakai 5 gaya Vue
berbeda — itu karena tiap orang belajar sendiri-sendiri tanpa standar.
Peta ini fungsinya **standarisasi**: satu acuan, agar ilmu yang didapat bisa
dipakai bareng-bareng di tim.

**Kenapa petanya berbentuk pohon hierarki begini, bukan daftar 1–82?**
Karena [roadmap.sh/vue](https://roadmap.sh/vue) sendiri digambar sebagai
pohon: kategori besar (kotak kuning) → sub-kelompok (kotak putih) → topik
daun. Bentuk pohon menjawab dua hal sekaligus yang tidak bisa dijawab daftar
datar: *"topik ini termasuk cabang mana?"* dan *"kalau cabang ini sudah
dikuasai, apa yang menyusul?"*. Nomor `#1–82` tetap ada sebagai **ID stabil**
(dipakai frontmatter `roadmap-order` halaman konsep), tapi **urutan belajar
tidak di sini** — urutan per tahap mingguan ada di [[askvue-progress]].

**Kenapa belajar lewat proyek (AskVue), bukan sekadar nonton video?**
Analoginya seperti belajar renang: mendengarkan penjelasan 10 jam tidak
membuat Anda bisa renang — harus terjun. Di materi Vue kelas
[[tutorial-vuejs-dasar-pzn]] (Programmer Zaman Now), Eko menyebutnya **3 hal
penting front-end: komponen, routing, dan state management**. Nah, ketiganya
dipelajari di sini dengan cara dipakai langsung di kode nyata — itulah proyek
**AskVue**: platform belajar berbantuan AI, Nuxt 4 + Vue 3 Composition API.

Kalau teman-teman mau jalur tontonan yang urut dan ramah pemula, saksikan
dulu kelas [[tutorial-vuejs-dasar-pzn]] dari awal sampai habis, sambil
praktik mengikuti tahap di [[askvue-progress]]. Video = pendengarannya,
halaman ini = peta cabangnya, `wiki/concepts` = kamusnya. Ketiganya saling
melengkapi.

**Sumber**: gambar resmi roadmap.sh/vue (PDF, dibuat Sep 2025) + konten diambil
2026-10-09 dari repo `github.com/kamranahmedse/developer-roadmap`, folder
`roadmaps/vue/content/` — 82 topik.

**API publik AskVue**: Pollinations.ai (streaming teks LLM, tanpa key) ·
Rick and Morty GraphQL (`rickandmortyapi.com/graphql`) · Wikipedia REST
(`en.wikipedia.org/api/rest_v1`) · ReqRes (auth JWT) · Nominatim OSM (geocoding).

## Cara Membaca

| Kolom | Arti |
|---|---|
| `#` | ID topik 1–82 — stabil, dipakai frontmatter `roadmap-order` halaman konsep |
| Aksi | `implement` wajib muncul sebagai kode/fitur di AskVue · `gap` belum ada di fitur inti — tambah task khusus · `baca` alternatif library: cukup dipahami, jangan diimplement · `coret` dicoret dari scope (keputusan pemilik proyek) |
| Status | kemajuan teori & praktik — rincian per tahap di [[askvue-progress]] |
| Wiki | halaman materi di `wiki/concepts` — memakai anchor `[[halaman#Judul]]` supaya klik mendarat tepat di section topik, walau satu halaman menampung banyak topik (kosong = belum ada halaman) |

Referensi `[[…]]` = materi sudah dicatat di `wiki/concepts`. Penanda
`roadmap-order:` + blok "Urutan baca" di tiap halaman konsep menunjuk kembali
ke peta ini.

## Ringkasan Cakupan

| Aksi | Jumlah | Keterangan |
|---|---|---|
| `implement` | 71 | Terjawab oleh fitur AskVue |
| `gap` | 4 | `options-api`, `cypress`, `vitepress`, `create-vue` |
| `baca` | 5 | `vuetify`, `quasar`, `element-ui`, `vuelidate`, `formkit` |
| `coret` | 2 | `capacitor`, `mobile-apps` |
| **Total** | **82** | Setelah 4 gap ditutup → 75 implementasi |

## Peta Sekilas

Mengikuti hierarki visual roadmap.sh/vue — pohon di kiri, penjelasan di
seksi berikutnya:

​```
Vue
├── Prasyarat: JavaScript Roadmap (di luar 82 topik)
├── Bootstrapping: create-vue (#80 · gap)
│
├── Components ─────────── #2, 6, 12–15        → 6 halaman ✅
├── Templates ──────────── #1                  → 3 halaman ✅
├── Directives ─────────── #21–35 (5 sub-kelompok) → 3 halaman ✅
├── Rendering ──────────── #3, 4, 71, 72       → tersebar 4 halaman ✅
│
├── App Configurations ─── #19, 60, 70, 73     → 4 halaman ✅
├── API Styles ─────────── #41, 42             → 2 halaman ✅
├── Lifecycle Hooks ────── #11                 → 1 halaman ✅
├── Forms Handling ─────── #8, 39, 49, 50      → 2 halaman ✅
├── Event Handling ─────── #5, 7, 18, 36–38    → 2 halaman ✅
├── Computed Properties ── #9                  → 1 halaman ✅
│
├── Advanced Topics ────── #10, 16, 17, 20, 40, 62, 64–66 → 8 halaman ✅
│
└── Ecosystems
   ├── SSR / SSG / Nuxt ── #58, 59, 61, 79     → nuxt-ssr-plugins · #79 gap
   ├── Testing ─────────── #74–77              → vue-testing · #77 gap
   ├── Forms (library) ─── #51–53              → forms-validation · 52–53 baca
   ├── Routing ─────────── #56, 57             → nuxt-routing-middleware ✅
   ├── Styling ─────────── #63, 67–69          → tailwind-css · 67–69 baca
   ├── State Management ── #54, 55             → pinia-state-management ✅
   ├── API Calls ───────── #43–48              → 4 halaman ✅
   ├── Mobile Apps ─────── #81, 82             → coret
   └── Utilities ───────── #78                 → vueuse ✅
​```

---

## 1. Prasyarat & Bootstrapping

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| — | JavaScript Roadmap | prasyarat | sebagian | di luar 82 topik — rujukan: [roadmap.sh/javascript](https://roadmap.sh/javascript) |
| 80 | create-vue | **gap** | — | playground Vite SPA murni (pembanding Nuxt) — praktik Tahap 5 |

## 2. Components

Kotak `Components` di roadmap: registrasi, SFC, dan tiga pilar komunikasi
data (props → events → v-model) plus attribute inheritance.

| #   | Topik                  | Aksi      | Status               | Wiki                                                                                                                                    |
| --- | ---------------------- | --------- | -------------------- | --------------------------------------------------------------------------------------------------------------------------------------- |
| 2   | components             | implement | ✅ teori+praktik (T1) | [[wiki/concepts/component-registration#Component Registration]] · [[wiki/concepts/single-file-components#Single-File Components (SFC)]] |
| 14  | component-registration | implement | ✅ teori+praktik (T1) | [[wiki/concepts/component-registration#Component Registration]]                                                                         |
| 12  | single-file-components | implement | ✅ teori+praktik (T1) | [[wiki/concepts/single-file-components#Single-File Components (SFC)]]                                                                   |
| 15  | props                  | implement | ✅ teori+praktik (T1) | [[props]]                                                                                                                               |
| 6   | events                 | implement | ✅ teori+praktik (T1) | [[wiki/concepts/component-events]]                                                                                                      |
| 13  | attribute-inheritance  | implement | ✅ teori+praktik (T1) | [[wiki/concepts/fallthrough-attributes]]                                                                                                |

Catatan: `v-model` komponen (#8, #27) dibahas lintas-seksi — lihat
[[wiki/concepts/component-v-model]] di seksi 4 (Directives) dan seksi 9 (Forms Handling).

## 3. Templates

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 1 | templates | implement | ✅ teori+praktik (T1) | [[template-syntax#Template Syntax]] · [[vue-template-fundamentals]] · [[template-compilation]] |

## 4. Directives

Kotak putih `Directives` di roadmap terbagi 5 sub-kelompok — tabel di bawah
dikelompokkan persis seperti aslinya.

**Interpolation**

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 30 | v-text | implement | ✅ teori (T1) | [[template-directives#7. v-text — Text Content]] |
| 31 | v-html | implement | ✅ teori+praktik (T1) | [[template-directives#8. v-html — Raw HTML]] |
| 29 | v-bind | implement | ✅ teori+praktik (T1) | [[template-directives#1. v-bind — Attribute Binding]] · [[template-syntax#3. Attribute Binding (v-bind)]] |
| 27 | v-model | implement | ✅ teori+praktik (T1) | [[template-directives#6. v-model — Two-Way Binding]] · [[wiki/concepts/component-v-model#Component v-model]] |
| 33 | v-once | implement | ✅ teori (T1) | [[template-directives#12. v-once — One-Time Render]] |
| 34 | v-pre | implement | ✅ teori (T1) | [[template-directives#10. v-pre — Skip Compilation]] |

**Conditionals**

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 26 | v-show | implement | ✅ teori+praktik (T1) | [[template-directives#4. v-show — CSS Display Toggle]] |
| 22–24 | v-if / v-else / v-else-if | implement | ✅ teori+praktik (T1) | [[template-directives#3. v-if / v-else-if / v-else — Conditional Rendering]] |

**Iterative**

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 25 | v-for | implement | ✅ teori+praktik (T1) | [[template-directives#5. v-for — List Rendering (rendering-list)]] |

**Event Binding**

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 28 | v-on | implement | ✅ teori+praktik (T1) | [[template-directives#2. v-on — Event Handling]] · [[event-handling#v-on Syntax]] |

**Templates** (sub-kelompok directive `v-slot`/`v-cloak`)

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 32 | v-slot | implement | ✅ teori+praktik (T1) | [[template-directives#9. v-slot — Named Slot]] · [[slots#Named Slots]] |
| 35 | v-cloak | implement | ✅ teori (T1) | [[template-directives#11. v-cloak — Hide Un-compiled Template]] |

**Induk**

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 21 | directives | implement | ✅ teori+praktik (T1) | [[template-directives#Directive Syntax]] |

## 5. Rendering

Cabang `Rendering` di tengah pohon: conditional, lists, optimizing, debugging.

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 3 | conditional-rendering | implement | ✅ teori+praktik (T1) | [[template-directives#3. v-if / v-else-if / v-else — Conditional Rendering]] |
| 4 | rendering-lists | implement | ✅ teori+praktik (T1) | [[template-directives#5. v-for — List Rendering (rendering-list)]] |
| 71 | optimizing-renders | implement | ✅ teori+praktik (T4) | [[vue-performance#C. v-memo: Memoisasi Sub-tree (roadmap 71)]] |
| 72 | debugging | implement | ✅ teori+praktik (T4) | [[vue-debugging#A. Alur Debugging Sistematis (roadmap 72)]] |

## 6. App Configurations

Kotak `App Configurations` di cabang kiri atas: handler error, properti
global, performa, dan konfigurasi aplikasi.

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 73 | error--warn-handler | implement | ✅ teori+praktik (T4) | [[error-handling]] · ringkas di [[vue-debugging#D. app.config.errorHandler (ringkasan 73)]] |
| 19 | global-properties | implement | ✅ teori+praktik (T1) | [[global-properties#app.config.globalProperties]] |
| 70 | performance | implement | ✅ teori+praktik (T4) | [[vue-performance#A. Mental Model Biaya Render (roadmap 70)]] |
| 60 | app-configurations | implement | ✅ teori+praktik (T3) | [[nuxt-ssr-plugins#E. 60 Konfigurasi Aplikasi I: nuxt.config.ts]] (`nuxt.config`, runtimeConfig, routeRules) |

## 7. API Styles

Kotak `API Styles` ( Options API ↔ Composition API ).

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 41 | composition-api | implement | ✅ teori (T2), praktik menyatu di semua fitur AskVue | [[composition-api]] |
| 42 | options-api | **gap** | teori ✅ (T2) · praktik ditutup Tahap 5 | [[options-api-vs-composition]] (modul legacy `/admin/report`) |

## 8. Lifecycle Hooks

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 11 | lifecycle-hooks | implement | ✅ teori+praktik (T1) | [[lifecycle-hooks]] |

## 9. Forms Handling

Kotak `Forms Handling` (input bindings, v-model modifiers) — jangan tertukar
dengan cabang `Forms` di Ecosystems (seksi 13c) yang berisi library validasi.

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 8 | input-bindings | implement | ✅ teori+praktik (T1) | [[template-syntax#Praktik di AskVue (konteks nyata)]] · [[wiki/concepts/component-v-model#Basic Usage]] |
| 39 | modifiers | implement | ✅ teori+praktik (T1) | [[template-directives#Modifiers]] · [[wiki/concepts/component-v-model#3. Modifiers tidak otomatis diterapkan (khusus komponen)]] (`.trim`/`.number`/`.lazy`) |
| 49 | forms | implement | ✅ teori+praktik (T2) | [[forms-validation#A. Fundamental Form Vue (roadmap 49)]] |
| 50 | forms-handling | implement | ✅ teori+praktik (T2) | [[forms-validation#B. Form Handling Patterns (roadmap 50)]] |

## 10. Event Handling

Kotak `Event Handling`: binding events sampai modifiers per jenis tombol.

| #   | Topik                   | Aksi      | Status               | Wiki                                                                                       |
| --- | ----------------------- | --------- | -------------------- | ------------------------------------------------------------------------------------------ |
| 7   | event-handling          | implement | ✅ teori+praktik (T1) | [[event-handling#Event Handling]]                                                          |
| 5   | binding-events          | implement | ✅ teori+praktik (T1) | [[template-syntax#5. Directives]] · [[event-handling#v-on Syntax]]                         |
| 18  | inline--method-handlers | implement | ✅ teori+praktik (T1) | [[event-handling#Inline Handlers]]                                                         |
| 36  | event-modifiers         | implement | ✅ teori+praktik (T1) | [[template-directives#Event Modifiers]] · [[event-handling#Event Modifiers]]               |
| 37  | key-modifiers           | implement | ✅ teori+praktik (T1) | [[template-directives#Key Modifiers]] · [[event-handling#Key Modifiers]]                   |
| 38  | mouse-button-modifiers  | implement | ✅ teori (T1)         | [[template-directives#Mouse Button Modifiers]] · [[event-handling#Mouse Button Modifiers]] |

## 11. Computed Properties

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 9 | computed-properties | implement | ✅ teori+praktik (T1) | [[reactivity-fundamentals#B. Computed Properties]] |

## 12. Advanced Topics

Cabang `Advanced Topics` di tengah pohon — menyatukan topik yang dulu terpecah
di banyak tempat: async/teleport/provide-inject/custom-directives/plugins/
watchers/slots/animasi.

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 20 | async-components | implement | ✅ teori (T1) · ⏳ praktik (`defineAsyncComponent` + `<Suspense>` editor markdown) | [[async-components]] |
| 66 | teleport-components | implement | ✅ teori+praktik (T4) | [[teleport-dynamic-components]] |
| 17 | provide--inject | implement | ✅ teori+praktik (T1) | [[provide-inject]] |
| 40 | custom-directives | implement | ✅ teori+praktik (T1) | [[custom-directives]] |
| 62 | plugins | implement | ✅ teori+praktik (T3) | [[nuxt-ssr-plugins#G. 62 Plugins: Menancapkan Kode ke Siklus Hidup Nuxt]] · [[global-properties#Nuxt: plugins & nuxtApp.provide]] |
| 10 | watchers | implement | ✅ teori+praktik (T1) | [[reactivity-fundamentals#C. Watchers]] |
| 16 | slots | implement | ✅ teori+praktik (T1) | [[slots#Slots]] |
| 64–65 | transition / transition-group | implement | ✅ teori+praktik (T4) | [[vue-transitions]] |

## 13. Ecosystems

Cabang terbawah pohon — semesta di luar inti Vue: rendering strategi, testing,
routing, state, sampai API calls.

### 13a. SSR / SSG / Nuxt

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 58 | ssr | implement | ✅ teori+praktik (T3) | [[nuxt-ssr-plugins#B. 58 SSR: Render di Server]] |
| 59 | ssg | implement | ✅ teori+praktik (T3) | [[nuxt-ssr-plugins#D. 59 SSG: Static Site Generation & Hybrid Rendering]] |
| 61 | nuxtjs | implement | ✅ teori+praktik (T3) | [[nuxt-ssr-plugins#A. 61 Nuxt: Meta-Framework di Atas Vue]] |
| 79 | vitepress | **gap** | — | folder `/docs` dokumentasi AskVue — praktik Tahap 5 |

### 13b. Testing

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 74 | vitest | implement | ✅ teori+praktik (T4) | [[vue-testing#B. Vitest]] |
| 75 | vue-testing-library | implement | ✅ teori+praktik (T4) | [[vue-testing#C. Vue Testing Library]] |
| 76 | playwright | implement | ✅ teori+praktik (T4) | [[vue-testing#F. Playwright E2E]] |
| 77 | cypress | **gap** | — | 1 spec alur auth (atau keputusan: Playwright saja) — praktik Tahap 5 |

### 13c. Forms (library validasi)

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 51 | vee-validate | implement | ✅ teori+praktik (T2) | [[forms-validation#D. VeeValidate (roadmap 51 — implement)]] |
| 52 | vuelidate | **baca** | — | alternatif — ringkasan di [[forms-validation#52 Vuelidate — model-based, ringan]] |
| 53 | formkit | **baca** | — | alternatif — ringkasan di [[forms-validation#53 FormKit — form framework opinionated]] |

### 13d. Routing

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 56 | vue-router | implement | ✅ teori+praktik (T3) | [[nuxt-routing-middleware#A. Vue Router Core (roadmap 56)]] |
| 57 | routing | implement | ✅ teori+praktik (T3) | [[nuxt-routing-middleware#B. Nuxt Routing & Middleware (roadmap 57)]] |

### 13e. Styling

Kotak `Styling`: Tailwind CSS, Vuetify, Element UI. *Catatan: di gambar
roadmap, Quasar digambar dekat klaster Nuxt/SSG — di sini dikelompokkan
bersama UI library lain karena perannya sama (alternatif styling).*

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 63 | tailwind-css | implement | ✅ teori (T4) + praktik (T1) | [[tailwind-css#A. Konsep Utility-First]] |
| 67 | vuetify | **baca** | — | alternatif UI lib — tidak dipakai (pilih Tailwind), ringkasan di [[tailwind-css#H. Alternatif UI Component Framework (baca — 67–69)]] |
| 68 | quasar | **baca** | — | alternatif UI lib — tidak dipakai, ringkasan di [[tailwind-css#H. Alternatif UI Component Framework (baca — 67–69)]] |
| 69 | element-ui | **baca** | — | alternatif (Vue 2 era) — tidak dipakai, ringkasan di [[tailwind-css#H. Alternatif UI Component Framework (baca — 67–69)]] |

### 13f. State Management

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 54 | state-management | implement | ✅ teori+praktik (T3) | [[pinia-state-management#A. State Management: Konsep (roadmap 54)]] |
| 55 | pinia | implement | ✅ teori+praktik (T3) | [[pinia-state-management#B. Pinia: Instalasi & defineStore (roadmap 55)]] |

### 13g. API Calls

Kotak `API Calls`: Apollo/GraphQL, Axios/fetch, TanStack Query, HTTP.

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 43 | api-calls | implement | ✅ teori+praktik (T2) | [[data-fetching-patterns#Data Fetching Patterns]] |
| 44 | api-styles | implement | ✅ teori+praktik (T2) | [[data-fetching-patterns#B. API Styles: REST vs GraphQL vs RPC (44)]] (REST vs GraphQL) |
| 45 | fetch | implement | ✅ teori+praktik (T2) | [[data-fetching-patterns#C. Native fetch (45)]] |
| 46 | axios | implement | ✅ teori+praktik (T2) | [[axios-interceptors]] |
| 47 | apollo | implement | ✅ teori+praktik (T2) | [[graphql-with-vue]] |
| 48 | tanstack-query | implement | ✅ teori+praktik (T2) | [[vue-query]] |

### 13h. Mobile Apps

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 81 | mobile-apps | **coret** | — | tidak diimplementasikan |
| 82 | capacitor | **coret** | — | tidak diimplementasikan |

### 13i. Utilities

| # | Topik | Aksi | Status | Wiki |
|---|---|---|---|---|
| 78 | vueuse | implement | ✅ teori+praktik (T4) | [[vueuse]] |

---

## Terkait

- [[askvue-progress]] — urutan belajar 6 tahap, aturan dual-loop, dan Progress Log
- [[askvue]] — halaman proyek AskVue (status, milestones, path repo)
- [[tutorial-vuejs-dasar-pzn]] — sumber utama gaya & urutan belajar (kelas Vue dasar PZN); tontonan pendamping
- [[programmer-zaman-now]] — entitas sumber gaya narasi
- [[vue-portfolio]] — proyek Vue sebelumnya
- [[frontend-developer]] — tujuan karir
