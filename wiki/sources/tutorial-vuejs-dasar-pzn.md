---
title: "Tutorial Vue.js Dasar (Programmer Zaman Now)"
type: source
created: 2026-10-29
updated: 2026-10-29
tags: [source, vue, video, indonesian, programmer-zaman-now, fundamentals, composition-api, tutorial, beginner]
sources: [https://youtu.be/G_IjpeXxAkE]
related:
  - "../entities/programmer-zaman-now.md"
  - "../learning/askvue-vue-roadmap.md"
  - "../concepts/vue-progressive-framework.md"
  - "../concepts/reactivity-fundamentals.md"
  - "../concepts/template-syntax.md"
  - "../concepts/props.md"
  - "../concepts/slots.md"
  - "../concepts/composition-api.md"
---

## Tutorial Vue.js Dasar (Programmer Zaman Now)

**File:** `archives/Tutorial Vue.js Dasar - Programmer Zaman Now (transcript).md`
**Sumber:** YouTube video (transcript penuh, ±263 KB / ±7.200 baris) — https://youtu.be/G_IjpeXxAkE
**Author:** [[programmer-zaman-now]] (Eko Kurniawan)
**Tipe:** Video tutorial lengkap (kelas, bukan overview) — Vue.js dasar dari nol sampai komponen + preview routing/Pinia

### Summary

Kelas Vue.js dasar berbahasa Indonesia dari Programmer Zaman Now. Cakupannya
hampir persis dengan fondasi yang diajarkan di [[askvue-vue-roadmap]] (Fundamentals
roadmap.sh #1–20), tapi dengan **gaya narasi kursus**: dimulai dari *mengapa*
(framework, sejarah, ekosistem), lalu *praktik* (setup proyek Vite), baru
materi teknis berurutan (template → reactivity → komponen). Penutup memberi
peta lanjutan: **3 hal penting front-end = komponen + routing + state
management** — dasar dasar ini sudah dibahas, routing & Pinia menyusul di
materi berikutnya.

### Alur materi (urutan video)

| #   | Bahasan                                                                                                                                                                 | Halaman wiki                                             |
| --- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------- |
| 1   | Prasyarat kelas: JavaScript, Node.js, HTML/CSS (TypeScript opsional, kelas pakai JS)                                                                                    | —                                                        |
| 2   | **Kenapa butuh framework?** — standarisasi tim; tanpa framework tiap orang gayanya beda → aplikasi sulit di-maintain                                                    | [[vue-progressive-framework]]                            |
| 3   | Sejarah Vue: dibuat Evan You, rilis 2013, open source, kini dikelola core team                                                                                          | [[vue-progressive-framework]] · [[programmer-zaman-now]] |
| 4   | **Komponen** = kumpulan kode independen (HTML+JS+CSS dalam satu file),Reusable; analogi: seperti function — tidak ada aturan ukuran, tujuannya dipakai berulang         | [[single-file-components]]                               |
| 5   | **Kenapa Vue?** — ekosistem dikembangkan core team sendiri (Vue Router, Pinia, Vite, Vitest) → integrasi mulus; kekurangan: ekosistem pihak ketiga tidak sebanyak React | [[vue-progressive-framework]]                            |
| 6   | Setup proyek: `npm create vite@latest nama -- --template vue`, `npm install`, `npm run dev`                                                                             | [[vue-template-fundamentals]]                            |
| 7   | Options API vs Composition API; kelas fokus Composition API (yang direkomendasikan)                                                                                     | [[options-api-vs-composition]] · [[composition-api]]     |
| 8   | **Template**: di-compile Vue ke JS lalu dirender ke DOM (bukan tampil mentah)                                                                                           | [[template-compilation]] · [[template-syntax]]           |
| 9   | Text interpolation `{{ }}` (terinspirasi Mustache.js); `v-html`; `v-bind` (+ shorthand `:`), argumen directive                                                          | [[template-syntax]] · [[template-directives]]            |
| 10  | Event handling `v-on`/`@`, handler method vs inline                                                                                                                     | [[event-handling]]                                       |
| 11  | **Reactive state**: `ref()` vs `reactive()`; kenapa akses `.value`                                                                                                      | [[reactivity-fundamentals]]                              |
| 12  | `computed` untuk nilai turunan                                                                                                                                          | [[reactivity-fundamentals]]                              |
| 13  | `watch` untuk efek samping (termasuk deep watch & array/object)                                                                                                         | [[reactivity-fundamentals]]                              |
| 14  | Lifecycle: `onMounted` dll.                                                                                                                                             | [[lifecycle-hooks]]                                      |
| 15  | **Komponen lanjutan**: buat komponen, props (`defineProps`), props validation                                                                                           | [[props]]                                                |
| 16  | Events antar-komponen: `defineEmits` / `$emit`                                                                                                                          | [[component-events]]                                     |
| 17  | **Slots**: default, named (`#nama`), scoped slot (data dari child ke parent)                                                                                            | [[slots]]                                                |
| 18  | `v-model` di komponen custom                                                                                                                                            | [[component-v-model]]                                    |
| 19  | Penutup: rujuk API docs resmi sebagai referensi lengkap; **next: routing (SPA) & Pinia (state management)**                                                             | [[nuxt-routing-middleware]] · [[pinia-state-management]] |

### Key takeaways (gaya penyampaian)

- **Motivasi dulu, mekanika belakangan** — setiap topik dibuka dengan
  pertanyaan ("Kenapa sih kita butuh framework?", "Kenapa istilahnya
  komponen?", "Kenapa belajar Vue?") lalu dijawab dengan skenario tim/produksi.
- **Analogi ke hal yang sudah dikenal** — komponen ≈ function yang reusable;
  `{{ }}` terinspirasi Mustache.js.
- **Trade-off eksplisit** — ekosistem Vue (stabil, dijaga core team) vs React
  (banyak pilihan tapi tersebar); disampaikan apa adanya, bukan marketing.
- **Belajar sambil praktik** — proyek dibuat dan dijalankan dulu di awal kelas,
  materi menyusul di atas proyek hidup.
- **Bahasa Indonesia kasual "teman-teman"** — ramah pemula, tanpa jargon
  mendadak; setiap istilah baru dijelaskan sebelum dipakai.

### Relevance untuk wiki ini

- **Setara kurikulum [[askvue-vue-roadmap]]** — cakupan video (template → props →
  emit → slots) hampir identik dengan Sesi 1–9; video bagus sebagai *pendengaran
  pendamping* untuk yang butuh penjelasan verbal sebelum/sembari latihan.
- **Melengkapi gap motivasi** — wiki punya halaman teknis lengkap tapi jarang
  memuat *mengapa* (standarisasi tim, sejarah 2013, alasan ekosistem
  core-team). Poin-poin itu tercakup di video dan sekarang dicatat di
  [[vue-progressive-framework]] sebagai konteks.
- **Konfirmasi urutan belajar**: video membuktikan urutan
  template → events → ref/computed/watch → lifecycle → komponen/props/emit/slots
  adalah jalur pemula yang teruji — sama dengan urutan di
  peta [[askvue-vue-roadmap]] (seksi 2–4: Components, Templates, Directives).

### Catatan kritis

- **Transcript ASR kacau**: "Vue" direkam sebagai "view" (bahkan "vew",
  "viuejs"), "Vite" jadi "feed"/"fit", "Mustache" jadi "mage/mastage",
  "TypeScript" jadi "typesript". Kutipan verbatim harus dikoreksi.
- **Ditujukan untuk JavaScript, bukan TypeScript** — instruktur menyatakan
  TS opsional; di wiki (AskVue) praktiknya TS, jadi contoh video perlu
  adaptasi `defineProps<{...}>()` saat dipakai.
- **Komposisi vs Options API**: video menekankan Composition API tapi tetap
  menjelaskan Options API sebagai target transformasi — sejalan dengan
  [[options-api-vs-composition]].
- **Tidak membahas Nuxt** — murni Vue + Vite. Materi routing/Pinia hanya
  disebut sebagai lanjutan; detail Nuxt ada di halaman wiki
  [[nuxt-routing-middleware]] dan [[nuxt-ssr-plugins]].
