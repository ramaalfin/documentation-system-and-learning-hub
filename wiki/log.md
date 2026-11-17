---
title: Wiki Log
type: log
created: 2026-09-13
updated: 2026-10-14
tags: [log, chronology]
---

# Wiki Log

Chronological record of all wiki operations.

## [2026-09-13] init | Wiki initialized

Created LLM Wiki system based on Karpathy's pattern. Set up directory structure, schema (AGENTS.md), and initial wiki files.

## [2026-09-13] migrate | Migrated to Git-based workflow

Migrated from Obsidian-dependent setup to Git-native workflow:
- Initialized Git repository
- Created helper scripts (sync.sh, search.sh, health.sh, new-source.sh)
- Updated AGENTS.md to use standard markdown links instead of Obsidian wikilinks
- Updated overview.md and conventions.md for Git workflow
- Set up GitHub as remote for cross-device sync via GitHub Mobile

## [2026-09-13] ingest | Vue Templates

Processed raw/Vue Templates.md. Created summary page (sources/), 3 concept pages (vue-template-fundamentals, template-directives, template-compilation). Covered Vue 3 template compilation pipeline, all major directives, static hoisting optimization, patch flags, and common pitfalls.

## [2026-09-13] upgrade | Second Brain Enhancement

Enhanced wiki to "Second Brain" system with new workflows:
- Added directories: learning/, career/, projects/, journal/, experiences/
- Updated AGENTS.md with 5 new workflows: Learning, Career, Projects, Journal, Experiences
- Created templates for all new categories
- Updated scripts (health.sh, search.sh) to support new directories
- Added new scripts: new-journal.sh, new-learning.sh, new-project.sh, new-experience.sh
- Updated overview.md and index.md with new categories
- Added status and priority fields to frontmatter format

## [2026-09-13] ingest | Second Brain Workflow Guide

Saved workflow guide for using Second Brain effectively. Created analyses/second-brain-workflow-guide.md with daily workflow, efficiency checklist, template reference, and best practices.

## [2026-09-13] learning | Vue.js Fundamentals

Created learning path for Vue.js. Established learning vuejs-fundamentals.md with goals, skills, milestones, and progress tracking. Linked to Vue Templates source and concepts.

## [2026-09-13] projects | Vue Portfolio

Created project for Vue portfolio. Established vue-portfolio.md with goals, timeline, milestones, and technologies. Linked to Vue Templates learning path and career goals.

## [2026-09-13] journal | Daily Entry

Created daily journal entry for 2026-09-13. Documented accomplishments, challenges, insights, and learning from Vue Templates study session. Linked to learning path, project, and source.

## [2026-09-13] link | Cross-reference Update

Updated related links across all Vue Templates pages:
- Source: vue-templates.md → added links to learning, project, journal
- Concept: vue-template-fundamentals.md → added links to learning, project
- All pages now properly interconnected for Second Brain multiplier effect

## [2026-09-13] expand | Vue Template Fundamentals

Expanded vue-template-fundamentals.md with detailed compilation pipeline sections:
- Added "Parse: HTML Template → Template AST" — pipeline, 14 AST node types, concrete AST JSON example, programmatic compilation with `compile()` API
- Added "Transform: Optimasi AST" — static hoisting, patch flagging (bitmask), tree flattening, block tree collection, v-once/v-memo handling
- Added "Generate: Render Function Output" — module mode vs function mode, generated helpers, render function anatomy, complete flow diagram
- Updated Key Takeaways with compilation pipeline summary

## [2026-09-15] ingest | Vue Directives

Processed raw/Vue Directives.md. Created summary page (sources/vue-directives.md) and concept page (concepts/custom-directives.md). Added custom directives (lifecycle hooks, binding args, DOM behaviors), memory leak prevention (unmounted cleanup), and v-html security (XSS risk). Updated index with 2 new entries.

## [2026-09-15] ingest | Vue Error And Warn Handler

Processed raw/Vue Error And Warn Handler.md. Created summary page (sources/vue-error-and-warn-handler.md) and concept page (concepts/error-handling.md) dalam bahasa Indonesia. Covered app.config.errorHandler, app.config.warnHandler, onErrorCaptured, error boundary pattern, async error handling, dan production setup. Updated index with 2 new entries.

## [2026-09-17] ingest | Component Registration

Processed raw/Component Registration.md. Created summary page (sources/component-registration.md) and concept page (concepts/component-registration.md) dalam bahasa Indonesia. Covered global registration (app.component()), local registration (components option, script setup), component name casing (PascalCase vs kebab-case), tree-shaking considerations. Updated index with 2 new entries.

## [2026-09-17] ingest | Single-File Components

Processed raw/Single-File Components.md. Created summary page (sources/single-file-components.md) and concept page (concepts/single-file-components.md) dalam bahasa Indonesia. Covered SFC structure (template/script/style), benefits, compilation pipeline, `<script setup>` vs Options API, separation of concerns discussion, src imports alternative. Updated index with 2 new entries.

## [2026-09-17] ingest | Props (Component Basics + Vue.js Guide)

Processed raw/Components Basics.md (Passing Props section) and raw/Props Vue.js.md. Created 2 source pages (sources/component-basics-passing-props.md, sources/props-vuejs.md) and 1 concept page (concepts/props.md) dalam bahasa Indonesia. Covered props declaration (array, object, TypeScript), reactive props destructure, static vs dynamic passing, one-way data flow, prop validation, boolean casting, object spread binding, custom events, slots, dynamic components. Updated index with 3 new entries.

