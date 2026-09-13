---
title: "Vue Template Compilation"
type: concept
created: 2026-09-13
updated: 2026-09-13
tags: [vue, vue3, compiler, optimization, virtual-dom, ast]
sources: [../../raw/Vue Templates.md]
related:
  - "../sources/vue-templates.md"
  - "vue-template-fundamentals.md"
  - "template-directives.md"
---

## Vue Template Compilation

Vue compiler mengubah template HTML menjadi optimized JavaScript render function.

## Compilation Pipeline

```
┌─────────────────┐
│   .vue SFC      │  Source file (Single File Component)
│   Template      │
└────────┬────────┘
         ↓
┌─────────────────┐
│  Template AST   │  Abstract Syntax Tree (parsed HTML)
└────────┬────────┘
         ↓
┌─────────────────┐
│  JavaScript AST │  Transformed to JS structure
└────────┬────────┘
         ↓
┌─────────────────┐
│  Render Function │  Function that returns VNodes
│  (optimized)    │
└────────┬────────┘
         ↓
┌─────────────────┐
│  Virtual DOM    │  Runtime: diff & patch to real DOM
└─────────────────┘
```

## Optimization Passes

### 1. Static Node Hoisting

Node statis diangkat keluar render function, tidak perlu di-create ulang setiap render:

```vue
<!-- Template -->
<template>
  <div>
    <p>Static text</p>
    <p>{{ dynamic }}</p>
    <p>Static text 2</p>
  </div>
</template>

<!-- Render function output (pseudo) -->
function render() {
  return createBlock('div', null, [
    // Static nodes di-hoist → dibuat sekali saja
    _hoisted_1,  // <p>Static text</p>
    // Dynamic node tetap di render function
    createVNode('p', null, toDisplayString(dynamic.value), 1 /* TEXT */),
    _hoisted_2   // <p>Static text 2</p>
  ])
}
```

**Benefit:** Static nodes tidak perlu di-create ulang setiap kali component re-render.

### 2. Patch Flags

Vue 3 menandai setiap dynamic node dengan **patch flags** untuk mempercepat diffing:

```
Patch Flags (bitmask):
  TEXT         = 1      (text content changed)
  CLASS        = 2      (class binding changed)
  STYLE        = 4      (style binding changed)
  PROPS        = 8      (non-class/style props changed)
  FULL_PROPS   = 16     (dynamic key props)
  NEED_HYDRATION = 32   (needs hydration)
  STABLE_FRAGMENT = 64  (stable fragment)
  KEYED_FRAGMENT = 128  (keyed fragment)
  UNKEYED_FRAGMENT = 256
  NEED_PATCH = 512      (non-prop node ref)
  DYNAMIC_SLOTS = 1024  (dynamic slots)
  HOISTED = -1          (static, no patching needed)
  BAIL = -2             (optimized to full diff)
```

**Contoh:**

```vue
<!-- Template -->
<div>
  <p>{{ text }}</p>
  <p :class="className">{{ text }}</p>
</div>

<!-- Render function -->
function render() {
  return createBlock('div', null, [
    createVNode('p', null, text.value, 1 /* TEXT */),
    createVNode('p', { class: className.value }, text.value, 3 /* TEXT | CLASS */)
  ])
}
```

### 3. Tree Flattening

Template di-flatten untuk efficient diffing:

```
Template Tree:
  div
    ├── template (v-if)
    │   └── p
    ├── template (v-for)
    │   ├── div
    │   └── div
    └── p

Flattened Structure:
  div → [p, div, div, p]  (single level)
```

## Runtime vs Build-time Compilation

### Build-time (Recommended)

```vue
<!-- .vue SFC - compiled at build time -->
<script setup>
const message = ref('Hello')
</script>

<template>
  <p>{{ message }}</p>
</template>

<!-- Build tools (Vite, Vue CLI) handle compilation -->
<!-- Output: optimized render function -->
```

### Runtime

```javascript
// Runtime compilation (larger bundle)
import { createApp, h } from 'vue'

const app = createApp({
  template: `<p>{{ message }}</p>`,
  data() {
    return { message: 'Hello' }
  }
})

app.mount('#app')
// Requires full compiler build (~15KB larger)
```

### Comparison

```
Build-time (SFC):
  ✅ Smaller bundle size
  ✅ Better performance
  ✅ Better TypeScript support
  ✅ Template errors caught at build time
  ❌ Requires build step

Runtime:
  ✅ No build step required
  ✅ Dynamic templates
  ❌ Larger bundle (+15KB)
  ❌ Worse performance
  ❌ No type checking
```

## Template Compilation Errors

Vue compiler menangkap error di compile time:

```vue
<!-- ❌ Compile error: invalid expression -->
<p>{{ }}</p>

<!-- ❌ Compile error: unterminated string -->
<p>{{ 'hello }}</p>

<!-- ⚠️ Runtime warning: invalid key -->
<div v-for="item in items" :key="undefined">
```

## v-memo (Vue 3.2+)

Memori sub-tree untuk skip re-rendering:

```vue
<script setup>
import { ref } from 'vue'

const list = ref([...])
const filter = ref('all')

// Only re-render list items when 'list' or 'filter' changes
// NOT when any other data changes
</script>

<template>
  <div v-for="item in list" :key="item.id" v-memo="[item.id === filter]">
    <!-- Only re-render when filter matches this item -->
    <p>{{ item.name }}</p>
    <span>{{ item.status }}</span>
  </div>
</template>
```

## Performance Tips

1. **Static content** → Gunakan `v-once` atau `v-memo`
2. **Large lists** → Virtual scrolling + `v-memo`
3. **Conditional rendering** → `v-show` untuk频繁 toggle
4. **Avoid deep nesting** → Flatten template structure
5. **Use `<template>`** → grouping tanpa extra DOM node

```
Template Size → Compilation Time → Bundle Size
     ↓                ↓                ↓
  Smaller         Faster          Smaller
  = Better        = Better        = Better
```
