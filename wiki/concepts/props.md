---
title: "Props"
type: concept
created: 2026-09-17
updated: 2026-09-17
tags: [vue, vue3, props, components, validation, data-flow]
sources:
  - "../../raw/Components Basics.md"
  - "../../raw/Props  Vue.js.md"
related:
  - "../sources/component-basics-passing-props.md"
  - "../sources/props-vuejs.md"
  - "../concepts/component-registration.md"
  - "../learning/vuejs-fundamentals.md"
---

## Props

Props adalah custom attributes yang dideclare pada komponen untuk menerima data dari parent. Ini adalah cara utama untuk membuat komponen menjadi reusable dan dinamis.

## Deklarasi Props

### `<script setup>` — `defineProps()` (Recommended)

```vue
<script setup>
const props = defineProps(['title', 'likes'])
console.log(props.title)
</script>
```

### Object Syntax (Type Checking)

```vue
<script setup>
defineProps({
  title: String,
  likes: Number,
  isPublished: Boolean,
  tags: Array,
  author: Object
})
</script>
```

### Options API

```js
export default {
  props: ['title', 'likes'],
  setup(props) {
    console.log(props.title)
  }
}
```

### TypeScript Type Annotations

```vue
<script setup lang="ts">
defineProps<{
  title?: string
  likes?: number
}>()
</script>
```

## Passing Props

### Static Props

```vue
<BlogPost title="My journey with Vue" />
```

### Dynamic Props dengan `v-bind`

```vue
<!-- Dynamic value dari variable -->
<BlogPost :title="post.title" />

<!-- Complex expression -->
<BlogPost :title="post.title + ' by ' + post.author.name" />
```

### Passing Berbagai Tipe Data

```vue
<!-- Number (butuh v-bind agar bukan string) -->
<BlogPost :likes="42" />

<!-- Boolean -->
<BlogPost is-published />          <!-- true -->
<BlogPost :is-published="false" /> <!-- false -->

<!-- Array -->
<BlogPost :comment-ids="[234, 266, 273]" />

<!-- Object -->
<BlogPost :author="{ name: 'Veronica', company: 'Veridian' }" />
```

### Object Spread — Pass Semua Properties

```vue
<script setup>
const post = {
  id: 1,
  title: 'My Journey with Vue'
}
</script>

<template>
  <!-- Sama dengan :id="post.id" :title="post.title" -->
  <BlogPost v-bind="post" />
</template>
```

## Reactive Props Destructure

```vue
<script setup>
const { foo = 'hello' } = defineProps<{ foo?: string }>()

// Vue 3.5+ otomatis track sebagai reactive dependency
watchEffect(() => {
  console.log(foo) // re-run saat foo berubah
})
</script>
```

### Passing ke Function — Bungkus dengan Getter

```vue
<script setup>
const { foo } = defineProps(['foo'])

// ❌ Salah — pass value, bukan reactive source
watch(foo, () => {})

// ✅ Benar — bungkus dengan getter
watch(() => foo, () => {})

// ✅ Untuk composable
useComposable(() => foo)
</script>
```

## One-Way Data Flow

Props membentuk **one-way-down binding**: data mengalir dari parent ke child, TIDAK sebaliknya.

```
Parent ──props──→ Child
                   ↓
              ❌ TIDAK BOLEH mutate props langsung
```

### Jangan Mutate Props Langsung

```vue
<script setup>
const props = defineProps(['foo'])

// ❌ WARNING! Props readonly!
props.foo = 'bar'
</script>
```

### Solusi: Gunakan Local State atau Computed

```vue
<script setup>
const props = defineProps(['initialCounter', 'size'])

// Solusi 1: Local state (untuk initial value)
const counter = ref(props.initialCounter)

// Solusi 2: Computed (untuk transform value)
const normalizedSize = computed(() => props.size.trim().toLowerCase())
</script>
```

### Object/Array Props — Bisa Mutate Nested Properties

```vue
<script setup>
const props = defineProps(['user'])

// ⚠️ Bisa, tapi tidak recommended
props.user.name = 'New Name'

// ✅ Recommended: emit event ke parent
const emit = defineEmits(['update-user'])
emit('update-user', { ...props.user, name: 'New Name' })
</script>
```

## Prop Validation

```vue
<script setup>
defineProps({
  // Basic type check
  propA: Number,

  // Multiple types
  propB: [String, Number],

  // Required string
  propC: {
    type: String,
    required: true
  },

  // Required nullable
  propD: {
    type: [String, null],
    required: true
  },

  // Number with default
  propE: {
    type: Number,
    default: 100
  },

  // Object with factory function default
  propF: {
    type: Object,
    default(rawProps) {
      return { message: 'hello' }
    }
  },

  // Custom validator
  propG: {
    validator(value, props) {
      return ['success', 'warning', 'danger'].includes(value)
    }
  },

  // Function with default
  propH: {
    type: Function,
    default() {
      return 'Default function'
    }
  }
})
</script>
```

### Runtime Type Checks

```
Type          Deskripsi
───────────── ─────────────────────────────
String        Teks
Number        Angka
Boolean       Boolean (special casting)
Array         Array
Object        Object
Date          Date object
Function      Function
Symbol        Symbol
Error         Error object
Custom Class  instanceof check
```

### Catatan Penting

- Semua props **optional** by default kecuali `required: true`
- Props yang absent (kecuali Boolean) bernilai `undefined`
- **Boolean** yang absent otomatis jadi `false`
- Validation dilakukan **sebelum** instance dibuat

## Boolean Casting Rules

Props dengan type `Boolean` punya special casting:

```vue
<!-- Tanpa value = true -->
<MyComponent disabled />

<!-- Tidak ada = false -->
<MyComponent />

<!-- Explicit false -->
<MyComponent :disabled="false" />
```

### Edge Case: Multiple Types

```js
// Boolean duluan → casting rules berlaku
disabled: [Boolean, Number]   // absent → true
disabled: [Boolean, String]   // absent → true

// String duluan → tidak casting
disabled: [String, Boolean]   // absent → ""
```

## Prop Name Casing

```js
// Declare pakai camelCase
defineProps({
  greetingMessage: String
})
```

```vue
<!-- Pass pakai kebab-case (recommended) -->
<MyComponent greeting-message="hello" />

<!-- Atau camelCase (juga bisa) -->
<MyComponent :greetingMessage="msg" />
```

## Quick Reference

| Konsep | Syntax |
|--------|--------|
| Declare props | `defineProps(['foo'])` |
| Type checking | `defineProps({ foo: String })` |
| TypeScript | `defineProps<{ foo: string }>()` |
| Pass static | `<Comp foo="bar" />` |
| Pass dynamic | `<Comp :foo="var" />` |
| Pass object spread | `<Comp v-bind="obj" />` |
| Default value | `{ type: String, default: 'hi' }` |
| Required | `{ type: String, required: true }` |
| Custom validator | `{ validator(v) { ... } }` |

## Best Practices

1. **Gunakan `defineProps()` di `<script setup>`** — Paling simpel dan recommended
2. **Jangan mutate props langsung** — Pakai local state atau computed
3. **Declare prop validation** — Untuk documentasi dan runtime warnings
4. **Pakai kebab-case saat passing** — Konsisten dengan HTML attributes
5. **Object/Array default harus factory function** — `default() { return {} }`
6. **Emit event untuk update parent** — Daripada mutate nested object props