## [2026-09-17] ingest | Component Events (Component Basics + Component Events)

Processed raw/Components Basics.md (Listening to Events section) and raw/Component Events.md. Created 2 source pages (sources/component-basics-listening-to-events.md, sources/component-events.md) and 1 concept page (concepts/component-events.md) dalam bahasa Indonesia. Covered emitting events ($emit, defineEmits), listening to events, event arguments, event validation (object syntax), TypeScript event typing, non-bubbling behavior, native event handling. Updated index with 3 new entries.

## [2026-09-17] ingest | Component v-model

Processed raw/Component v-model.md. Created summary page (sources/component-v-model.md) and concept page (concepts/component-v-model.md) dalam bahasa Indonesia. Covered defineModel() macro, under the hood (modelValue + update:modelValue), v-model arguments, multiple v-model bindings, custom modifiers, prop options, pre 3.4 usage comparison. Updated index with 2 new entries.

## [2026-09-17] ingest | Fallthrough Attributes

Processed raw/Fallthrough Attributes.md. Created summary page (sources/fallthrough-attributes.md) and concept page (concepts/fallthrough-attributes.md) dalam bahasa Indonesia. Covered attribute inheritance (single root), class & style merging, v-on listener inheritance, nested component forwarding, disabling inheritance (inheritAttrs: false), $attrs access, multi-root node handling, useAttrs() API. Updated index with 2 new entries.

## [2026-09-17] ingest | Template Syntax

Added concept page (concepts/template-syntax.md) untuk bagian Template Syntax dari raw/Vue Templates.md. Covered text interpolation, raw HTML (v-html), attribute binding (v-bind/:), JavaScript expressions, directives (arguments, dynamic arguments, modifiers). Updated index with 1 new concept entry.

## [2026-09-17] reorder | Concept Roadmap

Reordered Concepts section di index.md sesuai learning roadmap:
1. Components: Registration → SFC → Props → Events → v-model → Attribute Inheritance
2. Templates: Syntax → Fundamentals → Compilation
3. Directives: Built-in → Custom
4. App Configurations: Error/Warn Handler

## [2026-09-17] ingest | CV Rama Alfin Baehaqi

Processed raw/CV_Rama_Alfin.md. Created source page (sources/cv-rama-alfin.md) and entity page (entities/rama-alfin.md) — profil lengkap, tech stack, pengalaman kerja, proyek unggulan, pendidikan. Added entities directory. Updated index with 2 new entries.

## [2026-09-17] expand | Directives

Expanded concepts/template-directives.md dengan konten komprehensif:
- Directive syntax (arguments, dynamic arguments, modifiers)
- 10 built-in directives: v-bind, v-on, v-if/v-else-if/v-else, v-show, v-for, v-model, v-slot, v-pre, v-once, v-memo
- Detailed explanation, behavior notes, code examples, use cases
- Complete quick reference table, directive priority, best practices

## [2026-10-08] ingest | 4 proyek CV (GetJob, Fiberzone, HeyHao Web, HeyHao App)
Processed raw/fe-hiring-platform.md, raw/fiberzone.md, raw/heyhao-web.md, raw/heyhao-app.md. Created 4 source pages (sources/) and 4 project pages (projects/): getjob-hiring-platform, fiberzone, heyhao-web, heyhao-app. Updated entity rama-alfin (pengalaman kerja + proyek unggulan dikoreksi berdasarkan verifikasi kode: "50+ screens" → 21 layar, klaim latency/Lighthouse ditandai unverified). Updated index with 8 new entries. Raw files moved to archives/.

## [2026-10-08] career | Update CV_FE (stage 3)
Created wiki/career/CV_FE_Rama_Alfin.md as source of truth, rebuilt from verified project ingest: renamed "Hiring Management System" → "GetJob — Multi-Role Hiring Platform", rewrote Varnion/HeyHao/Fiberzone bullets with verified metrics (307 commit/54%, 21 screens not 50+, 99 Jest cases), removed unverified claims (Lighthouse 95+, coverage 35%→85%, <50ms latency, −45% query, full-stack backend claims). Generated PDF (3 pages) via scripts/build-cv.sh to ~/Documents/me/CV_FE_Rama_Alfin.pdf; previous version backed up as CV_FE_Rama_Alfin_prev-2026-10-08.pdf. Marked sources/cv-rama-alfin.md as superseded.

## [2026-10-08] career | CV_FE → Bahasa Indonesia
Menerjemahkan seluruh isi wiki/career/CV_FE_Rama_Alfin.md ke Bahasa Indonesia (heading, ringkasan, pengalaman kerja, keahlian, pengalaman proyek, pendidikan, bahasa). Istilah teknis tetap Bahasa Inggris. Catatan Akurasi dan anchor build script tidak berubah. PDF belum di-rebuild.

## [2026-10-08] ingest | Bangunindo: NMS Akses Internet & PMT/BHT PMS AI
Processed archives/NMS-presentasi-speaker-notes.md & archives/BHT-speaker-notes.md (salinan dari bangunindo/docs/legal/presentation). Created 2 source pages + 2 project pages (projects/nms-akses-internet.md, projects/pmt-bht-pms-ai.md). Verified via git: 325 commit NMS (Mei–Okt 2026), 281 commit BHT (Agu–Okt 2026); stack sebenarnya Vue/Nuxt — koreksi klaim slide "React, Next.js". Updated entity rama-alfin (pengalaman Bangunindo + 3 proyek), index (4 entri).

