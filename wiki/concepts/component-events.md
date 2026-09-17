---
title: "Component Events"
type: concept
created: 2026-09-17
updated: 2026-09-17
tags: [vue, vue3, components, events, emit, validation]
sources:
  - "../../raw/Components Basics.md"
  - "../../raw/Component Events.md"
related:
  - "../sources/component-basics-listening-to-events.md"
  - "../sources/component-events.md"
  - "../concepts/props.md"
  - "../learning/vuejs-fundamentals.md"
---

## Component Events

Custom events adalah mekanisme komunikasi **child-to-parent** di Vue. Child component emit event, parent component listen dan merespons.

## Emitting Events

### Di Template

```vue
<!-- Child component -->
<template>
  <button @click="$emit('someEvent')">Click Me</button>
</template>
```

### Di Script (`<script setup>`)

```vue
<script setup>
const emit = defineEmits(['submit'])

function handleClick() {
  emit('submit')
}
</script>
```

### Options API

```js
export default {
  methods: {
    submit() {
      this.$emit('someEvent')
    }
  }
}
```

## Listening to Events

### Parent Listen

```vue
<template>
  <ChildComponent @some-event="handleEvent" />
</template>
```

### Event Arguments

```vue
<!-- Child emit dengan argument -->
<template>
  <button @click="$emit('increaseBy', 1)">
    Increase by 1
  </button>
</template>

<!-- Parent listen dengan arrow function -->
<template>
  <MyButton @increase-by="(n) => count += n" />
</template>

<!-- Parent listen dengan method -->
<template>
  <MyButton @increase-by="increaseCount" />
</template>
```

```js
// Method
function increaseCount(n) {
  count.value += n
}
```

> Semua extra arguments setelah event name akan di-forward ke listener.
> `$emit('foo', 1, 2, 3)` → listener menerima 3 arguments.

## Declaring Events

### `defineEmits()` (Recommended untuk `<script setup>`)

```vue
<script setup>
// Array syntax
defineEmits(['inFocus', 'submit'])

// Ambil emit function untuk dipakai di script
const emit = defineEmits(['inFocus', 'submit'])

function buttonClick() {
  emit('submit')
}
</script>
```

> `defineEmits()` **TIDAK** bisa dipakai di dalam function.
> Harus langsung di `<script setup>`.

### Options API

```js
export default {
  emits: ['inFocus', 'submit'],
  setup(props, { emit }) {
    emit('submit')
  }
}
```

### Object Syntax (Dengan Validation)

```vue
<script setup lang="ts">
const emit = defineEmits({
  submit(payload: { email: string, password: string }) {
    // return true/false untuk validasi
    return true
  }
})
</script>
```

### TypeScript Type Annotations

```vue
<script setup lang="ts">
const emit = defineEmits<{
  (e: 'change', id: number): void
  (e: 'update', value: string): void
}>()

// Usage
emit('change', 123)
emit('update', 'hello')
</script>
```

## Events Validation

```vue
<script setup>
const emit = defineEmits({
  // Tanpa validation
  click: null,

  // Dengan validation
  submit: ({ email, password }) => {
    if (email && password) {
      return true
    } else {
      console.warn('Invalid submit event payload!')
      return false
    }
  }
})

function submitForm(email, password) {
  emit('submit', { email, password })
}
</script>
```

## Event Modifiers

```vue
<!-- .once — listener hanya sekali -->
<ChildComponent @some-event.once="callback" />
```

## Penting: Events Tidak Bubble

Berbeda dengan native DOM events, component events **TIDAK bubble**.

```
❌ TIDAK bisa:
<Parent>
  <ChildComponent @event="handler" />  ← Hanya direct child
</Parent>

Jika perlu komunikasi antar sibling atau deeply nested:
- Gunakan event bus (tidak recommended)
- Gunakan global state management (Pinia)
- Emit ke parent, lalu parent pass ke sibling lain (prop drilling)
```

## Native Event Handling

Jika event name ada di `emits` option, listener hanya mendengar **component-emitted events**, bukan native DOM events:

```vue
<script setup>
defineEmits(['click'])
</script>

<template>
  <!-- Hanya mendengar component click, bukan native click -->
  <button @click="handleClick">Click</button>
</template>
```

Jika TIDAK dideclare di `emits`, click akan menangkap **both** native dan component events.

## Perbandingan: Props vs Events

```
Props                    Events
─────────────────────    ─────────────────────
Parent → Child           Child → Parent
Data downward            Data upward
Deklarasi: defineProps   Deklarasi: defineEmits
Readonly di child        Emit dari child
```

## Quick Reference

| Aksi | Syntax |
|------|--------|
| Emit event | `$emit('eventName')` |
| Emit dengan payload | `$emit('eventName', value)` |
| Listen event | `@event-name="handler"` |
| Listen sekali | `@event-name.once="handler"` |
| Declare events | `defineEmits(['event1', 'event2'])` |
| Declare + validate | `defineEmits({ submit: validator })` |
| TypeScript | `defineEmits<{ (e: 'change', id: number): void }>()` |

## Best Practices

1. **Declare semua events** — Pakai `defineEmits()` atau `emits` option agar code lebih dokumentatif
2. **Gunakan kebab-case untuk listener** — `@my-event` bukan `@myEvent`
3. **Validate event payload** — Gunakan object syntax untuk memastikan data yang dikirim benar
4. **Hindari event bus** — Gunakan props + events untuk parent-child, atau Pinia untuk global state
5. **Emit data, bukan DOM event** — Kirim data yang dibutuhkan parent, bukan raw DOM event
