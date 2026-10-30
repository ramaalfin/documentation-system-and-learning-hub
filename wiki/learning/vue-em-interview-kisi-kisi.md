---
title: "Kisi-Kisi Pertanyaan EM — Vue Engineer 101"
type: learning
created: 2026-10-12
updated: 2026-10-12
tags: [vue, interview, em, career, kisi-kisi, composition-api, nuxt]
status: active
priority: high
related:
  - "../learning/askvue-vue-roadmap.md"
  - "../career/frontend-developer.md"
  - "../projects/askvue.md"
  - "../concepts/reactivity-fundamentals.md"
  - "../concepts/template-compilation.md"
  - "../concepts/provide-inject.md"
  - "../concepts/error-handling.md"
---

# Kisi-Kisi Pertanyaan EM — Vue Engineer 101

Daftar pertanyaan yang **paling sering** dipakai EM/tech lead untuk menguji
kedalaman pemahaman Vue, diambil dari area roadmap 82 topik
([[askvue-vue-roadmap]]) + pola yang muncul di 101 nyata.

Format tiap butir:
- **Q** — pertanyaan tipikal EM (kadang santai, kadang "warm-up")
- **Jawaban** — pola jawaban senior: *keputusan → alternatif → konsekuensi*
- **Sinyal senior** — yang membedakan dari jawaban junior
- **Red flag** — jawaban yang bikin EM mikir "ini baru hafal tutorial"

Aturan main: **jangan hafal jawaban verbatim**. Pahami polanya, lalu ganti
contoh dengan pengalaman AskVue kamu.

---

## 1. Reactivity (area roadmap: computed, watchers, composition-api, optimizing-renders)

### Q1: "Apa bedanya `ref` dan `reactive`? Kapan pakai mana?"

**Jawaban:**
- `ref(value)` — wrapper object `{ value }`, akses selalu `.value`, works untuk
  primitive & object. Reaktivitas lewat `RefImpl` yang track `.value` access.
- `reactive(obj)` — Proxy-based, akses langsung `obj.prop`, **hanya untuk
  object**. Return proxy asli, bukan wrapper.
- **Keputusan saya:** default `ref` untuk semua state lokal (keseragaman akses,
  mudah di-pass ke composable/return dari function). `reactive` hanya untuk
  object flat yang tidak pernah di-reassign (mis. form state kecil, `defineModel`
  internals).
- **Alternatif yang ditolak:** `reactive` untuk semuanya → pusing saat state
  di-reassign (`state = reactive(newState)` = loss reactivity), dan destructuring
  langsung hilang reaktivitas.
- **Konsekuensi:** `ref` di-unwrap otomatis di template & saat di-return dari
  setup — jadi user-facing API tetap bersih.

**Sinyal senior:** menyebut unwrap behavior di template,坑 destructuring
`reactive`, dan alasan "konsistensi > micro-optimization".

**Red flag:** "ref untuk primitive, reactive untuk object" tanpa nuansa — itu
heuristic pemula, bukan pemahaman.

→ [[reactivity-fundamentals]]

---

### Q2: "`computed` vs `watch` — kapan pakai mana? Pernah salah pilih?"

**Jawaban:**
- `computed` = **derived state**, lazy, cached berdasarkan dependency. Dipakai
  saat nilai baru *selalu* bisa dihitung dari state lain.
- `watch` = **side effect** (fetch, log, persist, DOM imperative). Dipakai saat
  ada aksi yang tidak boleh jalan saat "dibaca".
- Kalau bisa `computed`, jangan `watch` + manual assign state — itu double
  source of truth.
- AskVue: `sessionSummary` = `computed` (turunan murni). Debounce pencarian
  topik = `watch(source, cb, { debounce via helper })` karena ada side effect
  (fetch/emit) — bukan sekadar transformasi nilai.

**Sinyal senior:** "computed dipakai saat bisa, watch hanya untuk side effect;
watchEffect untuk side effect yang dependency-nya tidak eksplisit tapi hati-hati
over-trigger".

**Red flag:** pakai `watch` + `state.value = compute()` (meniru computed manual).

→ [[reactivity-fundamentals]]

---

### Q3: "List 10.000 item, re-render lambat. Debug-nya dari mana?"

**Jawaban (pola 4 langkah):**
1. **Bukti dulu** — Vue DevTools profiler / `performance.mark`, jangan nebak.
2. **Reactivity over-trigger** — object besar di-ref tanpa perlu; ganti
   `shallowRef` / `markRaw` / `v-memo` untuk item yang jarang berubah.
