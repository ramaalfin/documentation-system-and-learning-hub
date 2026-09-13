---
title: "Template Directives"
type: concept
created: 2026-09-13
updated: 2026-09-13
tags: [vue, vue3, directives, v-if, v-for, v-on, v-model, v-show]
sources: [../../raw/Vue Templates.md]
related:
  - "../sources/vue-templates.md"
  - "vue-template-fundamentals.md"
  - "template-compilation.md"
---

## Template Directives

Directives adalah special attributes yang diawali dengan `v-` untuk menghubungkan DOM behavior ke reactive data.

## Directives Reference

### Conditional Rendering

```vue
<script setup>
import { ref } from 'vue'

const score = ref(85)
const isLoggedIn = ref(true)
const showAdmin = ref(false)
</script>

<template>
  <!-- v-if / v-else-if / v-else -->
  <div v-if="score >= 90">Grade: A</div>
  <div v-else-if="score >= 80">Grade: B</div>
  <div v-else-if="score >= 70">Grade: C</div>
  <div v-else>Grade: F</div>

  <!-- v-if di <template> - grouping tanpa extra DOM -->
  <template v-if="isLoggedIn">
    <h2>Welcome!</h2>
    <p>Dashboard</p>
  </template>
  <template v-else>
    <h2>Please login</h2>
  </template>

  <!-- v-show - toggle CSS display -->
  <div v-show="showAdmin">Admin panel</div>
</template>
```

#### v-if vs v-show

```
v-if:
  - Lazy render (tidak render sampai true)
  - Destroy & recreate DOM saat toggle
  - Biaya tinggi untuk频繁 toggle
  - Cocok untuk kondisi jarang berubah

v-show:
  - Selalu di-render
  - Toggle display: CSS property
  - Biaya rendah untuk频繁 toggle
  - Cocok untuk sering on/off
```

### List Rendering

```vue
<script setup>
import { ref, computed } from 'vue'

const numbers = ref([1, 2, 3])
const users = ref([
  { id: 1, name: 'Alice', role: 'admin' },
  { id: 2, name: 'Bob', role: 'user' }
])

const activeUsers = computed(() => users.value.filter(u => u.role !== 'user'))
</script>

<template>
  <!-- Array of primitives -->
  <ul>
    <li v-for="(num, index) in numbers" :key="index">
      {{ index }}: {{ num }}
    </li>
  </ul>

  <!-- Array of objects - use unique key! -->
  <div v-for="user in users" :key="user.id" class="user-card">
    <h3>{{ user.name }}</h3>
  </div>

  <!-- Object iteration -->
  <div v-for="(value, key, index) in myObject" :key="key">
    {{ index }}. {{ key }}: {{ value }}
  </div>

  <!-- Range -->
  <span v-for="n in 10" :key="n">{{ n }} </span>

  <!-- Computed + v-for -->
  <div v-for="user in activeUsers" :key="user.id">
    {{ user.name }}
  </div>
</template>
```

#### Key Best Practice

```
✅ Gunakan unique ID sebagai key
   :key="user.id"

❌ Jangan gunakan index sebagai key
   :key="index"
   (menyebabkan unnecessary re-renders saat array berubah)
```

### ⚠️ v-if + v-for Pitfall (Vue 3)

```vue
<!-- ❌ ERROR di Vue 3 -->
<!-- v-if dievaluasi DULU, variable v-for belum ada -->
<div v-for="item in items" v-if="item.active">
  {{ item.name }}
</div>

<!-- ✅ SOLUSI 1: <template> wrapper -->
<template v-for="item in items" :key="item.id">
  <div v-if="item.active">{{ item.name }}</div>
</template>

<!-- ✅ SOLUSI 2: computed property -->
const activeItems = computed(() => items.value.filter(i => i.active))
// lalu v-for="item in activeItems"
```

### Event Handling

```vue
<script setup>
import { ref } from 'vue'

const count = ref(0)

function increment() { count.value++ }
function greet(name) { alert(`Hello ${name}!`) }
function handleEvent(event) { console.log(event.target) }
</script>

<template>
  <!-- Inline -->
  <button @click="count++">Inline: {{ count }}</button>

  <!-- Method -->
  <button @click="increment">Method: {{ count }}</button>

  <!-- With arguments -->
  <button @click="greet('Alice')">Greet</button>

  <!-- Multiple handlers -->
  <button @click="handlerA; handlerB">Multi</button>

  <!-- Event modifiers -->
  <form @submit.prevent="onSubmit">
    <input @keyup.enter="onEnter" />
    <input @keyup.esc="onEscape" />
    <div @click.self="onSelfClick">Self only</div>
  </form>
</template>
```

#### Event Modifier Chain

```
.prevent  → event.preventDefault()
.stop     → event.stopPropagation()
.once     → Remove listener after first trigger
.self     → Only if event.target === element
.capture  → Use capture mode
.passive  → Passive listener (scroll performance)
```

### Two-Way Binding (v-model)

```vue
<script setup>
import { ref } from 'vue'

const text = ref('')
const checked = ref(false)
const selected = ref('A')
const multiSelected = ref([])
</script>

<template>
  <!-- Text -->
  <input v-model="text" placeholder="Type...">

  <!-- Checkbox (boolean) -->
  <input type="checkbox" v-model="checked">

  <!-- Checkbox (array) -->
  <input type="checkbox" v-model="multiSelected" value="A"> A
  <input type="checkbox" v-model="multiSelected" value="B"> B

  <!-- Radio -->
  <input type="radio" v-model="selected" value="A"> A
  <input type="radio" v-model="selected" value="B"> B

  <!-- Select -->
  <select v-model="selected">
    <option>A</option>
    <option>B</option>
  </select>

  <!-- Modifiers -->
  <input v-model.trim="text">
  <input v-model.number="age" type="number">
  <input v-model.lazy="text">
</template>
```

#### v-model Modifiers

```
.trim   → Remove whitespace from both ends
.number → Cast input to number
.lazy   → Sync on 'change' event instead of 'input'
```

## Directive Priority (Vue 3)

```
1. v-if     (evaluated first)
2. v-for    (evaluated second)
3. v-show   (toggled last)

Note: v-if has higher priority than v-for in Vue 3
      (opposite of Vue 2!)
```

## Quick Reference Table

| Directive | Purpose | Shorthand |
|---|---|---|
| `v-bind` | Attribute binding | `:` |
| `v-on` | Event handling | `@` |
| `v-model` | Two-way binding | — |
| `v-if` | Conditional render | — |
| `v-else-if` | Else-if condition | — |
| `v-else` | Else condition | — |
| `v-show` | CSS display toggle | — |
| `v-for` | List rendering | — |
| `v-slot` | Named slot | `#` |
| `v-pre` | Skip compilation | — |
| `v-once` | One-time render | — |
| `v-memo` | Memoized sub-tree | — |
