---
title: "Component Registration"
type: source
created: 2026-09-17
updated: 2026-09-17
tags: [vue, vue3, components, registration, source]
related:
  - "../concepts/component-registration.md"
  - "../learning/vuejs-fundamentals.md"
---

## Component Registration

**Source:** [vuejs.org/guide/components/registration](https://vuejs.org/guide/components/registration.html)
**Read:** 2026-09-17

### Summary

Guide resmi Vue tentang cara mendaftarkan komponen agar Vue tahu dimana menemukan implementasinya saat digunakan di template. Ada dua cara: global registration dan local registration, masing-masing dengan kelebihan dan kekurangan.

### Key Takeaways

1. **Global registration** — Gunakan `app.component()` agar komponen bisa dipakai di mana saja, tapi kurang optimal untuk tree-shaking
2. **Local registration** — Lebih efisien dan explicit dependency, tapi harus register per component yang memakai
3. **`<script setup>`** — Import komponen langsung bisa dipakai tanpa registrasi manual
4. **Name casing** — PascalCase direkomendasikan untuk SFC, Vue auto-resolve ke kebab-case juga
5. **D descendant availability** — Komponen yang diregistrasi lokal TIDAK tersedia di child components

### Coverage

| Topik | Coverage |
|-------|----------|
| Global registration (`app.component()`) | ✅ |
| Local registration (`components` option) | ✅ |
| `<script setup>` auto-registration | ✅ |
| Component name casing (PascalCase vs kebab-case) | ✅ |
| Tree-shaking considerations | ✅ |
| In-DOM template caveat | ✅ |