3. **Render over-trigger** — child component tidak perlu ikut re-render:
   `v-memo` (Vue 3.2+) atau pecah list, `defineComponent` dengan props stabil.
4. **DOM volume** — virtual list (TanStack Virtual / v-virtual-list) kalau item
   benar-benar ribuan di DOM.
5. Bonus: `v-once` untuk konten statis, hindari inline arrow function baru di
   `v-for` (bikin child re-render kalau props fn dibandingkan).

AskVue: rencanakan `v-memo` untuk daftar topik + virtual list untuk riwayat
chat panjang (Tahap 4 roadmap).

**Sinyal senior:** mulai dari *mengukur*, bukan langsung "tambahkan
`shallowRef`". Menyebut trade-off: `shallowRef` = mutasi nested tidak ter-track.

**Red flag:** "pakai `v-if` saja" atau tanpa diagnosa langsung ganti library.

→ [[reactivity-fundamentals]], [[template-directives]] (v-memo), Tahap 4 roadmap

---

### Q4: "Kenapa `reactive` object yang di-destructure jadi hilang reaktivitas?"

**Jawaban:** Karena Proxy-nya menempel pada object reference itu sendiri.
Destructuring mengambil *nilai saat ini* (snapshot) — bukan getter yang di-track.
Fix: `toRefs(obj)` (semua prop jadi ref) atau `storeToRefs(piniaStore)`.
Di `<script setup>`, return `{ ...toRefs(state) }` kalau butuh akses per-prop
reaktif di tempat lain.

**Sinyal senior:** hafal `toRefs`/`storeToRefs` + tahu ini khusus masalah
`reactive`/Pinia, bukan `ref`.

---

## 2. Components & Composition (props, events, slots, provide/inject, attrs)

### Q5: "Komponen form yang fleksibel — props vs slots vs provide/inject?"

**Jawaban (decision table):**

| Kebutuhan | Pakai | Alasan |
|---|---|---|
| Data turunan / konfigurasi | **props** | one-way data flow, mudah di-test |
| Parent perlu tahu sesuatu terjadi | **events** (`emit`) | child tidak boleh mutate prop |
| Struktur/content dipilih parent | **slots** (named/scoped) | child tahu *cara render*, parent tahu *isi* |
| Banyak level kedalaman, cross-cutting (theme, auth, feature flag) | **provide/inject** | avoid prop drilling, tapi harder to trace |
| HTML attributes natural (class, data-*) jatuh ke root | fallthrough `$attrs` | `inheritAttrs: false` + `v-bind="$attrs"` saat butuh control |

AskVue: `LayoutCard` pakai named + scoped slot (parent tentukan header/footer/
daftar), `BaseModal` (rencanakan) pakai `inheritAttrs: false` supaya `class`
fallthrough bisa ditaruh ke wrapper yang benar.

**Sinyal senior:** tahu hierarchy pemilihan + kapan provide/inject **bukan**
jalan pintas untuk malas define props (hidden coupling).

**Red flag:** provide/inject dipakai untuk 1 level parent-child (overkill);
atau props untuk string content yang seharusnya slot.

→ [[props]], [[component-events]], [[slots]], [[provide-inject]],
[[fallthrough-attributes]]

---

### Q6: "Kapan pakai `v-model` custom di komponen? Jelaskan `defineModel`."

**Jawaban:**
- `v-model` = sugar: prop `modelValue` + event `update:modelValue`.
- `defineModel()` (Vue 3.4+) — compiler macro, declare sekali, dapat ref yang
  sync dua arah. Parent: `<Child v-model="x" />`.
- Pakai saat komponen *form control* (input, select, toggle) yang memang
  two-way. Jangan pakai sebagai convenience untuk semua prop — itu menyembunyikan
  data flow.
- Multiple `v-model`: `v-model:title`, `v-model:open`, dll.
- Modifiers di custom component: `v-model:foo.trim` — child handle via
  `defineModel({ get, set })` atau custom prop/event pair.

AskVue: `ChatInput` pakai `defineModel` untuk value textarea.

**Sinyal senior:** "two-way binding untuk form controls; komponen presentasional
tetap props + events".

→ [[component-v-model]]

---

### Q7: "Apa itu fallthrough attrs? Kenapa komponen saya cuma punya 1 root?"