## [2026-10-08] career | CV_FE + Bangunindo (stage 3)
Added Professional Experience "Frontend Engineer · PT Bangunindo Teknusa Jaya (Jun 2026 – Sekarang)" + 3 project entries (NMS, PMT/BHT, NDH ongoing), updated summary & skills (Nuxt/Vue/Vuetify/Pinia). Rebuilt PDF — now 4 pages.

## [2026-10-08] ingest | Varnion Bali Company Profile
Processed archives/PORTFOLIO_CV_NOTES.md (dari repo varnion/company-profile-bali). Created source page (sources/portfolio-cv-notes.md) and project page (projects/varnion-bali-company-profile.md): halaman /product end-to-end, AOS + Framer Motion, font Causten self-hosted, 19 perubahan kode non-merge / +3.122 baris (Agu 2025). Added project entry to CV (pengalaman proyek, di bawah Fiberzone) + 2 index entries.

## [2026-10-08] maintenance | CV_FE_Rama_Alfin.md
Hapus pengalaman proyek NDH 2026 (entri proyek + bullet ongoing di pengalaman kerja) dan semua kalimat terkait metrik kode/baris (LOC, jumlah baris, perubahan kode) di seluruh CV. PDF di-rebuild.

## [2026-10-08] maintenance | CV_FE_Rama_Alfin.md
Pengalaman Proyek dipecah jadi "Proyek Perusahaan" (NMS, PMT/BHT — diberi catatan sistem internal, Varnion Bali, Fiberzone) dan "Proyek Pribadi" (GetJob, HeyHao Web, HeyHao Mobile); semua narasi kata "file" dihapus (kecuali diubah jadi deskripsi). PDF di-rebuild.

## [2026-10-08] projects | Portfolio Web (my-portfolio)
Sinkronkan portfolio web (Documents/work/my_project/my-portfolio) dengan CV: experiences.ts dirombak (tambah PT Bangunindo, koreksi periode Varnion Jun 2025–Mei 2026, Mahardika, INDI), projects.ts ditulis ulang 7 proyek (NMS, PMT/BHT, Fiberzone, Varnion Bali, GetJob, HeyHao Web, HeyHao Mobile) berdasarkan wiki — klaim tak terverifikasi dihapus (Lighthouse 95+, load time −35%, 50+ screens, latency <50ms, backend Prisma/Resend, 10x queries, happy clients 10+). `npm run build` sukses.

## [2026-10-09] learning | AskVue × Vue Roadmap
Fetch roadmap.sh/vue (82 topik dari repo GitHub roadmap.sh). Created wiki/learning/askvue-vue-roadmap.md: matriks 82 topik → status (71 implement, 4 gap: options-api/cypress/vitepress/create-vue, 5 baca-saja, 2 dicoret), diselaraskan dengan 12 halaman wiki/concepts. Keputusan proyek: AskVue (Nuxt 4 + Composition API, API publik Pollinations/Rick and Morty GraphQL/Wikipedia/ReqRes).

## [2026-10-09] learning | Dual-loop rencana AskVue
Restruktur wiki/learning/askvue-vue-roadmap.md: tambah pola kerja "Teori ↔ Praktik" (5 langkah siklus: topik → baca → halaman concepts → kode AskVue → test → sinkron) dan rencana 6 tahap dengan tabel per tahap (topik roadmap → halaman concepts target → tugas proyek → verifikasi). Ditautkan dari vuejs-fundamentals.

## [2026-10-09] projects | AskVue
Linked wiki dengan repo eksternal Documents/work/my_project/askvue (Nuxt 4 starter: app/, content/, components Counter+Alert, Nuxt Content v3, belum ada commit). Created wiki/projects/askvue.md (path repo, kondisi, goals, 6 milestone → matriks roadmap, struktur target). Registered path di AGENTS.md bagian Linked Repositories; ditautkan dari index.md dan askvue-vue-roadmap.

## [2026-10-09] learning | Tahap 1 teori — 7 halaman concepts + urutan baca
Konvensi kedalaman concepts dicatat di conventions.md (wajib lengkap per dokumentasi resmi Vue/Nuxt). Created wiki/concepts/{slots,provide-inject,async-components,reactivity-fundamentals,lifecycle-hooks,event-handling,global-properties}.md (623–813 baris/halaman, semua dengan blok Urutan baca + sumber docs). Extended template-directives.md (+343 baris: v-text, v-html, v-cloak, modifier lengkap; fix contoh .sync Vue 2). Penanda roadmap-order ditambahkan ke 10 halaman concepts lama; daftar nominal 1–82 ditambahkan di askvue-vue-roadmap.md. Index concepts diperbarui (19 halaman). Teori Tahap 1 (topik 1–40) selesai; praktik AskVue menyusul.

