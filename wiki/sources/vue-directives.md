---
title: "Vue Directives"
type: source
created: 2026-09-15
updated: 2026-09-15
tags: [vue, vue3, directives, source]
related:
  - "../concepts/template-directives.md"
  - "../concepts/custom-directives.md"
  - "../learning/vuejs-fundamentals.md"
---

## Vue Directives

**Source:** [roadmap.sh/ai/guide/vue-directives](https://roadmap.sh/ai/guide/vue-directives-1789458427267)
**Read:** 2026-09-15

### Summary

Guide tentang special attributes dengan `v-` prefix yang digunakan untuk apply reactive behavior ke DOM elements. Cover built-in directives (v-if, v-for, v-on, v-model, v-show) dan custom directives dengan lifecycle hooks-nya.

### Key Takeaways

1. **Syntax:** Semua directives mengikuti pola `v-directive:argument.modifier="expression"`
2. **Built-in directives:** v-if (conditional rendering), v-for (list rendering), v-on (event handling), v-model (two-way binding), v-show (CSS toggle)
3. **Custom directives:** Bisa dibuat untuk reusable DOM behaviors, dengan lifecycle hooks: `created`, `beforeMount`, `mounted`, `beforeUpdate`, `updated`, `beforeUnmount`, `unmounted`
4. **v-html security:** Rendering raw HTML bisa menyebabkan XSS attacks — hindari user-generated content
5. **Memory cleanup:** Gunakan hook `unmounted` untuk remove global event listeners dan prevent memory leaks

### Coverage

| Topic | Coverage |
|-------|----------|
| Built-in directives | ✅ (covered in template-directives.md) |
| Custom directives | ✅ New — see custom-directives.md |
| v-html security | ✅ New — see custom-directives.md |
| Directive modifiers | ✅ (covered in template-directives.md) |
