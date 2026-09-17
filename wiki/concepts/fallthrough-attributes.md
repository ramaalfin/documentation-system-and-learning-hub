---
title: "Fallthrough Attributes (Attribute Inheritance)"
type: concept
created: 2026-09-17
updated: 2026-09-17
tags: [vue, vue3, components, attrs, fallthrough, attribute-inheritance]
sources: [../../raw/Fallthrough Attributes.md]
related:
  - "../sources/fallthrough-attributes.md"
  - "../concepts/props.md"
  - "../concepts/component-events.md"
  - "../concepts/component-registration.md"
  - "../learning/vuejs-fundamentals.md"
---

## Fallthrough Attributes (Attribute Inheritance)

Fallthrough attributes adalah attributes atau `v-on` listeners yang di-pass ke komponen tapi **tidak dideclare** sebagai props atau emits. Vue otomatis meneruskannya ke root element.

## Cara Kerja

```
Parent                          Child
───────────                     ──────────
<Child class="large" />
                    ↓
        class TIDAK dideclare sebagai props
                    ↓
        Otomatis di-apply ke root element
                    ↓
        <button class="large">Click Me</button>
```

## Single Root — Auto Inheritance

```vue
<!-- Parent -->
<template>
  <MyButton class="large" @click="onClick" />
</template>

<!-- Child template -->
<template>
  <button>Click Me</button>
</template>

<!-- Hasil render -->
<button class="large">Click Me</button>
```

## Class & Style Merging

Jika child sudah punya `class` atau `style`, akan **digabung** dengan yang diinherit:

```vue
<!-- Child template -->
<template>
  <button class="btn">Click Me</button>
</template>

<!-- Parent -->
<MyButton class="large" />

<!-- Hasil render -->
<button class="btn large">Click Me</button>
```

## v-on Listener Inheritance

Event listeners juga di-apply ke root element:

```vue
<!-- Parent -->
<MyButton @click="onClick" />

<!-- Jika child punya click listener sendiri, KEDUANYA trigger -->
```

## Nested Component Forwarding

Jika child render komponen lain sebagai root, attributes di-forward:

```vue
<!-- MyButton template -->
<template>
  <BaseButton />
</template>

<!-- Parent -->
<MyButton class="large" />

<!-- Hasil: BaseButton menerima class="large" -->
```

### Catatan Forwarding

1. Attributes yang sudah dideclare sebagai props/events di `MyButton` **TIDAK** di-forward (sudah "consumed")
2. Forwarded attributes bisa diterima sebagai props oleh `BaseButton` jika dideclare

## Disabling Attribute Inheritance

### Menggunakan `defineOptions`

```vue
<script setup>
defineOptions({
  inheritAttrs: false
})
</script>
```

### Akses Manual via `$attrs`

```vue
<script setup>
defineOptions({ inheritAttrs: false })
</script>

<template>
  <div class="btn-wrapper">
    <!-- v-bind="$attrs" bind semua fallthrough attributes -->
    <button class="btn" v-bind="$attrs">Click Me</button>
  </div>
</template>
```

### Contoh: Wrapper Pattern

```vue
<script setup>
defineOptions({ inheritAttrs: false })
</script>

<template>
  <div class="wrapper">
    <button class="btn" v-bind="$attrs">
      <slot />
    </button>
  </div>
</template>
```

```vue
<!-- Parent -->
<Wrapper class="large" @click="handleClick" />
<!-- class & click di-apply ke <button>, bukan <div> -->
```

## Multi-Root Nodes

Komponen dengan **multi-root nodes** TIDAK punya auto fallthrough:

```vue
<!-- ⚠️ Warning! Vue tidak tahu apply ke mana -->
<template>
  <header>...</header>
  <main>...</main>
  <footer>...</footer>
</template>
```

### Solusi: Bind `$attrs` Eksplisit

```vue
<template>
  <header>...</header>
  <main v-bind="$attrs">...</main>
  <footer>...</footer>
</template>
```

## Akses `$attrs`

### Di Template

```vue
<template>
  <span>{{ $attrs }}</span>
</template>
```

### Di `<script setup>` dengan `useAttrs()`

```vue
<script setup>
import { useAttrs } from 'vue'

const attrs = useAttrs()
console.log(attrs.class)
console.log(attrs.onClick) // v-on listeners
</script>
```

### Options API

```js
export default {
  setup(props, ctx) {
    console.log(ctx.attrs)
  },
  created() {
    console.log(this.$attrs)
  }
}
```

## `$attrs` vs Props

```
$attrs                          Props
─────────────────────           ─────────────────────
Tidak dideclare                 Dideclare di komponen
Auto di-apply ke root           Tersedia di script/template
Preserve original casing        Auto camelCase (SFC)
Tidak reactive                  Reactive
Termasuk v-on listeners         Hanya attributes
```

### Naming Convention

```vue
<!-- Parent -->
<Child foo-bar="baz" @click="handler" />
```

```vue
<script setup>
const attrs = useAttrs()

// ⚠️ Preserve original casing!
console.log(attrs['foo-bar']) // "baz"
console.log(attrs.onClick)    // function
</script>
```

## useAttrs() — Catatan Penting

`attrs` object **TIDAK reactive** untuk alasan performance:

```vue
<script setup>
import { useAttrs, onUpdated } from 'vue'

const attrs = useAttrs()

// ❌ Tidak bisa pakai watcher
// watch(attrs, ...)

// ✅ Gunakan onUpdated untuk side effects
onUpdated(() => {
  console.log(attrs.class)
})
</script>
```

Jika butuh reactivity, gunakan **props** sebagai pengganti.

## Quick Reference

| Aksi | Syntax |
|------|--------|
| Disable auto inheritance | `defineOptions({ inheritAttrs: false })` |
| Bind semua attrs | `v-bind="$attrs"` |
| Akses di template | `{{ $attrs }}` |
| Akses di script | `useAttrs()` |
| Akses di options API | `this.$attrs` |
| Event listener di $attrs | `$attrs.onClick` |

## Best Practices

1. **Gunakan `$attrs` untuk wrapper** — Saat butuh apply attrs ke inner element, bukan root
2. **Multi-root bind eksplisit** — Selalu `v-bind="$attrs"` di salah satu root
3. **Hindari reactive $attrs** — Gunakan props jika butuh reactivity
4. **Pahami forwarding** — Nested components forward attrs, kecuali yang sudah dideclare
5. **Perhatikan casing** — `$attrs` preserve original casing (kebalikan dari props)
