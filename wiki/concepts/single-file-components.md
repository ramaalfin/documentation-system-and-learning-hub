---
title: "Single-File Components (SFC)"
type: concept
created: 2026-09-17
updated: 2026-09-17
tags: [vue, vue3, sfc, single-file-components, build, tooling]
sources: [../../raw/Single-File Components.md]
related:
  - "../sources/single-file-components.md"
  - "../concepts/component-registration.md"
  - "../concepts/template-compilation.md"
  - "../learning/vuejs-fundamentals.md"
---

## Single-File Components (SFC)

Single-File Components (SFC) adalah file format `.vue` yang memungkinkan kamu menggabungkan **template**, **logic**, dan **styling** dalam satu file. Ini adalah defining feature dari Vue.

## Struktur SFC

```vue
<script setup>
import { ref } from 'vue'

const greeting = ref('Hello World!')
</script>

<template>
  <p class="greeting">{{ greeting }}</p>
</template>

<style>
.greeting {
  color: red;
  font-weight: bold;
}
</style>
```

Tiga blok utama:
- **`<template>`** — Markup HTML untuk view
- **`<script>`** atau **`<script setup>`** — Logic dan state
- **`<style>`** — CSS styling

## Mengapa SFC?

### Kelebihan

1. **Modular components** — Menggunakan syntax HTML, CSS, JavaScript yang sudah dikenal
2. **Colocation** — Hal yang saling terkait ditempatkan berdekatan
3. **Pre-compiled templates** — Tidak ada runtime compilation cost
4. **Component-scoped CSS** — Style hanya berlaku untuk komponen tersebut
5. **Composition API ergonomics** — `<script setup>` lebih praktis
6. **Compile-time optimizations** — Cross-analyzing template dan script
7. **IDE support** — Auto-completion dan type-checking untuk template expressions
8. **Hot-Module Replacement (HMR)** — Update instant saat development

### Kapan Menggunakan SFC

```
✅ Recommended:
   - Single-Page Applications (SPA)
   - Static Site Generation (SSG)
   - Non-trivial frontend apps

⚠️ Overkill untuk:
   - Enhancing static HTML dengan light interactions
   - → Pakai petite-vue (6kB subset)
```

## Cara Kerja SFC

SFC harus di-compile oleh `@vue/compiler-sfc` ke standard JavaScript:

```
*.vue file
    ↓
@vue/compiler-sfc
    ↓
Standard JavaScript + CSS
```

### Compilation Pipeline

```
1. Parse    → Extract <template>, <script>, <style> blocks
2. Compile  → Template → render function
              Script → standard JS
              Style → scoped CSS (opsional)
3. Bundle   → gabungkan ke standard JS module
```

### Import SFC seperti Module

```js
import MyComponent from './MyComponent.vue'

export default {
  components: {
    MyComponent
  }
}
```

### Build Tools

SFC membutuhkan build tools seperti:
- **Vite** — Recommended, fast development server
- **Vue CLI** — Based on webpack

## `<script setup>` vs Options API

```vue
<!-- <script setup> (Recommended) -->
<script setup>
import { ref } from 'vue'

const count = ref(0)
const increment = () => count.value++

// Semua yang dideclare di sini otomatis exposed ke template
</script>

<template>
  <button @click="increment">{{ count }}</button>
</template>
```

```vue
<!-- Options API -->
<script>
export default {
  data() {
    return {
      count: 0
    }
  },
  methods: {
    increment() {
      this.count++
    }
  }
}
</script>

<template>
  <button @click="increment">{{ count }}</button>
</template>
```

## Separation of Concerns

> **Separation of concerns TIDAK sama dengan separation of file types**

### Mengapa Colocation Lebih Baik?

```
❌ Pendekatan tradisional (3 file terpisah):
   index.html    → Template
   index.js      → Logic
   index.css     → Style
   
   Masalah: Ketiga file saling tergantung tapi terpisah,
            sulit maintain di complex apps

✅ Pendekatan SFC (1 file):
   Component.vue  → Template + Logic + Style
   
   Keuntungan: Component yang koherent,
               mudah dipahami dan di-maintain
```

Dalam modern UI development:
- Lebih baik membagi ke **loosely-coupled components** daripada 3 file layers
- Template, logic, dan styles dalam component **inherently coupled**
- Colocation membuat component **lebih koherent dan maintainable**

## Src Imports (Alternatif)

Jika tidak suka SFC, tetap bisa memanfaatkan hot-reloading dan pre-compilation:

```vue
<script src="./component.js"></script>
<template src="./component.html"></template>
<style src="./component.css"></style>
```

## Quick Reference

| Fitur | Deskripsi |
|-------|-----------|
| `<template>` | View markup |
| `<script setup>` | Composition API (recommended) |
| `<script>` | Options API |
| `<style>` | Scoped CSS |
| `<style scoped>` | CSS hanya untuk component ini |
| `<style module>` | CSS modules |
| `<script lang="ts">` | TypeScript support |
| `<style lang="scss">` | Preprocessor support |

## Best Practices

1. **Gunakan `<script setup>`** — Lebih simpel dan ergonomic
2. **Pakai `<style scoped>`** — Agar style tidak bocor ke komponen lain
3. **Gunakan Vite** — Development server yang cepat dengan HMR
4. **Colocation** — Letakkan component di dekat yang menggunakannya
5. **Naming** — Ikuti component registration naming convention (PascalCase)
