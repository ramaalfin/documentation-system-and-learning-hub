---
title: "Vue Error And Warn Handler"
type: source
created: 2026-09-15
updated: 2026-09-15
tags: [vue, vue3, error-handling, warn, source]
related:
  - "../concepts/error-handling.md"
  - "../learning/askvue-vue-roadmap.md"
---

## Vue Error And Warn Handler

**Source:** [roadmap.sh/ai/guide/vue-error-and-warn-handler](https://roadmap.sh/ai/guide/vue-error-and-warn-handler)
**Read:** 2026-09-15

### Summary

Guide tentang cara capture dan manage application errors serta warnings menggunakan custom global handlers. Vue menyediakan beberapa API untuk menangkap error di level aplikasi, component, dan runtime.

### Key Takeaways

1. **app.config.errorHandler** — Global error handler, menerima 3 argument: `(err, instance, info)`
2. **app.config.warnHandler** — Global warning handler, menerima 2 argument: `(msg, instance, trace)`
3. **onErrorCaptured** — Component-level error hook, bisa return `false` untuk stop error propagation
4. **Unhandled promise rejections** — Error di dalam `setTimeout` atau async callback bypass Vue error handlers
5. **info parameter** — Berisi execution context: component name, lifecycle hook, atau directive name

### Coverage

| Topik | Coverage |
|-------|----------|
| Global error handler (app.config.errorHandler) | ✅ |
| Global warn handler (app.config.warnHandler) | ✅ |
| Component-level (onErrorCaptured) | ✅ |
| Promise rejection handling | ✅ |
| Production error handling | ✅ |