**Jawaban:**
- Default Vue 3: attribute yang tidak dideklarasi sebagai prop/event di root
  element child otomatis "jatuh" (fallthrough): `class`, `style`, `id`,
  `data-*`, `aria-*`, listener.
- Single root: otomatis. Multi-root: **harus eksplisit** `v-bind="$attrs"`
  karena Vue tidak tahu root mana yang menerima.
- `inheritAttrs: false` → matikan auto-fallthrough, lalu `v-bind="$attrs"` di
  element target (mis. wrapper form-field, bukan `<label>`).
- `$attrs` juga berisi event listener non-prop (`onClick`) — berguna saat
  wrap native input.

**Sinyal senior:** paham ini bukan "Vue aneh" tapi design trade-off antara
DX dan explicitness; tahu kasus modal/dropdown yang butuh teleport + attrs.

→ [[fallthrough-attributes]]

---

### Q8: "Slots named vs scoped — bedanya? Kasih contoh kasus nyata."

**Jawaban:**
- **Named slot**: parent isi *bagian-bagian* child (`#header`, `#footer`,
  default). Child render `<slot name="header">fallback</slot>`.
- **Scoped slot**: child *melempar data* ke parent via slot props
  (`<slot :item="item" :toggle="toggle" />`), parent tangkap
  `v-slot="{ item }"` — power pattern untuk list/table/renderless components.
- AskVue `LayoutCard`: default slot scoped → parent bisa render item + akses
  props child tanpa child tahu struktur akhir.
- Fallback content: `<slot>default saat kosong</slot>`.
- Dynamic slot names (`v-slot:[name]`) jarang dipakai — tahu konsep saja.

**Sinyal senior:** menyebut "scoped slot = child exposes render callback;
inversion of control".

**Red flag:** salah sangka scoped slot = slot biasa.

→ [[slots]]

---

### Q9: "Provide/inject vs Pinia — kapan pakai mana?"

**Jawaban:**
- `provide/inject`: **scoped ke subtree**, bagus untuk theme, locale, feature
  flag, plugin yang install sekali di root. Tidak punya devtools timeline,
  tidak ada action/time-travel debugging.
- Pinia: **global (atau per-encapsulated store) client state** dengan
  devtools, plugins (persist), composition-friendly, testable.
- Rule of thumb saya: cross-cutting *environment* → provide/inject atau
  `app.config.globalProperties`; *domain state* (chat, user, cart) → Pinia.
- Nuxt: server-side provide via nitro context / `nuxtApp.provide`.

AskVue: theme + feature flag via provide/inject (Tahap 1); store `chat`,
`user`, `settings` → Pinia (Tahap 3).

**Sinyal senior:** "provide/inject bukan state management replacement; Pinia
bukan magic — pilih berdasarkan *lifetime* dan *konsumen* state".

→ [[provide-inject]], [[global-properties]], Tahap 3 roadmap

---

## 3. Composition API & Composables

### Q10: "Apa itu composable? Tulis contoh kecil."

**Jawaban:**
- Function reuse yang pakai Composition API di dalamnya, naming prefix `use*`.
- Bukan magic: cukup function yang memanggil `ref`, `watch`, `onMounted`, dll
  — *harus dipanggil di setup context* (atau di composable lain).
- Contoh minimal:

```ts
export function useDebounce<T>(source: Ref<T>, ms = 300) {
  const debounced = ref(source.value) as Ref<T>
  let timer: ReturnType<typeof setTimeout>
  watch(source, (v) => {
    clearTimeout(timer)
    timer = setTimeout(() => { debounced.value = v }, ms)
  })
  onScopeDispose(() => clearTimeout(timer))
  return debounced
}
```

- Best practices: return `Ref`/plain function (bukan unwrap manual), cleanup di
  `onScopeDispose`, composable kecil & testable, hindari hidden global state
  kecuali memang singleton.

AskVue: `useChatStream` (Tahap 2) — bungkus fetch ReadableStream + state
`messages` + `stop()` cleanup.

**Sinyal senior:** menyebut `onScopeDispose`, SSR safety (jangan akses
`window` tanpa guard), testing composable via Vitest.

**Red flag:** composable = "copy-paste logic ke folder composables/" tanpa
kontrak return value.

→ Tahap 2 [[askvue-vue-roadmap]]

---

### Q11: "Options API vs Composition API — kapan masih pakai Options API?"

