---
title: "Component Basics — Passing Props"
type: source
created: 2026-09-17
updated: 2026-09-17
tags: [vue, vue3, components, props, basics, source]
related:
  - "../concepts/props.md"
  - "../sources/props-vuejs.md"
  - "../learning/askvue-vue-roadmap.md"
---

## Component Basics — Passing Props

**Source:** [vuejs.org/guide/essentials/component-basics#passing-props](https://vuejs.org/guide/essentials/component-basics.html#passing-props)
**Read:** 2026-09-17

### Summary

Bagian dari Component Basics yang membahas cara passing data dari parent ke child component menggunakan props. Juga mencakup custom events (`$emit`), slots, dynamic components, dan in-DOM template caveats.

### Key Takeaways

1. **Props = custom attributes** yang dideclare di child component
2. **`defineProps()`** — Macro untuk declare props di `<script setup>`
3. **`v-bind` untuk dynamic values** — `:title="post.title"` bukan `title="post.title"`
4. **Setiap instance punya state sendiri** — Component yang sama bisa dipakai berulang dengan state berbeda
5. **Custom events** — Child emit event ke parent dengan `$emit`
6. **Slots** — Content distribution menggunakan `<slot>`
7. **Dynamic components** — `<component :is="...">` untuk switch component

### Coverage

| Topik | Coverage |
|-------|----------|
| Passing props (defineProps, v-bind) | ✅ |
| Custom events ($emit, defineEmits) | ✅ |
| Slots | ✅ |
| Dynamic components (`<component :is>`) | ✅ |
| In-DOM template caveats | ✅ |
| Component instance lifecycle | ✅ |
