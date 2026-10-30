---
title: Component Events
type: source
created: 2026-09-17
updated: 2026-09-17
tags:
  - vue
  - vue3
  - components
  - events
  - emit
  - validation
  - source
related:
  - ../concepts/component-events.md
  - ../sources/component-basics-listening-to-events.md
  - ../learning/askvue-vue-roadmap.md
---

## Component Events

**Source:** [vuejs.org/guide/components/events](https://vuejs.org/guide/components/events.html)
**Read:** 2026-09-17

### Summary

Guide lengkap tentang custom events di Vue: emit & listen, event arguments, deklarasi events (defineEmits, emits option), event validation dengan object syntax, dan TypeScript typing.

### Key Takeaways

1. **Emit di template atau script** — `$emit()` di template, `emit()` dari `defineEmits()`
2. **Event arguments** — Pass payload data ke listener
3. **`defineEmits()` macro** — Declare events di `<script setup>`
4. **Object syntax validation** — Validate event payload seperti props validation
5. **TypeScript typing** — Type annotations untuk event arguments
6. **Native event exclusion** — Jika event ada di `emits`, hanya component events yang didengar
7. **Fallthrough attributes** — Declared events exclude dari fallthrough attrs

### Coverage

| Topik | Coverage |
|-------|----------|
| Emitting events (template + script) | ✅ |
| Event arguments & payload | ✅ |
| defineEmits / emits option | ✅ |
| Object syntax (validation) | ✅ |
| TypeScript event typing | ✅ |
| Native event handling | ✅ |
| Fallthrough attributes | ✅ |