**Jawaban:**
- Composition API default untuk semua kode baru (`<script setup>`): better
  logic reuse (composables > mixins), better TS inference, lebih mudah
  organize per-concern.
- Options API masih valid: codebase legacy, komponen sangat sederhana
  (toggle button), atau tim yang mayoritas Options API (konvensi > selera).
- AskVue: modul `/admin/report` sengaja ditulis Options API sebagai latihan
  + bukti bisa maintain kode campur — realitanya 80% codebase enterprise campur.

**Sinyal senior:** "saya default composition, tapi saya tidak akan rewrite
Options API yang sudah stabil demi purity".

→ [[single-file-components]], Tahap 5 roadmap

---

## 4. Data fetching & Forms (area C–D)

### Q12: "`fetch` vs `axios` vs `$fetch` (Nuxt) vs Vue Query — mana yang kamu pakai?"

**Jawaban:**

| Library | Kelebihan | Cocok untuk |
|---|---|---|
| `fetch` native | zero dep, `ReadableStream` untuk streaming | streaming LLM (AskVue Pollinations) |
| `axios` | interceptor, cancel token lama, browser/node consistent | butuh interceptor JWT global (ReqRes) |
| `$fetch` (ofetch/Nitro) | auto-import Nuxt, pas di server & client, typed | API internal Nuxt `server/api` |
| TanStack Vue Query | cache, retry, background refetch, dedupe | server state riwayat/topik |

**Keputusan AskVue:** streaming Pollinations → `fetch` + `ReadableStream`;
auth ReqRes → axios instance + interceptor JWT (latihan perbandingan);
katalog topik → Vue Query (`staleTime`).

**Sinyal senior:** "axios/fetch itu HTTP client; Vue Query itu *server state
layer* — tidak mutually exclusive".

**Red flag:** "axios selalu lebih bagus" tanpa konteks, atau pakai Vue Query
untuk client-only state.

→ Tahap 2 roadmap, [[askvue]]

---

### Q13: "Bagaimana handle loading, error, empty, dan streaming state di form/chat?"

**Jawaban:** state machine eksplisit, bukan boolean berhamburan:

```ts
type Status = 'idle' | 'loading' | 'streaming' | 'success' | 'error'
```

- `v-if/v-else-if` render per status (AskVue panel jawaban).
- Disabled submit saat `loading|streaming`.
- Retry: emit event `@retry` dari child ke parent handler.
- Optimistic update untuk UI snappy, tapi reconcile dengan response asli.
- `AbortController` untuk cancel stream saat unmount (`onBeforeUnmount`).

**Sinyal senior:** menyebut cancellation + status machine, bukan hanya
`isLoading` boolean.

→ [[template-directives]], [[event-handling]], Tahap 2

---

### Q14: "Validasi form di Vue — library atau manual?"

**Jawaban:**
- Kecil (1–2 field): manual + computed error object cukup.
- Menengah/besar: **vee-validate + Zod schema** (type-safe, schema shared FE/BE).
  Alternatif: Vuelidate, FormKit — saya paham konsepnya, AskVue pilih vee-validate.
- Integrasikan dengan `defineModel` / `vee-validate`'s `useField`.

**Sinyal senior:** "validasi = trust boundary; client-side untuk UX, server tetap
validate ulang".

→ Tahap 2 roadmap

---

## 5. State, Routing, SSR/Nuxt (area E)

### Q15: "Apa itu SSR di Nuxt? Apa bedanya SSR, SSG, ISR, dan CSR?"

**Jawaban:**

| Mode | Render | Kapan |
|---|---|---|
| CSR | client only | dashboard after login, app shell |
| SSR | server per-request | personalization, SEO dinamis, first paint cepat |
| SSG | build time | artikel/docs statis (AskVue `/artikel/**` via `routeRules prerender`) |
| ISR/edge | revalidate | konten semi-dinamis |

- Nuxt default: SSR (universal). `routeRules` di `nuxt.config` untuk hybrid.
- Pitfall SSR: code yang akses `window`/`document` harus client-only —
  `onMounted` (client) vs `onServerPrefetch` (async data di server).
- Hydration mismatch: DOM server ≠ DOM client saat hydrate — hindari
  `Math.random()`, `Date.now()` non-deterministic di setup.

AskVue: sanitasi DOMPurify di `onMounted` (client) — SSR tidak pernah render
HTML mentah dari LLM/wikipedia → aman + no hydration mismatch.

