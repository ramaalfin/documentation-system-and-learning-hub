---
title: "Props (Vue.js Guide)"
type: source
created: 2026-09-17
updated: 2026-09-17
tags: [vue, vue3, props, validation, one-way-data-flow, source]
related:
  - "../concepts/props.md"
  - "../sources/component-basics-passing-props.md"
  - "../learning/vuejs-fundamentals.md"
---

## Props (Vue.js Guide)

**Source:** [vuejs.org/guide/components/props](https://vuejs.org/guide/components/props.html)
**Read:** 2026-09-17

### Summary

Guide lengkap tentang props di Vue: deklarasi (string, object, TypeScript), reactive props destructure, prop passing details (naming, static vs dynamic, tipe data), one-way data flow, prop validation, dan boolean casting rules.

### Key Takeaways

1. **Props declaration** — Array syntax, object syntax, atau TypeScript type annotations
2. **Reactive props destructure** — Vue 3.5+ auto-track destructured props
3. **One-way data flow** — Props readonly, jangan mutate langsung di child
4. **Prop validation** — Type checking, required, default value, custom validator
5. **Boolean casting** — Special rules untuk Boolean type props
6. **Object spread** — `v-bind="obj"` untuk pass semua properties sebagai props
7. **Merge behavior** — `mergeProps()` saat combining explicit + v-bind bindings

### Coverage

| Topik | Coverage |
|-------|----------|
| Props declaration (array, object, TS) | ✅ |
| Reactive props destructure | ✅ |
| Prop name casing (camelCase vs kebab-case) | ✅ |
| Static vs dynamic props | ✅ |
| Passing different value types | ✅ |
| Object spread binding | ✅ |
| One-way data flow | ✅ |
| Prop validation & runtime checks | ✅ |
| Boolean casting rules | ✅ |
| Nullable types | ✅ |