## [2026-10-09] learning | Audit + perbaikan kedalaman 12 halaman concepts lama
Audit standar kedalaman: 12/12 gagal (semua tanpa Sumber docs, Pitfall, catatan Nuxt). Perbaikan via 4 agent paralel — semua halaman kini memenuhi standar: sources berisi URL docs resmi, bagian Sumber, Pitfall/Solusi, Perbandingan, Quick Reference, Best Practices, catatan Nuxt/SSR, catatan TypeScript. Line count: custom-directives 154→762, component-registration 158→857, single-file-components 213→1027, error-handling 231→716 (+ roadmap-order #73), template-compilation 242→520 (pembagian kerja dengan vue-template-fundamentals 891→1130), component-events 257→596, fallthrough-attributes 281→721, template-syntax 313→784, component-v-model 342→768, props 348→737, template-directives 868→1211. Total concepts: 9.3k → 15k+ baris. Koreksi klaim basi (boolean casting, .sync, key kebab-case, flag patch, teks campur Mandarin).

## [2026-10-09] projects | AskVue — praktik Tahap 1
Di repo Documents/work/my_project/askvue: pasang Tailwind v4 (@tailwindcss/vite), Vitest 5 + Vue Testing Library 8 + jsdom, marked + DOMPurify. Dibuat app/pages/chat.vue (sidebar topik v-show + search debounce watch 250ms, ringkasan sesi computed, riwayat localStorage onMounted + watch deep persist, v-lazy), ChatBubble.vue (props tipe + emit copy), ChatInput.vue (defineModel + Enter/Shift+Enter), MarkdownAnswer.vue (marked + DOMPurify sanitasi client-side), LayoutCard.vue (named + scoped slot), plugins/lazy.ts (directive IntersectionObserver). Verifikasi: 14/14 test lulus, npm run build sukses, SSR /chat / /about 200. Gotcha: literal </script> di string SFC memutus blok script (di-escape <\/script>). Sisa: defineAsyncComponent + Suspense. Project page + roadmap progress log diupdate.

## [2026-10-10] ingest | Front-End Development is dead. Here's what to do next
Processed raw/"Front-End Development is dead. Here's what to do next.md" (video transcript, Dominik Gronkiewicz, 2026-06-23). Created source page (sources/front-end-development-is-dead.md), entity (entities/dominik-gronkiewicz.md), dan 2 concept pages: concepts/agent-first-ui.md (desain untuk audiens manusia + AI agent: semantic HTML, JSON-LD, API-first/MCP, idempotency, WCAG) dan concepts/developer-as-ai-orchestrator.md (spek → agent → review, outcome billing, perbandingan pure coder vs orchestrator). Updated career/frontend-developer.md (section "Shift 2026"), index (4 entri + section "7. AI & Career"), 4 pages saling terhubung. Catatan kritis: angka "50% bot" & "gaji puncak 2022" ditandai unverified. Raw file dipindah ke archives/.

## [2026-10-12] ingest | I ACED my Technical Interviews knowing these System Design Basics
Processed raw/"I ACED my Technical Interviews knowing these System Design Basics.md" (video transcript, Kiki's Bytes, 2024-09-10). Created source page (sources/i-aced-technical-interviews-system-design-basics.md), entity (entities/kikis-bytes.md), 3 concept pages: concepts/system-design-fundamentals.md (distributed systems, availability nines, CAP CP vs AP, load balancing algorithms + SPOF), concepts/caching-and-partitioning.md (write-through/around/back, eviction LRU/FIFO/LFU, partitioning 3 metode, consistent hashing), concepts/sql-vs-nosql.md (4 tipe NoSQL, ACID, indexing + trade-off read/write). Plus learning path: learning/system-design-interview-prep.md (5 skill area, 4 milestones, resource links dari video). Updated index (6 entri + section "8. System Design"). Raw file dipindah ke archives/.

## [2026-10-12] learning | Kisi-kisi Pertanyaan EM — Vue Engineer 101
Created learning/vue-em-interview-kisi-kisi.md: 23 pertanyaan tipikal EM untuk menguji pemahaman Vue engineer, diambil dari area roadmap 82 topik (reactivity, components, composition API, data fetching, state/routing/SSR, performance/testing, architecture big-picture). Setiap butir berformat Q → Jawaban (decision→alternatives→consequences) → Sinyal senior → Red flag, dengan contoh konkret dari AskVue (war story SSR directive, DOMPurify onMounted, SFC `</script>` trap). Ditambah live-coding mental model (debounced search, infinite scroll, teleport modal) dan checklist malam sebelum 101. Updated index.md (Learning).

## [2026-10-14] ingest | Vue.js Explained in 100 Seconds
Processed raw/"Vue.js Explained in 100 Seconds.md" (video transcript, Fireship, 2020-04-03). Created source page (sources/vue-js-explained-in-100-seconds.md), entity (entities/fireship.md), dan 1 concept page: concepts/vue-progressive-framework.md (filsafat "progressive framework", 6 cara pakai Vue, jalur scaling-up/tooling, routing, state management, plugin system `app.use`, tabel ekosistem resmi & governance, perbandingan Vue CLI vs Vite / Vuex vs Pinia / SPA vs SSR vs SSG; roadmap-order 54–62, 403 baris, sumber docs resmi). Updated index (3 entri + section "9. Framework & Ecosystem") dan learning/vuejs-fundamentals (2 resources). Catatan kritis: video 2020 (contoh Options API, transcript ASR buruk, bagian promosi). Raw file dipindah ke archives/.

## [2026-10-09] learning | Tahap 2 teori — 7 concepts baru
7 halaman concepts (#41–#53, 7.258 baris): composition-api, options-api-vs-composition, data-fetching-patterns, axios-interceptors, graphql-with-vue, vue-query, forms-validation. Perbarui index.md (seksi "API, Data & Forms"), matriks roadmap, referensi silang basi. Rantai urutan baca #41→#53 lengkap.

## [2026-10-15] projects | AskVue — Tahap 2 praktik selesai
Repo AskVue: deps axios/zod^3/vee-validate/vue-query/apollo+graphql^16; baru `useChatStream` (SSE Pollinations), `utils/api-client` (interceptor Bearer + refresh401 single-flight), `useAuth`, `utils/login-schema` (Zod), `plugins/vue-query` + `plugins/apollo`, `pages/login` (vee-validate), `pages/katalog` (REST Vue Query vs GraphQL Apollo), ChatInput prop pending. Verifikasi: 30/30 test (baru 7 interceptor + 9 form), build sukses, SSR 4 rute 200. Update projects/askvue.md (lessons 6–9), askvue-vue-roadmap (tabel praktik + Progress Log). Belum di-commit.

## [2026-10-15] learning | Tahap 3 teori — 3 concepts baru
3 halaman concepts (#54–#62, 4.009 baris): pinia-state-management (1.274), nuxt-routing-middleware (1.466), nuxt-ssr-plugins (1.269). Referensi basi forms-validation → pinia diperbarui; index.md seksi "11. State, Routing & SSR"; matriks roadmap 54–62 ditautkan. Keputusan: verifikasi E2E Playwright digeser ke Tahap 4 (dual-loop — teori Playwright #74–76 belum ada halaman). Temuan: definePageMeta({ssr:false}) tidak ada di Nuxt 4 (jalur resmi routeRules) — katalog.vue perlu diperbaiki di praktik Tahap 3.

## [2026-10-15] projects | AskVue — Tahap 3 praktik selesai
Repo AskVue: deps pinia ^4 + @pinia/nuxt + pinia-plugin-persistedstate; stores chat/settings (persist pick) + user (persist manual plugin auth.client), middleware auth (?redirect=), plugins analytics.client + useAnalytics, pages topik/[slug] (12 topik, 404), artikel (Nuxt Content prerender), admin (protected), katalog ssr:false via routeRules; useAuth.ts dihapus, login/chat di-refactor ke store. Verifikasi: 48/48 test (baru stores 14 + auth-middleware 3), build 40 route ter-prerender (crawlLinks), smoke produksi 9 rute 200 + /topik/tidak-ada 404 + /admin 302 → /login. Gotcha: pinia.use sebelum install menahan plugin di toBeInstalled; subscriber persist perlu await flush; vi.hoisted utk stub auto-import middleware; Nuxt Content v3 .all() bukan .find(), order meta.date 500 (sort JS); /admin prerender:false agar middleware jalan per-request. Update projects/askvue.md (lessons 10–13), askvue-vue-roadmap (tabel + Progress Log). Belum di-commit.

## [2026-10-16] learning | Tahap 4 teori — 7 concepts baru
7 halaman concepts (#63–#78, 9.221 baris): tailwind-css (962, #63 + ringkas #67–69), vue-transitions (1.384, #64–65), teleport-dynamic-components (1.014, #66), vue-performance (1.511, #70–71), vue-debugging (918, #72 + ringkas #73), vue-testing (2.014, #74–76), vueuse (1.418, #78). Rantai urutan baca #62→#78 tersambung (error-handling & nuxt-ssr-plugins diperbarui). index.md seksi baru "12. Performance & Quality"; matriks 63–78 ditautkan; tabel rencana Tahap 4 disesuaikan (transisi/teleport + vueuse masuk). Koreksi dari verifikasi fetch: path docs Vue performance/debugging berubah; useDebounceFn di kategori shared/ tanpa leading/trailing. Lanjut: praktik Tahap 4 di AskVue.

## [2026-10-16] projects | AskVue — Tahap 4 praktik selesai
Repo AskVue: deps baru @vueuse/core ^15 + @playwright/test ^1.64 (chromium). Fitur: chat.vue useDebounceFn (cari topik), TransitionGroup bubble + Transition sidebar/toast, v-memo [role,content,streaming] pada bubble streaming, tombol "Hapus riwayat" → ConfirmDialog (Teleport + Escape via useEventListener), toast "Pesan disalin" pindah ke infra global. Baru: ConfirmDialog.vue, ToastStack.vue, useToast.ts (useState — transient, bukan Pinia), plugins/error-handler.ts (config.errorHandler → console.error + toast; Vue matikan log otomatis saat handler diset), stores/chat.ts clearHistory(), login.vue tambah .prevent. Test: useChatStream.spec.ts (5: akumulasi delta+onChunk, buffer baris terpotong, baris rusak diabaikan, HTTP error, fetch reject) → 53/53 unit; playwright.config.ts + e2e/askvue.spec.ts (4 skenario di-mock: login ReqRes, chat SSE Pollinations, persist reload, guard /admin) → 4/4 E2E. Verifikasi: build sukses; smoke SSR /, /chat, /login, /artikel, /topik/[slug] 200, /admin 302, topik tak dikenal 404. Gotcha E2E: klik Playwright sebelum hydration Vue = native form GET submission (URL jadi query string) — fix waitForLoadState('networkidle') setelah goto. Update projects/askvue.md (kondisi, tree, goals, milestones, teknologi, lessons 14–16), askvue-vue-roadmap (matriks 63–78, tabel + Progress Log). Sisa Tahap 4 (Lighthouse CI, coverage ≥80%) digeser setelah Tahap 5. Belum di-commit.

## [2026-10-16] learning | vue-dari-nol — jalur Fundamentals 1–20
User melaporkan Fundamentals (#1–20) sulit dipahami; materi wiki yang ada bergaya referensi (700–2.000 baris), bukan kursus. Dibuat learning/vue-dari-nol.md: 9 sesi berurutan (rendering deklaratif → v-bind/event → v-model → v-if/v-for → computed/watch → komponen/props → emit/slots → lifecycle/composables → sisa fundamentals ringkas), tiap sesi berisi inti to-the-point, contoh mini, latihan, tautan bacaan lanjutan ke halaman concepts. Gaya: dokumentasi resmi dipadatkan. Ditautkan di index.md Learning. Mulai diajarkan Sesi 1 di chat.

## [2026-10-21] projects | UrbVuln 3D — dokumen bisnis hackathon
Buat projects/3d-urban-climate-vulnerability-index.md: business document lengkap untuk tema hackathon "3D Urban Climate Vulnerability Index" (dipilih dari 3 ide — yang paling feasible dalam 10 hari). Isi: problem statement, solution, market & business model (4 lini pendapatan), technical architecture (PostGIS/GeoServer/Kepler.gl), rencana 10 hari + milestone M1-M3, risiko & mitigasi, go-to-market, competitive advantage. Tautkan di index.md Projects.

## [2026-10-28] ingest | AI Is Replacing Frontend Jobs, Here's How to Survive
Processed raw/"AI Is Replacing Frontend Jobs, Here's How to Survive.md" (video transcript, theSeniorDev, ±13 menit, 2026-10). Di-fetch via oEmbed (judul/kanal) + shortDescription (chapter) + youtube-transcript-api (transcript penuh). Created source page (sources/ai-is-replacing-frontend-jobs.md: 3 langkah + tabel chapter + catatan kritis atas klaim promosi), entity (entities/theseniordev.md, termasuk perbandingan posisi vs dominik-gronkiewicz), dan 3 concept pages: concepts/frontend-to-fullstack-transition.md (otomasi lapisan verifikasi, piramida CI, peta skill end-to-end, replika backend domain lama, dua jalur job hunting, timeline 3–6 bulan, checklist 90 hari), concepts/ai-era-engineering-roles.md (design / product / forward deployed / systems engineer: fokus, sinyal, metrik, pitfall + cara memilih), concepts/domain-knowledge-over-tech-stack.md (nilai = stack × domain × bukti, 4 lapis domain, pemetaan sektor dari proyek wiki, formula resume domain-first). Updated career/frontend-developer.md (section "Rencana 2026–2027" + target 90 hari), index.md (5 entri + seksi 7). Raw file dipindah ke archives/. Klaim ditandai unverified: timeline 3–6 bulan & rasio 70/30 berasal dari pengalaman penjual program mentorship; "only juniors do side projects" terlalu absolut.

## [2026-10-29] ingest | Tutorial Vue.js Dasar (Programmer Zaman Now)
Processed archives/"Tutorial Vue.js Dasar - Programmer Zaman Now (transcript).md" (video transcript penuh, ±263 KB, YouTube https://youtu.be/G_IjpeXxAkE). Di-fetch via oEmbed (judul/kanal) + youtube-transcript-api. Created source page (sources/tutorial-vuejs-dasar-pzn.md: alur 19 bab dari motivasi framework/ sejarah Evan You 2013 / setup Vite → template, reactivity, lifecycle → props/emit/slots/v-model + key takeaways gaya narasi & catatan kritis ASR) dan entity (entities/programmer-zaman-now.md — Eko Kurniawan, technical architect 11+ tahun; tabel perbandingan vs fireship). Update: index.md (3 entri), learning/vue-dari-nol.md (video = pendengaran pendamping Sesi 1–9, cakupan setara). Keputusan: user meminta gaya narasi PZN diadopsi → conventions.md seksi baru "Gaya Narasi (sejak 2026-10-29)" (pertanyaan-motivasi → konteks tim → analogi → praktik → trade-off → bahasa kasual; concepts tetap standar teknis ≥300 baris). Perbandingan dengan wiki: cakupan video ≈ vue-dari-nol Sesi 1–9; gap wiki yang diisi video = motivasi "kenapa framework" (standarisasi tim), sejarah Vue, framing "3 hal penting: komponen + routing + State management". Raw file dipindah ke archives/.

## [2026-10-29] learning | Hapus jalur belajar gaya lama, PZN jadi acuan tunggal
Perintah user: hapus file belajar Vue/Nuxt yang tidak sejalan gaya Programmer Zaman Now. Dihapus permanen: learning/vue-dari-nol.md (9 sesi gaya docs-dipadatkan) dan learning/vuejs-fundamentals.md (tracker goals/milestones gaya lama). learning/askvue-vue-roadmap.md ditulis ulang mengikuti gaya PZN: pembuka "kenapa butuh peta belajar" (kamus vs kursus, standarisasi tim) + "kenapa belajar lewat proyek" (analogi renang, framing 3 hal penting: komponen/routing/state management dari kelas PZN), dual-loop diberi motivasi (hafalan lupa vs copy-paste buta), matriks 82 topik + tabel tahap + Progress Log dipertahankan sebagai data. Sinkronisasi tautan: 30+ referensi [[vuejs-fundamentals]]/[[vue-dari-nol]] di sources/concepts/projects/career/learning lain dialihkan ke [[askvue-vue-roadmap]]; index.md Learning dirapikan (2 entri lama diganti); programmer-zaman-now.md & tutorial-vuejs-dasar-pzn.md (frontmatter duplikat + narasi "Sesi 1–9" yang merujuk file terhapus) diperbaiki. log.md & journal/2026-09-13 dibiarkan sebagai catatan historis. scripts/health.sh: 0 broken link.

## [2026-10-29] lint | Concepts Vue/Nuxt diselaraskan gaya PZN
Cek 37 halaman concepts bertanda roadmap-order (semua ≥400 baris, penanda roadmap-order utuh — tidak ada yang dihapus). Perbaikan: (1) vue-query.md — satu-satunya Vue concept tanpa blok "Urutan baca" seragam (header lama diganti format standar > Sebelumnya/Berikutnya/Peta + pembuka Kenapa); (2) 16 file dengan entri frontmatter related duplikat ../learning/askvue-vue-roadmap.md (bekas pengalihan vuejs-fundamentals + vue-dari-nol kemarin) dibersihkan via script; (3) semua 37 concepts kini dibuka pembuka "Kenapa…" gaya PZN (pertanyaan motivasi → analogi konteks tim/produksi → jembatan ke badan teknis), disisipkan setelah blok Urutan baca tanpa mengurangi kedalaman teknis — 11 ditulis manual (template-syntax, template-directives, reactivity-fundamentals, props, slots, component-events, composition-api, pinia-state-management, nuxt-routing-middleware, nuxt-ssr-plugins, vue-query), 26 via script dengan teks per-topik. updated: 2026-10-29 di semua file tersentuh. 7 concepts non-Vue/Nuxt (system-design, AI career) di luar cakupan, tidak diubah. Health check: 0 broken link, 0 duplikat.

## [2026-11-06] setup | Claude Code + Mimo v2.6 di VS Code
Update model LLM ke mimo-v2.6-pro / mimo-v2.6-flash: (1) ~/.zshrc — ANTHROPIC_BASE_URL/AuthToken dipertahankan, semua model default diganti dari mimo-v2.5-pro ke mimo-v2.6-pro (opus/sonnet) dan mimo-v2.6-flash (haiku); (2) ~/.claude/settings.json — tambah modelSettings mimo-v2.6-flash (effortLevel low); (3) VS Code settings.json — tambah claudeCode.environmentVariables agar ekstensi anthropic.claude-code melewatkan variabel Mimo. Sesi terminal perlu restart / source ~/.zshrc agar berlaku.

## [2026-11-07] ingest | Every Software Architecture Pattern Explained (theSeniorDev)

Processed raw/every-software-architecture-pattern-explained.md (YouTube https://youtu.be/2malNzTrMN0). Created source page (sources/every-software-architecture-pattern-explained.md), 1 concept page (concepts/software-architecture-patterns.md covering micro-frontend, BFF, API gateway, event-driven with comparison table, pitfalls, best practices), updated entity theseniordev.md (new video entry), index.md (2 entries: 1 source + 1 concept under System Design). Catatan: transkrip video tidak tersedia saat ingest; rangkuman diturunkan dari judul video + pengetahuan umum keempat pola, klaim spesifik ditandai unverified. Raw file dipindah ke archives/.

## [2026-11-02] learning | template-syntax — narasi diselaraskan gaya PZN
Cek & rombak narasi concepts/template-syntax.md (851 baris, #1 & #8): (1) pembuka diperkuat dengan blok "Praktik dulu, baru teori" — cuplikan App.vue siap-jalan (v-model input nama) sebelum teori, ditautkan ke [[tutorial-vuejs-dasar-pzn]]; (2) tiap 7 seksi utama kini dibuka pertanyaan "Kenapa…" gaya PZN (text interpolation, raw HTML/XSS, attribute binding, ekspresi JS, directive v-, class/style istimewa) — teknis tidak dikurangi, hanya framing; (3) paragraf intro campur-Inggris kaku ("declaratively bind rendered DOM") ditulis ulang bahasa Indonesia kasual; (4) bagian baru "Praktik di AskVue (konteks nyata)" memetakan materi ke kode nyata (v-model textarea chat, :class sidebar, :disabled streaming, DOMPurify untuk v-html); (5) frontmatter: related + tutorial-vuejs-dasar-pzn, updated 2026-11-02. Sisa seksi (TypeScript, Nuxt/SSR, Pitfall, Perbandingan, Quick Reference, Best Practices) dibiarkan — sudah sesuai standar konvensi concepts. Health check bersih.

## [2026-11-08] concept | CRUD Data Management
Created wiki/concepts/crud-data-management.md (ringkasan) + 7 file kasus di wiki/concepts/cases/crud/ (index, item-index, item-add, item-edit, item-detail, item-delete, pinia-store). Implementasi tabel index, tambah/edit/detail/hapus via modal, Options API dan Composition API berdampingan, dengan routing dan cross-reference ke 13 konsep terkait. Ditambahkan penjelasan narrative untuk setiap snippet kode di semua 7 file kasus.

## [2026-11-11] ingest | experienced, but not Senior enough? (theSeniorDev)
Processed raw/experienced-but-not-senior-enough.md (YouTube https://youtu.be/kKix21IAUmM, theSeniorDev, 14:21, 7 chapter). Transkrip penuh (449 segmen) di-fetch via yt-dlp subtitle json3 (en-orig) karena timedtext API kosong (PO token) dan panel transcript YouTube error 400. Created source page (sources/experienced-but-not-senior-enough.md: 5 alasan "senior on paper" + tabel chapter + solusi ringkas + catatan kritis atas promosi & angka tanpa sumber) dan 5 concept pages: concepts/engineering-judgment-ai-era.md (paper tiger, mid proxy to AI, drilling 30 menit/hari), concepts/fundamentals-depth-interviews.md (pola "just enough", pola pertanyaan 3 lapis Core Web Vitals, katalog kedalaman Vue/Nuxt dari wiki), concepts/end-to-end-ownership.md (silo/red tape, atur paparan Level 1–5, pindah tim hanya jika scope berubah), concepts/company-knowledge-trap.md (jebakan teknis+domain, aturan 5–7 tahun, jalur referensi eksternal), concepts/technical-initiative.md (internalized "no" → ticket farming, 3 bentuk initiative, pola Jumat sore 12 minggu). Updated: entity theseniordev.md (video entry), index.md (1 source + 5 konsep di seksi 7), career/frontend-developer.md (self-check "senior on paper" 5 sumbu). Raw file dipindah ke archives/. Klaim ditandai unverified: aturan 5–7 tahun, "mayoritas perusahaan live coding", "AI menulis 99% kode", 12 minggu — heuristik mentorship tanpa data pasar.

## [2026-11-12] restructure | Peta Vue hierarkis + pemisahan progress
Merombak arsitektur wiki belajar Vue/Nuxt sesuai hierarki visual roadmap.sh/vue (PDF Sep 2025). (1) wiki/learning/askvue-vue-roadmap.md ditulis ulang jadi **peta murni**: seksi 1–13 mengikuti pohon PDF (Prasyarat → Components/Templates/Directives/Rendering → App Config/API Styles/Lifecycle/Forms/Event/Computed → Advanced Topics → Ecosystems 13a–13i), tiap baris = #ID · topik · aksi · status · halaman wiki; nomor #1–82 dipertahankan sebagai ID stabil (38 frontmatter roadmap-order tidak berubah). (2) Baru wiki/learning/askvue-progress.md: Cara Kerja dual-loop, Rencana 6 Tahap, dan Progress Log dipindah utuh dari file lama (527 → peta 300 + progress 265 baris; Status Log tidak lagi ditulis di 2 tempat). (3) Sinkronisasi 72 referensi di 41 file: blok "Urutan baca" & baris Related di 37 concepts + vue-em-kisi-kisi, projects/askvue, sources/tutorial-pzn — penomoran lama "bagian A–H" diganti seksi baru ("seksi 13g. API Calls" dsb.); rujukan tabel/verifikasi tahap dialihkan ke [[askvue-progress]]. (4) conventions.md: bagian "Urutan Baca" → "Peta & Urutan Baca" (larangan pakai penomoran A–H lama). (5) index.md: entri Learning dipisah jadi peta + progress. (6) scripts/health.sh ditulis ulang: dulu cek hanya 4 folder (learning/career/projects tak dicek), counter subshell selalu 0, dan contoh kode ikut terdeteksi — kini strip blok kode + inline code, dukung alias/anchor/jalur relatif, lewati template & log historis. (7) Fix bug nyata: 16 link [[../X]] di concepts/cases/crud/ salah tingkat (file 3 level dalam) → [[X]]. Health check: 0 orphan, 5 broken link tersisa = [[agent-first-ui]] (halaman memang belum pernah dibuat, celah pra-ada sejak 2026-10-10), 3 file NMS tanpa frontmatter (pra-ada).

## [2026-11-12] feature | Anchor heading di peta Vue (klik topik → section tepat)
Kolom Wiki wiki/learning/askvue-vue-roadmap.md kini memakai 71 anchor [[halaman#Judul]] — klik topik mendarat tepat di sectionnya walau satu halaman menampung banyak topik (18 halaman multi-topik; contoh template-directives menampung 19 topik). Aturan penulisan anchor ditentukan empiris lewat Obsidian CLI (bukan tebakan): (1) teks heading anchor wajib TANPA karakter '#' — parser subpath Obsidian gagal saat # ada di tengah/awal selain bentuk ## awal (teruji: heading "B. #58 SSR…" → link ber-# gagal, tanpa-# justru cocok persis; "#52 Vuelidate…" ditulis "52 Vuelidate…"), (2) backtick tidak perlu (normalisasi otomatis), (3) kurung/kolon/em-dash aman. Verifikasi navigasi penuh via openLinkText: 71/71 anchor mendarat di file + baris heading yang benar. Temuan turunan: 5 nama file kembar sources/concepts (component-v-model, component-events, component-registration, fallthrough-attributes, single-file-components) — link polos DARI LUAR wiki/concepts/ deterministically resolved ke sources/ (file summary, bukan konsep); 10 link di peta dipath-kan wiki/concepts/…, sisa 21 link di 16 file luar concepts masih berisiko (pra-ada, belum diubah). scripts/health.sh: tambah cek path-link root-relative; 2 file scratch uji dihapus. Health: 0 broken link baru (sisa: [[agent-first-ui]] celah pra-ada + 3 file NMS tanpa frontmatter).
