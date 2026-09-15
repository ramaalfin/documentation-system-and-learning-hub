---
title: "Error Handling di Vue"
type: concept
created: 2026-09-15
updated: 2026-09-15
tags: [vue, vue3, error-handling, warn, debugging]
sources: [../../raw/Vue Error And Warn Handler.md]
related:
  - "../sources/vue-error-and-warn-handler.md"
  - "../concepts/template-directives.md"
  - "../learning/vuejs-fundamentals.md"
---

## Error Handling di Vue

Vue menyediakan beberapa API untuk menangkap dan manage error di berbagai level: global (aplikasi), component, dan async operations.

## 1. Global Error Handler

### app.config.errorHandler

Menangkap semua unhandled errors yang terjadi di dalam component tree:

```js
import { createApp } from 'vue'

const app = createApp(App)

app.config.errorHandler = (err, instance, info) => {
  // err        → Error object yang terjadi
  // instance   → Component Vue tempat error terjadi
  // info       → String berisi execution context

  console.error('Error:', err.message)
  console.error('Component:', instance?.$options?.name)
  console.error('Context:', info)

  // Kirim ke logging service
  logToService(err, info)
}

app.mount('#app')
```

#### Parameter `info`

Parameter `info` adalah string yang memberitahu execution context:

```
info values:
  "render"              → Error saat rendering/template
  "setup function"      → Error di dalam setup()
  "watcher"             → Error di dalam watch/watchEffect
  "mounted hook"        → Error di dalam onMounted
  "vnode hook"          → Error di dalam lifecycle vnode hook
  "directive hook"      → Error di dalam custom directive hook
  "transition hooks"    → Error di dalam transition callbacks
  "async component"     → Error saat load lazy component
```

### app.config.warnHandler

Menangkap semua Vue warnings (hanya di development mode):

```js
app.config.warnHandler = (msg, instance, trace) => {
  // msg    → Warning message dari Vue
  // instance → Component yang menyebabkan warning
  // trace  → Component tree trace (parent → child)

  console.warn('Vue Warning:', msg)
  console.warn('Component trace:', trace)

  // Kirim ke monitoring
  trackWarning(msg, trace)
}
```

#### Contoh Output `trace`

```
"<Root> → <ParentComponent> → <ChildComponent>"
```

Trace ini sangat membantu untuk menemukan component mana yang menyebabkan warning.

## 2. Component-Level Error Handling

### onErrorCaptured

Hook yang dipanggil saat error terjadi di dalam child component tree:

```vue
<script setup>
import { onErrorCaptured, ref } from 'vue'

const error = ref(null)

onErrorCaptured((err, instance, info) => {
  error.value = { message: err.message, info }

  // Return false untuk stop error propagation ke parent
  return false
})
</script>

<template>
  <div v-if="error" class="error-boundary">
    <h2>Something went wrong</h2>
    <p>{{ error.message }}</p>
    <button @click="error = null">Retry</button>
  </div>
  <slot v-else />
</template>
```

#### Error Boundary Pattern

```vue
<!-- ErrorBoundary.vue -->
<script setup>
import { ref, onErrorCaptured } from 'vue'

const error = ref(null)
const reset = () => { error.value = null }

onErrorCaptured((err) => {
  error.value = err
  return false // Stop propagation
})
</script>

<template>
  <div>
    <div v-if="error">
      <slot name="error" :error="error" :reset="reset" />
    </div>
    <slot v-else />
  </div>
</template>
```

```vue
<!-- Penggunaan -->
<ErrorBoundary>
  <template #error="{ error, reset }">
    <div class="error-panel">
      <p>Error: {{ error.message }}</p>
      <button @click="reset">Coba lagi</button>
    </div>
  </template>

  <RiskyComponent />
</ErrorBoundary>
```

## 3. Async Error Handling

### Unhandled Promise Rejections

```js
// ❌ Error di setTimeout BYPASS Vue error handlers
setTimeout(() => {
  someAsyncFunction().catch(err => {
    // Ini TIDAK akan ditangkap oleh app.config.errorHandler
  })
}, 1000)

// ✅ Handle sendiri
async function safeOperation() {
  try {
    await someAsyncFunction()
  } catch (err) {
    // Tangkap sendiri, atau kirim ke errorHandler manual
    app.config.errorHandler(err, null, 'async operation')
  }
}
```

### Global Promise Rejection Handler

```js
// Tangkap unhandled rejections (outside Vue)
window.addEventListener('unhandledrejection', (event) => {
  console.error('Unhandled rejection:', event.reason)
  event.preventDefault() // Prevent console error
})
```

## 4. Production Error Handling

```js
// Error handler yang berbeda untuk production
if (import.meta.env.PROD) {
  app.config.errorHandler = (err, instance, info) => {
    // Production: kirim ke error tracking service
    Sentry.captureException(err, {
      component: instance?.$options?.name,
      context: info
    })
  }
} else {
  app.config.errorHandler = (err, instance, info) => {
    // Development: log detail untuk debugging
    console.group('🔴 Vue Error')
    console.error('Error:', err)
    console.error('Component:', instance?.$options?.name)
    console.error('Info:', info)
    console.error('Stack:', err.stack)
    console.groupEnd()
  }
}
```

## Quick Reference

| API | Level | Menerima | Use Case |
|-----|-------|----------|----------|
| `app.config.errorHandler` | Global | `(err, instance, info)` | Logging, monitoring, Sentry |
| `app.config.warnHandler` | Global | `(msg, instance, trace)` | Dev warnings, debugging |
| `onErrorCaptured` | Component | `(err, instance, info)` | Error boundary, fallback UI |
| `unhandledrejection` | Window | `(event)` | Async errors outside Vue |

## Best Practices

1. **Selalu handle error di production** — Jangan biarkan error crash整个 app tanpa fallback
2. **Gunakan Error Boundary pattern** — Isolate errors ke component tree tertentu
3. **Kirim ke monitoring service** — Sentry, LogRocket, atau custom backend
4. **Tangkap promise rejection manual** — `setTimeout` dan external callbacks bypass Vue handlers
5. **Gunakan warnHandler untuk dev** — Track Vue warnings agar code lebih clean
6. **Return `false` dari onErrorCaptured** — Jika ingin stop error propagation ke parent
