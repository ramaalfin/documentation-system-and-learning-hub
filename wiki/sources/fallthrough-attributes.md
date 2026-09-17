---
title: "Fallthrough Attributes"
type: source
created: 2026-09-17
updated: 2026-09-17
tags: [vue, vue3, components, attrs, fallthrough, attribute-inheritance, source]
related:
  - "../concepts/fallthrough-attributes.md"
  - "../concepts/props.md"
  - "../concepts/component-events.md"
  - "../learning/vuejs-fundamentals.md"
---

## Fallthrough Attributes

**Source:** [vuejs.org/guide/components/attrs](https://vuejs.org/guide/components/attrs.html)
**Read:** 2026-09-17

### Summary

Guide tentang attribute inheritance di Vue — bagaimana attributes dan event listeners yang tidak dideclare sebagai props/events otomatis di-apply ke root element. Mencakup class/style merging, v-on listener inheritance, nested component forwarding, disabling inheritance, `$attrs` access, dan multi-root node handling.

### Key Takeaways

1. **Fallthrough attributes** — Attributes tidak dideclare sebagai props otomatis di-apply ke root element
2. **Class & style merging** — Otomatis digabung dengan class/style yang sudah ada di child
3. **Listener inheritance** — `v-on` listeners juga di-apply ke root element
4. **`inheritAttrs: false`** — Disable auto-inheritance, akses manual via `$attrs`
5. **Multi-root node** — Tidak ada auto fallthrough, harus bind `$attrs` secara eksplisit
6. **`useAttrs()`** — Akses fallthrough attributes di `<script setup>`
7. **Nested forwarding** — Attributes di-forward ke child components

### Coverage

| Topik | Coverage |
|-------|----------|
| Attribute inheritance (single root) | ✅ |
| Class & style merging | ✅ |
| v-on listener inheritance | ✅ |
| Nested component forwarding | ✅ |
| Disabling inheritance (inheritAttrs: false) | ✅ |
| $attrs access (template + script) | ✅ |
| Multi-root node handling | ✅ |
| useAttrs() API | ✅ |
| Original casing preservation | ✅ |
