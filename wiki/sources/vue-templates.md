---
title: "Vue Templates"
type: source
created: 2026-09-13
updated: 2026-09-13
tags: [vue, vue3, templates, frontend, html, directive]
sources: [../../raw/Vue Templates.md]
related:
  - "../concepts/vue-template-fundamentals.md"
  - "../concepts/template-directives.md"
  - "../concepts/template-compilation.md"
  - "../learning/askvue-vue-roadmap.md"
  - "../projects/vue-portfolio.md"
  - "../journal/2026-09-13.md"
---

## Vue Templates

> The HTML-based syntax used to declaratively bind rendered DOM to component data.

**Source:** [roadmap.sh/ai/guide/vue-templates](https://roadmap.sh/ai/guide/vue-templates)

## Key Takeaways

### 1. Text Interpolation
Vue menggunakan `{{ }}` (mustache syntax) untuk menampilkan data dari component context. Expression di dalam interpolation haruslah **expression**, bukan **statement**.

### 2. Attribute Binding
`v-bind:` atau shorthand `:` menghubungkan attribute DOM ke reactive data. Boolean attributes di-handle otomatis — `false`/`null` menghapus attribute dari DOM.

### 3. Conditional Rendering
Tiga directive utama: `v-if` (destroy/create DOM), `v-else-if`, `v-else`. `v-show` hanya toggle CSS display. Di Vue 3, `v-if` memiliki prioritas lebih tinggi dari `v-for`.

### 4. List Rendering
`v-for` mendukung iterate array, object, dan range. Selalu gunakan `:key` dengan unique identifier, bukan index.

### 5. Event Handling
`v-on:` atau shorthand `@` untuk event listeners. Mendukung modifiers seperti `.prevent`, `.stop`, `.once`, `.self`, dan key modifiers.

### 6. Two-Way Binding
`v-model` adalah syntactic sugar untuk `:value` + `@input`. Mendukung modifiers `.trim`, `.number`, `.lazy`.

### 7. Template Compilation
Vue compiler melakukan **static node hoisting**, **patch flagging**, dan **tree flattening** untuk optimasi render performance.

## Common Pitfalls

1. **v-if + v-for on same element** — Di Vue 3, `v-if` dievaluasi duluan, sehingga variable `v-for` belum tersedia. Gunakan `<template>` untuk wrapping.
2. **Missing `:key`** — Menyebabkan Vue tidak bisa efficiently track nodes, mengakibatkan unnecessary re-renders.
3. **Mutating props** — Props readonly di Vue 3. Gunakan computed atau emit event.
4. **Side effects in template** — Template expressions hanya boleh pure expression, tidak boleh mengakibatkan side effects.

## Related Topics

- [Vue Template Fundamentals](../concepts/vue-template-fundamentals.md)
- [Template Directives](../concepts/template-directives.md)
- [Template Compilation](../concepts/template-compilation.md)
