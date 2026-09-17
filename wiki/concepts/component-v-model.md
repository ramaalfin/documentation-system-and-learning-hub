---
title: "Component v-model"
type: concept
created: 2026-09-17
updated: 2026-09-17
tags: [vue, vue3, components, v-model, two-way-binding, modifiers]
sources: [../../raw/Component v-model.md]
related:
  - "../sources/component-v-model.md"
  - "../concepts/props.md"
  - "../concepts/component-events.md"
  - "../learning/vuejs-fundamentals.md"
---

## Component v-model

`v-model` pada komponen memungkinkan **two-way binding** antara parent dan child. Sejak Vue 3.4, gunakan `defineModel()` macro untuk implementasi yang lebih simpel.

## Basic Usage

### Menggunakan `defineModel()` (Vue 3.4+ — Recommended)

```vue
<!-- Child component -->
<script setup>
const model = defineModel()

function update() {
  model.value++
}
</script>

<template>
  <div>Parent bound v-model is: {{ model }}</div>
  <button @click="update">Increment</button>
</template>
```

```vue
<!-- Parent component -->
<template>
  <Child v-model="countModel" />
</template>
```

`defineModel()` mengembalikan **ref** yang:
- `.value` nya disinkronkan dengan value dari parent `v-model`
- Saat dimutasi oleh child, parent bound value juga ikut update

### Wrap Native Input

```vue
<script setup>
const model = defineModel()
</script>

<template>
  <input v-model="model" />
</template>
```

## Under the Hood

`defineModel()` adalah convenience macro. Compiler mengubahnya menjadi:

```
defineModel()
    ↓
modelValue prop + update:modelValue event
```

### Implementasi Manual (Pre 3.4)

```vue
<script setup>
const props = defineProps(['modelValue'])
const emit = defineEmits(['update:modelValue'])
</script>

<template>
  <input
    :value="props.modelValue"
    @input="emit('update:modelValue', $event.target.value)"
  />
</template>
```

### Apa yang Terjadi di Parent

```vue
<!-- Saat parent menulis: -->
<Child v-model="foo" />

<!-- Compiler mengubahnya menjadi: -->
<Child
  :modelValue="foo"
  @update:modelValue="$event => (foo = $event)"
/>
```

## Prop Options

```vue
<script setup>
// Required
const model = defineModel({ required: true })

// Default value
const model = defineModel({ default: 0 })
</script>
```

### ⚠️ Peringatan: Default Value

Jika `defineModel()` punya `default` value dan parent TIDAK mengirim value, bisa terjadi **desync**:

```vue
<!-- Child -->
<script setup>
const model = defineModel({ default: 1 })
</script>

<!-- Parent -->
<script setup>
const myRef = ref() // undefined
</script>

<template>
  <!-- myRef = undefined, tapi model = 1 (desync!) -->
  <Child v-model="myRef" />
</template>
```

## v-model Arguments

`v-model` bisa menerima argument untuk target prop spesifik:

```vue
<!-- Parent -->
<MyComponent v-model:title="bookTitle" />
```

```vue
<!-- Child -->
<script setup>
const title = defineModel('title')
</script>

<template>
  <input type="text" v-model="title" />
</template>
```

### Dengan Prop Options

```js
const title = defineModel('title', { required: true })
```

### Implementasi Manual (Pre 3.4)

```vue
<script setup>
defineProps({ title: { required: true } })
defineEmits(['update:title'])
</script>

<template>
  <input
    type="text"
    :value="title"
    @input="$emit('update:title', $event.target.value)"
  />
</template>
```

## Multiple v-model Bindings

Satu komponen bisa punya beberapa v-model bindings:

```vue
<!-- Parent -->
<UserName
  v-model:first-name="first"
  v-model:last-name="last"
/>
```

```vue
<!-- Child -->
<script setup>
const firstName = defineModel('firstName')
const lastName = defineModel('lastName')
</script>

<template>
  <input type="text" v-model="firstName" />
  <input type="text" v-model="lastName" />
</template>
```

## Custom Modifiers

### Akses Modifiers

```vue
<!-- Parent -->
<MyComponent v-model.capitalize="myText" />
```

```vue
<!-- Child -->
<script setup>
const [model, modifiers] = defineModel()

console.log(modifiers) // { capitalize: true }
</script>

<template>
  <input type="text" v-model="model" />
</template>
```

### Implementasi Modifier dengan `set`

```vue
<script setup>
const [model, modifiers] = defineModel({
  set(value) {
    if (modifiers.capitalize) {
      return value.charAt(0).toUpperCase() + value.slice(1)
    }
    return value
  }
})
</script>

<template>
  <input type="text" v-model="model" />
</template>
```

### Implementasi Manual (Pre 3.4)

```vue
<script setup>
const props = defineProps({
  modelValue: String,
  modelModifiers: { default: () => ({}) }
})
const emit = defineEmits(['update:modelValue'])

function emitValue(e) {
  let value = e.target.value
  if (props.modelModifiers.capitalize) {
    value = value.charAt(0).toUpperCase() + value.slice(1)
  }
  emit('update:modelValue', value)
}
</script>

<template>
  <input type="text" :value="props.modelValue" @input="emitValue" />
</template>
```

## Modifiers dengan Arguments

```vue
<!-- Parent -->
<MyComponent v-model:title.capitalize="myText" />
```

```vue
<!-- Child -->
<script setup>
const [title, titleModifiers] = defineModel('title')

console.log(titleModifiers) // { capitalize: true }
</script>
```

### Multiple Modifiers + Multiple v-model

```vue
<!-- Parent -->
<UserName
  v-model:first-name.capitalize="first"
  v-model:last-name.uppercase="last"
/>
```

```vue
<!-- Child -->
<script setup>
const [firstName, firstNameModifiers] = defineModel('firstName')
const [lastName, lastNameModifiers] = defineModel('lastName')

console.log(firstNameModifiers) // { capitalize: true }
console.log(lastNameModifiers)  // { uppercase: true }
</script>
```

## Perbandingan: defineModel() vs Manual

```
                  defineModel()         Manual (Pre 3.4)
──────────────── ───────────────────── ─────────────────────
Syntax            1 baris               Props + Emits
Modifiers         Destructuring         modelModifiers prop
Type inference    TypeScript support    Manual typing
Verbosity         Simpel                Verbose
Compatibility     Vue 3.4+              Semua versi
```

## Quick Reference

| Aksi | Syntax |
|------|--------|
| Basic v-model | `const model = defineModel()` |
| Named v-model | `const title = defineModel('title')` |
| Required | `defineModel({ required: true })` |
| Default | `defineModel({ default: 0 })` |
| Akses modifiers | `const [model, mods] = defineModel()` |
| Transform value | `defineModel({ set(v) { ... } })` |
| Parent bind | `<Child v-model="val" />` |
| Named bind | `<Child v-model:title="val" />` |
| With modifiers | `<Child v-model.capitalize="val" />` |

## Best Practices

1. **Gunakan `defineModel()`** — Lebih simpel dari manual props + emit
2. **Hindari default value** — Bisa menyebabkan desync antara parent dan child
3. **Gunakan `set` untuk transform** — Daripada mutate langsung
4. **Declare named v-model** — Jika komponen punya multiple inputs
5. **Pahami under the hood** — Berguna saat debugging atau menggunakan pre 3.4