**Sinyal senior:** paham hydration sebagai *reconciliation cost*, bukan magic;
tahu `ClientOnly`, `<Suspense>`, `useAsyncData`/`useFetch` (Nuxt).

**Red flag:** "SSR = semua page harus server" tanpa hybrid routeRules.

→ [[lifecycle-hooks]], Tahap 3 roadmap

---

### Q16: "Kenapa direktif custom saya error saat SSR?"

**Jawaban (war story AskVue):**
- `plugins/lazy.client.ts` → direktif `v-lazy` hanya terdaftar di client.
  Saat render server, compiler template masih resolve `v-lazy` → directive not
  found / warning.
- Fix: daftarkan **universal** plugin (`plugins/lazy.ts`), tapi hook-nya
  guard `typeof window !== 'undefined'` / cek `isClient` — IntersectionObserver
  hanya jalan di client, di server no-op.
- Prinsip: **plugin yang menyentuh template harus tersedia di kedua runtime**;
  yang menyentuh browser API cukup guard di dalamnya.

**Sinyal senior:** paham lifecycle plugin Nuxt (`.client`, `.server`, universal)
+ arsitektur directive hooks.

→ [[custom-directives]], [[lifecycle-hooks]], [[askvue]] (lessons learned)

---

### Q17: "Middleware auth di Nuxt — global vs per-route? Server vs client?"

**Jawaban:**
- `middleware/auth.ts` + `definePageMeta({ middleware: 'auth' })` per-route.
- Global middleware di `app/router.options` atau layout guard untuk whole area.
- Client-only check = **bukan security** (user bisa disable JS). Real security:
  server route (`server/api/*`) validate JWT/cookie, middleware hanya UX gate.
- `navigateTo('/login')` di middleware; handle token refresh via interceptor
  (axios) atau `$fetch` wrapper.

**Sinyal senior:** "client guard UX, server guard security" — split yang jelas.

→ Tahap 3 roadmap

---

## 6. Performance & Quality (area G)

### Q18: "Apa itu hydration mismatch? Cara debug & hindari?"

**Jawaban:**
- Server render HTML → client Vue "re-attach" & compare. Kalau output template
  berbeda (random, locale, timezone, `typeof window` branching), Vue warn
  + re-render sebagian = wasted work + flicker.
- Debug: Vue DevTools, console warning hydration, bandingkan HTML view-source
  vs DOM.
- Hindari: random/time di setup, conditional berdasarkan `window` langsung di
  template → pindah ke `onMounted` atau `<ClientOnly>` / `useMounted`.

**Sinyal senior:** menyebut strategi: `ClientOnly` untuk widget berat client,
`useId` untuk stable IDs.

→ Tahap 3

---

### Q19: "Bagaimana strategy testing di Vue app kamu?"

**Jawaban (AskVue):**

| Layer | Tool | Contoh |
|---|---|---|
| Unit logic | Vitest | composable `useChatStream`, Pinia store, `sanitize.ts` |
| Component | Vue Testing Library | `ChatBubble`, `MarkdownAnswer` (14 test lulus) |
| E2E | Playwright | login → chat → streaming → riwayat tersimpan |
| Visual (opsional) | Chromatic | LayoutCard variants |

- Prinsip: test *behavior* user (getByRole, emitted events), bukan implementasi
  internal. Mock fetch, jangan mock ref.
- Coverage target composable/store ≥80%, komponen presentasional cukup happy
  path + edge (empty, error).

**Sinyal senior:** "Vitest untuk speed, Playwright untuk integrasi; Testing
Library philosophy = test seperti user".

**Red flag:** "coverage 100% = quality" tanpa strategi.

→ [[askvue]] (14 test), Tahap 4 roadmap

---

### Q20: "Error handling di level aplikasi Vue — bagaimana?"

**Jawaban:**
- Global: `app.config.errorHandler` / Nuxt `onError` → toast user + log ke
  monitoring (Sentry).
- Per-async: try/catch di composable / `useAsyncData` `onError`.
- Render error boundary: `<NuxtErrorBoundary>` atau component error slot.
- Jangan swallow error diam-diam — EM mau tahu observability.
- Warn handler: `app.config.warnHandler` untuk filter noise di production.

AskVue: rencanakan errorHandler → toast + structured log (Tahap 4).

