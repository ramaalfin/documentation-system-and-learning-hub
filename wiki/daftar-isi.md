---
title: "Daftar Isi Wiki"
type: index
created: 2026-12-24
updated: 2026-12-24
tags: [index, daftar-isi, toc, roadmap, ingest]
related:
  - index.md
  - ingest-index.md
  - learning/askvue-vue-roadmap.md
  - learning/askvue-progress.md
---

# Daftar Isi Wiki

Satu halaman daftar isi untuk membaca wiki secara berurutan. Dibagi menjadi dua kelompok besar:

1. **82 Topik roadmap.sh/vue** — urutan topik Vue/Nuxt sesuai roadmap.
2. **Hasil Ingest Wiki** — materi di luar roadmap (system design, arsitektur, AI/karier, database) beserta halaman sumbernya.

> Peta status & aksi roadmap: [Vue Roadmap](learning/askvue-vue-roadmap.md) · Tahapan belajar: [AskVue Progress](learning/askvue-progress.md) · Kronologi ingest: [Daftar Isi Ingest](ingest-index.md).

---

## Kelompok 1 — 82 Topik roadmap.sh/vue

### 1. Prasyarat & Bootstrapping
- Prasyarat: JavaScript Roadmap *(di luar 82 topik)*
- [#80 create-vue](learning/askvue-vue-roadmap.md) — gap (belum ada halaman konsep)

### 2. Components
- [#2 components](concepts/component-registration.md)
- [#6 events](concepts/component-events.md)
- [#12 single-file-components](concepts/single-file-components.md)
- [#13 attribute-inheritance](concepts/fallthrough-attributes.md)
- [#14 component-registration](concepts/component-registration.md)
- [#15 props](concepts/props.md)

### 3. Templates
- [#1 templates](concepts/template-syntax.md) → [vue-template-fundamentals](concepts/vue-template-fundamentals.md) · [template-compilation](concepts/template-compilation.md)

### 4. Directives
- Interpolation: [#27 v-model](concepts/component-v-model.md) · [#29 v-bind](concepts/template-syntax.md) · [#30 v-text](concepts/template-directives.md) · [#31 v-html](concepts/template-directives.md) · [#33 v-once](concepts/template-directives.md) · [#34 v-pre](concepts/template-directives.md)
- Conditionals: [#22 v-if](concepts/template-directives.md) · [#23 v-else-if](concepts/template-directives.md) · [#24 v-else](concepts/template-directives.md) · [#26 v-show](concepts/template-directives.md)
- Iterative: [#25 v-for](concepts/template-directives.md)
- Event Binding: [#28 v-on](concepts/template-directives.md) → [event-handling](concepts/event-handling.md)
- Templates: [#32 v-slot](concepts/slots.md) · [#35 v-cloak](concepts/template-directives.md)
- Induk: [#21 directives](concepts/template-directives.md)

### 5. Rendering
- [#3 conditional-rendering](concepts/template-directives.md)
- [#4 rendering-lists](concepts/template-directives.md)
- [#71 optimizing-renders](concepts/vue-performance.md)
- [#72 debugging](concepts/vue-debugging.md)

### 6. App Configurations
- [#19 global-properties](concepts/global-properties.md)
- [#60 app-configurations](concepts/nuxt-ssr-plugins.md)
- [#70 performance](concepts/vue-performance.md)
- [#73 error--warn-handler](concepts/error-handling.md) · [vue-debugging](concepts/vue-debugging.md)

### 7. API Styles
- [#41 composition-api](concepts/composition-api.md)
- [#42 options-api](concepts/options-api-vs-composition.md)

### 8. Lifecycle Hooks
- [#11 lifecycle-hooks](concepts/lifecycle-hooks.md)

### 9. Forms Handling
- [#8 input-bindings](concepts/template-syntax.md) · [component-v-model](concepts/component-v-model.md)
- [#39 modifiers](concepts/template-directives.md) · [component-v-model](concepts/component-v-model.md)
- [#49 forms](concepts/forms-validation.md)
- [#50 forms-handling](concepts/forms-validation.md)

### 10. Event Handling
- [#5 binding-events](concepts/event-handling.md) · [template-syntax](concepts/template-syntax.md)
- [#7 event-handling](concepts/event-handling.md)
- [#18 inline--method-handlers](concepts/event-handling.md)
- [#36 event-modifiers](concepts/event-handling.md) · [template-directives](concepts/template-directives.md)
- [#37 key-modifiers](concepts/event-handling.md) · [template-directives](concepts/template-directives.md)
- [#38 mouse-button-modifiers](concepts/event-handling.md) · [template-directives](concepts/template-directives.md)

### 11. Computed Properties
- [#9 computed-properties](concepts/reactivity-fundamentals.md)

### 12. Advanced Topics
- [#10 watchers](concepts/reactivity-fundamentals.md)
- [#16 slots](concepts/slots.md)
- [#17 provide--inject](concepts/provide-inject.md)
- [#20 async-components](concepts/async-components.md)
- [#40 custom-directives](concepts/custom-directives.md)
- [#62 plugins](concepts/nuxt-ssr-plugins.md) · [global-properties](concepts/global-properties.md)
- [#64 transition](concepts/vue-transitions.md)
- [#65 transition-group](concepts/vue-transitions.md)
- [#66 teleport-components](concepts/teleport-dynamic-components.md)

### 13. Ecosystems

**13a. SSR / SSG / Nuxt**
- [#58 ssr](concepts/nuxt-ssr-plugins.md)
- [#59 ssg](concepts/nuxt-ssr-plugins.md)
- [#61 nuxtjs](concepts/nuxt-ssr-plugins.md)
- [#79 vitepress](learning/askvue-vue-roadmap.md) — gap (belum ada halaman konsep)

**13b. Testing**
- [#74 vitest](concepts/vue-testing.md)
- [#75 vue-testing-library](concepts/vue-testing.md)
- [#76 playwright](concepts/vue-testing.md)
- [#77 cypress](learning/askvue-vue-roadmap.md) — gap (belum ada halaman konsep)

**13c. Forms (library)**
- [#51 vee-validate](concepts/forms-validation.md)
- [#52 vuelidate](concepts/forms-validation.md)
- [#53 formkit](concepts/forms-validation.md)

**13d. Routing**
- [#56 vue-router](concepts/nuxt-routing-middleware.md)
- [#57 routing](concepts/nuxt-routing-middleware.md)

**13e. Styling**
- [#63 tailwind-css](concepts/tailwind-css.md)
- [#67 vuetify](concepts/tailwind-css.md)
- [#68 quasar](concepts/tailwind-css.md)
- [#69 element-ui](concepts/tailwind-css.md)

**13f. State Management**
- [#54 state-management](concepts/pinia-state-management.md)
- [#55 pinia](concepts/pinia-state-management.md)

**13g. API Calls**
- [#43 api-calls](concepts/data-fetching-patterns.md)
- [#44 api-styles](concepts/data-fetching-patterns.md)
- [#45 fetch](concepts/data-fetching-patterns.md)
- [#46 axios](concepts/axios-interceptors.md)
- [#47 apollo](concepts/graphql-with-vue.md)
- [#48 tanstack-query](concepts/vue-query.md)

**13h. Mobile Apps**
- [#81 mobile-apps](learning/askvue-vue-roadmap.md) — dicoret dari scope
- [#82 capacitor](learning/askvue-vue-roadmap.md) — dicoret dari scope

**13i. Utilities**
- [#78 vueuse](concepts/vueuse.md)

---

## Kelompok 2 — Hasil Ingest Wiki

### System Design & Arsitektur
**Konsep**
- [system-design-fundamentals](concepts/system-design-fundamentals.md) — distributed systems, availability nines, CAP, load balancing
- [caching-and-partitioning](concepts/caching-and-partitioning.md) — strategi write cache, eviction, partitioning, consistent hashing
- [sql-vs-nosql](concepts/sql-vs-nosql.md) — SQL vs NoSQL, ACID, indexing, trade-off
- [software-architecture-patterns](concepts/software-architecture-patterns.md) — micro-frontend, BFF, API gateway, event-driven
- [high-concurrency-counters](concepts/high-concurrency-counters.md) — row locking, Redis buffer, worker flush, eventual consistency
- [database-design-principles](concepts/database-design-principles.md) — PRD → ERD → tabel → optimasi → relasi
- [database-relationships](concepts/database-relationships.md) — 1:1, 1:N, M:N via join table, FK

**Sumber (video)**
- [i-aced-technical-interviews-system-design-basics](sources/i-aced-technical-interviews-system-design-basics.md) — crash course system design: single server → scalable
- [every-software-architecture-pattern-explained](sources/every-software-architecture-pattern-explained.md) — empat pola arsitektur modern + trade-off
- [designing-a-database-like-a-senior-engineer](sources/designing-a-database-like-a-senior-engineer.md) — desain basis data produksi dari nol
- [belajar-system-design-likes-system](sources/belajar-system-design-likes-system.md) — studi kasus likes: hot row, Redis buffer, eventual consistency

### AI & Karier
**Konsep**
- [developer-as-ai-orchestrator](concepts/developer-as-ai-orchestrator.md) — developer sebagai orchestrator AI: spek → agent → review
- [ai-assisted-development-workflow](concepts/ai-assisted-development-workflow.md) — rules file, spesifikasi 5 bagian, delegasi CRUD/scaffolding
- [frontend-to-fullstack-transition](concepts/frontend-to-fullstack-transition.md) — transisi FE → full stack, end-to-end ownership
- [ai-era-engineering-roles](concepts/ai-era-engineering-roles.md) — peran design / product / forward deployed / systems engineer
- [domain-knowledge-over-tech-stack](concepts/domain-knowledge-over-tech-stack.md) — positioning berbasis sektor: stack × domain × bukti
- [engineering-judgment-ai-era](concepts/engineering-judgment-ai-era.md) — judgment vs "mid proxy to AI", drilling coding tangan
- [fundamentals-depth-interviews](concepts/fundamentals-depth-interviews.md) — interview senior menggali kedalaman konsep
- [end-to-end-ownership](concepts/end-to-end-ownership.md) — melawan red tape, operate at the border of possible
- [company-knowledge-trap](concepts/company-knowledge-trap.md) — jebakan knowledge satu perusahaan, aturan 5–7 tahun
- [technical-initiative](concepts/technical-initiative.md) — technical/product/organizational initiative vs ticket farming

**Sumber (video)**
- [front-end-development-is-dead](sources/front-end-development-is-dead.md) — front-end "mati" → peran jadi AI orchestrator + agent-first UI
- [ai-is-replacing-frontend-jobs](sources/ai-is-replacing-frontend-jobs.md) — 3 langkah bertahan: otomasi diri, full stack, domain
- [experienced-but-not-senior-enough](sources/experienced-but-not-senior-enough.md) — 5 alasan "senior on paper" + solusi
- [from-code-to-delivery-ai-developer-produktif](sources/from-code-to-delivery-ai-developer-produktif.md) — developer sebagai mandor/navigator, spesifikasi detail + AI rules

### Vue/Nuxt
**Konsep tambahan**
- [vue-progressive-framework](concepts/vue-progressive-framework.md) — filsafat progressive framework & ekosistem Vue
- [crud-data-management](concepts/crud-data-management.md) — CRUD lengkap via modal, Options & Composition API berdampingan

**Sumber dokumentasi (11)**
- [vue-templates](sources/vue-templates.md)
- [vue-directives](sources/vue-directives.md)
- [vue-error-and-warn-handler](sources/vue-error-and-warn-handler.md)
- [component-basics-listening-to-events](sources/component-basics-listening-to-events.md)
- [component-basics-passing-props](sources/component-basics-passing-props.md)
- [component-events](sources/component-events.md)
- [component-registration](sources/component-registration.md)
- [component-v-model](sources/component-v-model.md)
- [fallthrough-attributes](sources/fallthrough-attributes.md)
- [props-vuejs](sources/props-vuejs.md)
- [single-file-components](sources/single-file-components.md)

**Sumber video (2)**
- [vue-js-explained-in-100-seconds](sources/vue-js-explained-in-100-seconds.md) — inti Vue: komponen reaktif, template deklaratif, progressive framework
- [tutorial-vuejs-dasar-pzn](sources/tutorial-vuejs-dasar-pzn.md) — kelas Vue.js dasar PZN: motivasi framework, setup Vite, template → slots

### Proyek & CV
**Proyek (7)**
- [bht-speaker-notes](sources/bht-speaker-notes.md)
- [fe-hiring-platform](sources/fe-hiring-platform.md)
- [fiberzone](sources/fiberzone.md)
- [heyhao-app](sources/heyhao-app.md)
- [heyhao-web](sources/heyhao-web.md)
- [nms-presentasi-speaker-notes](sources/nms-presentasi-speaker-notes.md)
- [portfolio-cv-notes](sources/portfolio-cv-notes.md)

**CV (1)**
- [cv-rama-alfin](sources/cv-rama-alfin.md)

### Learning & Analisis
- [askvue-vue-roadmap](learning/askvue-vue-roadmap.md) — peta 82 topik roadmap.sh/vue
- [askvue-progress](learning/askvue-progress.md) — rencana 6 tahap & progress log
- [system-design-interview-prep](learning/system-design-interview-prep.md) — jalur belajar system design
- [vue-em-interview-kisi-kisi](learning/vue-em-interview-kisi-kisi.md) — kisi-kisi pertanyaan EM Vue
- [askvue-crud-team-learning](learning/askvue-crud-team-learning.md) — pembelajaran CRUD tim
- [second-brain-workflow-guide](analyses/second-brain-workflow-guide.md) — panduan penggunaan Second Brain
- [sgds-design-system-anatomy](analyses/sgds-design-system-anatomy.md) — anatomi design system SGDS

---

## Cakupan & update

- Total topik roadmap: **82** (77 bertanda halaman; 5 belum/tidak dibuat: #77 cypress, #79 vitepress, #80 create-vue adalah gap; #81 mobile-apps dan #82 capacitor dicoret dari scope).
- Total halaman sumber ingest: **29** (11 dokumentasi, 10 video, 7 proyek, 1 CV).
- Jika ada ingest baru (termasuk video *Engineering Thinking*), tambahkan halaman topiknya di **Kelompok 2 — Hasil Ingest Wiki** lalu tautkan dari halaman ini dan [Wiki Index](index.md).
