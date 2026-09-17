---
title: "Component Basics — Listening to Events"
type: source
created: 2026-09-17
updated: 2026-09-17
tags: [vue, vue3, components, events, emit, source]
related:
  - "../concepts/component-events.md"
  - "../sources/component-events.md"
  - "../learning/vuejs-fundamentals.md"
---

## Component Basics — Listening to Events

**Source:** [vuejs.org/guide/essentials/component-basics#listening-to-events](https://vuejs.org/guide/essentials/component-basics.html#listening-to-events)
**Read:** 2026-09-17

### Summary

Bagian dari Component Basics yang membahas komunikasi child-to-parent menggunakan custom events. Child component emit event, parent listen dengan `v-on` / `@`. Juga mencakup `defineEmits` dan event arguments.

### Key Takeaways

1. **`$emit` method** — Built-in method untuk emit custom events dari child
2. **Parent listen dengan `@`** — `@enlarge-text="handler"` untuk listen event
3. **Event arguments** — `$emit('event', value)` untuk pass data ke parent
4. **`defineEmits()`** — Declare events yang akan di-emit (recommended)
5. **Event tidak bubble** — Berbeda dengan native DOM events, component events tidak bubble
6. **Case transformation** — Emit camelCase, listen kebab-case

### Coverage

| Topik | Coverage |
|-------|----------|
| Emitting events ($emit) | ✅ |
| Listening to events (@v-on) | ✅ |
| Event arguments | ✅ |
| defineEmits declaration | ✅ |
| Event modifiers (.once) | ✅ |
| Non-bubbling behavior | ✅ |
