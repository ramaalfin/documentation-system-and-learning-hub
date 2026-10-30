---
title: "Component v-model"
type: source
created: 2026-09-17
updated: 2026-09-17
tags: [vue, vue3, components, v-model, two-way-binding, source]
related:
  - "../concepts/component-v-model.md"
  - "../concepts/props.md"
  - "../concepts/component-events.md"
  - "../learning/askvue-vue-roadmap.md"
---

## Component v-model

**Source:** [vuejs.org/guide/components/v-model](https://vuejs.org/guide/components/v-model.html#component-v-model)
**Read:** 2026-09-17

### Summary

Guide lengkap tentang `v-model` di komponen Vue: basic usage dengan `defineModel()`, under the hood (modelValue prop + update:modelValue event), v-model arguments, multiple v-model bindings, dan custom modifiers.

### Key Takeaways

1. **`defineModel()` macro** — Recommended approach sejak Vue 3.4 untuk two-way binding
2. **Under the hood** — `modelValue` prop + `update:modelValue` event
3. **v-model arguments** — `v-model:title` untuk target prop spesifik
4. **Multiple v-model** — Bisa bind beberapa v-model ke satu komponen
5. **Custom modifiers** — Akses via destructuring `defineModel()` return value
6. **Prop options** — `defineModel({ required: true })` atau `defineModel('title', { required: true })`

### Coverage

| Topik | Coverage |
|-------|----------|
| Basic usage (defineModel) | ✅ |
| Under the hood (modelValue + update) | ✅ |
| v-model arguments | ✅ |
| Multiple v-model bindings | ✅ |
| Custom modifiers | ✅ |
| Modifiers with arguments | ✅ |
| Pre 3.4 usage (manual props + emit) | ✅ |