**Sinyal senior:** "error handling = user UX + observability + graceful
degradation, bukan hanya try/catch".

→ [[error-handling]]

---

## 7. Architecture & "big picture" (sering ditanya EM non-teknis)

### Q21: "Kenapa pilih Nuxt, bukan Vue + Vite SPA murni?"

**Jawaban (decision):**
- Butuh SEO/first-paint untuk landing/artikel → Nuxt SSR/SSG hybrid.
- `server/api` proxy untuk keep API key di server + avoid CORS.
- Auto-import, file-based routing = DX cepat untuk tim.
- Trade-off: build lebih kompleks, hydration cost, hosting butuh Node/edge
  (atau static + edge functions).
- Kalau purely dashboard internal after-login → SPA Vite sudah cukup
  (create-vue). AskVue punya playground `create-vue` (Tahap 5) sebagai pembanding.

**Sinyal senior:** "Nuxt = konvensi + SSR ecosystem; SPA = simpler deploy.
Pilih berdasarkan kebutuhan SEO & auth model, bukan tren".

→ Tahap 3, Tahap 5 roadmap

---

### Q22: "Kalau saya masuk tim dengan codebase Vue 2 + Options API + Vuex, apa yang kamu lakukan bulan pertama?"

**Jawaban (behavioral + technical):**
1. Jangan rewrite besar-besaran. Ship value dulu.
2. Pahami konvensi team (lint, structure, naming).
3. Fitur baru: Composition API + `<script setup>` kalau toolchain sudah Vue 2.7+ /
   migrasi kecil ke Vue 3; kalau belum, ikuti Options API existing.
4. Belajar Vuex → tahu mapping ke Pinia saat migrasi.
5. Suggest gradual: komposible baru dipakai lintas component, Vue 2.7 sebagai
   jembatan, test coverage sebelum upgrade.
6. Komunikasi risk: Vue EOL → security/maintenance argument ke EM.

**Sinyal senior:** empati codebase existing + incremental migration + risk
communication. **Red flag:** "rewrite semua ke Vue 3 composition week 1".

---

### Q23: "Bagaimana kamu keep up dengan ekosistem Vue?"

**Jawaban (jujur + systems):**
- Baca RFC/release notes Vue 3.x & Nuxt major.
- Ikut 1 learning path terstruktur (roadmap 82 + proyek AskVue = dual-loop
  teori↔praktik — ini jawaban konkret kamu).
- Kontribusi internal: doc komponen, ADR (architecture decision record) kecil.
- Evaluasi library via spike kecil, bukan HN hype.

**Sinyal senior:** menyebut *proses*, bukan cuma "baca blog".

→ [[askvue-vue-roadmap]]

---

## 8. Live-coding / whiteboard (kalau EM minta "coding bentar")

Siapkan mental model untuk 3 task klasik:

1. **Debounced search input** — `ref` + `watch` + debounce/composable; enter
   to select; loading & empty state. (AskVue search topik — kamu sudah punya.)
2. **Infinite scroll list** — `useIntersectionObserver` (VueUse) atau directive
   `v-lazy`; guard pagination race condition.
3. **Modal / Teleport** — `<Teleport to="body">`, `v-model` open, `@keydown.esc`,
   focus trap sederhana, scroll lock body.

Cara mengerjakan yang dinilai senior:
- Clarify requirements dulu (1–2 pertanyaan).
- Sebutkan state & events sebelum nulis template.
- Tulis composable/logic dulu, template belakangan.
- Sebutkan edge case: unmount cleanup, race condition, SSR safety.

---

## Checklist cepat malam sebelum 101

- [ ] Bisa jawab Q1–Q10 tanpa buka wiki (core)
- [ ] Siap 3 war story AskVue: SSR directive, DOMPurify onMounted, SFC `</script>`
- [ ] Siap 1 pertanyaan balik ke EM (stack, Pinia?, testing budget?, Vue 2/3?)
- [ ] Review [[askvue-vue-roadmap]] bagian "Cara Kerja: Teori ↔ Praktik"
- [ ] Kalau ditanya progress: Tahap 1 selesai (14 test lulus), Tahap 2–3 ongoing

## Related

- [[askvue-vue-roadmap]] — matriks 82 topik sebagai sumber kisi-kisi
- [[askvue]] — bahan cerita nyata (lessons learned)
- [[askvue-vue-roadmap]] — jalur belajar
- [[frontend-developer]] — target karir senior FE
