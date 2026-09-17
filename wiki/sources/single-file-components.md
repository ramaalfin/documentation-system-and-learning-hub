---
title: "Single-File Components"
type: source
created: 2026-09-17
updated: 2026-09-17
tags: [vue, vue3, sfc, single-file-components, source]
related:
  - "../concepts/single-file-components.md"
  - "../concepts/component-registration.md"
  - "../learning/vuejs-fundamentals.md"
---

## Single-File Components

**Source:** [vuejs.org/guide/scaling-up/sfc](https://vuejs.org/guide/scaling-up/sfc.html)
**Read:** 2026-09-17

### Summary

Guide resmi Vue tentang Single-File Components (SFC) — file format `.vue` yang menggabungkan template, logic, dan styling dalam satu file. SFC merupakan defining feature dari Vue dan recommended approach untuk SPA, SSG, dan non-trivial frontend apps.

### Key Takeaways

1. **SFC = `<template>` + `<script>` + `<style>`** — Encapsulasi view, logic, dan styling dalam satu file
2. **Butuh build step** — SFC harus di-compile oleh `@vue/compiler-sfc` ke standard JS
3. **Kelebihan** — Pre-compiled templates, component-scoped CSS, HMR, IDE auto-completion, compile-time optimizations
4. **Separation of concerns ≠ separation of file types** — Colocation components lebih koherent dan maintainable
5. **Alternatif tanpa build** — Bisa pakai `petite-vue` untuk progressive enhancement

### Coverage

| Topik | Coverage |
|-------|----------|
| SFC syntax (`<template>`, `<script>`, `<style>`) | ✅ |
| Why SFC (benefits list) | ✅ |
| How SFC works (compilation pipeline) | ✅ |
| Separation of concerns discussion | ✅ |
| Src imports alternative | ✅ |
| `<script setup>` syntax | ✅ |
