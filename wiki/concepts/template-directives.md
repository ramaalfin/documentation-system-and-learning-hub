---
title: "Directives"
type: concept
created: 2026-09-13
updated: 2026-09-17
tags: [vue, vue3, directives, v-if, v-for, v-on, v-model, v-show, v-bind, v-slot, v-pre, v-once, v-memo]
sources:
  - "../../raw/Vue Templates.md"
  - "../../raw/Vue Directives.md"
related:
  - "../sources/vue-templates.md"
  - "../sources/vue-directives.md"
  - "template-syntax.md"
  - "custom-directives.md"
  - "vue-template-fundamentals.md"
  - "template-compilation.md"
  - "../learning/vuejs-fundamentals.md"
---

## Directives

Directives adalah special attributes dengan prefix `v-` yang menghubungkan DOM behavior ke reactive data. Setiap directive bereaksi saat expression value berubah.

## Directive Syntax

```
v-name:argument.modifier="expression"
│      │         │         │
│      │         │         └─ JavaScript expression (reactive)
│      │         └─ Modifier (optional, bisa chaining)
│      └─ Argument (optional)
└─ Directive name (v-bind, v-on, v-if, dll)
```

### Arguments

```vue
<!-- v-bind:argument -->
<a :href="url">Link</a>

<!-- v-on:argument -->
<button @click="handler">Click</button>

<!-- v-slot:argument -->
<template #header>Header</template>
```

### Dynamic Arguments

```vue
<!-- Dynamic attribute name -->
<a :[attributeName]="url">Link</a>

<!-- Dynamic event name -->
<a @[eventName]="handler">Click</a>
```

### Modifiers

```vue
<!-- Event modifiers -->
<form @submit.prevent="onSubmit">
<input @keyup.enter="submit">

<!-- v-model modifiers -->
<input v-model.trim="text">
<input v-model.number="age">

<!-- v-bind modifier -->
<div :class.sync="classes">
```

## Built-in Directives

### 1. `v-bind` — Attribute Binding

Menghubungkan attribute DOM ke reactive data.

```vue
<script setup>
const id = ref('my-id')
const classes = ref(['active', 'highlight'])
const style = ref({ color: 'red', fontSize: '16px' })
const attrs = { id: 'container', 'data-test': 'foo' }
</script>

<template>
  <!-- Basic -->
  <div v-bind:id="id"></div>

  <!-- Shorthand (recommended) -->
  <img :src="imageUrl" :alt="imageAlt">

  <!-- Boolean attribute -->
  <button :disabled="isDisabled">Click</button>

  <!-- Same-name shorthand (Vue 3.4+) -->
  <div :id></div>

  <!-- Multiple attributes sekaligus -->
  <div v-bind="attrs"></div>

  <!-- Class binding -->
  <div :class="{ active: isActive, 'text-danger': hasError }">Class</div>
  <div :class="[activeClass, errorClass]">Class Array</div>

  <!-- Style binding -->
  <div :style="{ color: activeColor, fontSize: size + 'px' }">Style</div>
  <div :style="[styleA, styleB]">Style Array</div>
</template>
```

**Behavior:**
- `null` / `undefined` → attribute di-remove
- `true` → attribute di-render (boolean attributes)
- `false` → attribute di-remove (boolean attributes)

---

### 2. `v-on` — Event Handling

Mendengar DOM events dan menjalankan JavaScript.

```vue
<script setup>
const count = ref(0)
function increment() { count.value++ }
function greet(name) { alert(`Hello ${name}!`) }
function handleEvent(event) { console.log(event.target) }
</script>

<template>
  <!-- Inline expression -->
  <button @click="count++">Inline: {{ count }}</button>

  <!-- Method reference -->
  <button @click="increment">Method: {{ count }}</button>

  <!-- Dengan arguments -->
  <button @click="greet('Alice')">Greet</button>

  <!-- Multiple handlers -->
  <button @click="handlerA; handlerB">Multi</button>

  <!-- Access event object -->
  <button @click="handleEvent($event)">Event</button>

  <!-- Event modifiers -->
  <form @submit.prevent="onSubmit">
    <input @keyup.enter="onEnter" />
    <input @keyup.esc="onEscape" />
    <div @click.self="onSelfClick">Self only</div>
  </form>
</template>
```

**Event Modifiers:**

| Modifier | Fungsi |
|----------|--------|
| `.prevent` | `event.preventDefault()` |
| `.stop` | `event.stopPropagation()` |
| `.once` | Listener hanya sekali |
| `.self` | Hanya jika `event.target === element` |
| `.capture` | Gunakan capture mode |
| `.passive` | Passive listener (scroll performance) |

**Key Modifiers:**

```
.enter  .tab  .delete  .esc  .space  .up  .down  .left  .right
.ctrl  .alt  .shift  .meta  .page-up  .page-down
```

---

### 3. `v-if` / `v-else-if` / `v-else` — Conditional Rendering

Menambahkan atau menghapus element dari DOM secara conditionally.

```vue
<script setup>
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

  <!-- v-if di <template> — grouping tanpa extra DOM -->
  <template v-if="isLoggedIn">
    <h2>Welcome!</h2>
    <p>Dashboard</p>
  </template>
  <template v-else>
    <h2>Please login</h2>
  </template>

  <!-- v-if dengan component -->
  <component :is="currentComponent" v-if="showComponent" />
</template>
```

**Behavior:**
- **Lazy render** — Tidak render sampai condition pertama kali true
- **Destroy & recreate** — Element di-hapus dari DOM saat false, dibuat ulang saat true
- **Tanpa extra wrapper** — `<template>` grouping tanpa menambah DOM node

---

### 4. `v-show` — CSS Display Toggle

Toggle visibility element dengan mengubah CSS `display`.

```vue
<template>
  <!-- Selalu di-render, toggle display -->
  <div v-show="showAdmin">Admin panel</div>
</template>
```

**Behavior:**
- **Selalu di-render** — Element tetap ada di DOM
- **Toggle display** — Hanya mengubah CSS `display: none`
- **Tidak bisa pakai `<template>`** — Karena `<template>` tidak punya DOM

---

### 5. `v-for` — List Rendering

Membuat element berulang berdasarkan array, object, atau range.

```vue
<script setup>
const numbers = ref([1, 2, 3])
const users = ref([
  { id: 1, name: 'Alice', role: 'admin' },
  { id: 2, name: 'Bob', role: 'user' }
])
const myObject = ref({ title: 'Hello', author: 'John', publishedAt: '2026' })
const activeUsers = computed(() => users.value.filter(u => u.role === 'admin'))
</script>

<template>
  <!-- Array of primitives -->
  <ul>
    <li v-for="(num, index) in numbers" :key="index">
      {{ index }}: {{ num }}
    </li>
  </ul>

  <!-- Array of objects — gunakan unique key! -->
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

**Key Best Practice:**

```
✅ Gunakan unique ID sebagai key
   :key="user.id"

❌ Jangan gunakan index sebagai key
   :key="index"
   (menyebabkan unnecessary re-renders saat array berubah)
```

**v-for Argument Syntax:**

```
v-for="(value, index) in array"
v-for="(value, key, index) in object"
v-for="item in items"
v-for="n in 10"              // range
```

---

### 6. `v-model` — Two-Way Binding

Syntactic sugar untuk `:value` + `@input`.

```vue
<script setup>
const text = ref('')
const checked = ref(false)
const selected = ref('A')
const multiSelected = ref([])
const age = ref(18)
</script>

<template>
  <!-- Text input -->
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

**v-model Modifiers:**

| Modifier | Fungsi |
|----------|--------|
| `.trim` | Hapus whitespace dari kedua ujung |
| `.number` | Cast input ke number |
| `.lazy` | Sync pada event `change` bukan `input` |

**v-model Under the Hood:**

```
v-model="text"
    ↓
:value="text"
@input="text = $event.target.value"
```

---

### 7. `v-slot` — Named Slot

Untuk content distribution di components.

```vue
<!-- Base component (template) -->
<template>
  <div class="wrapper">
    <header>
      <slot name="header"></slot>
    </header>
    <main>
      <slot></slot>  <!-- default slot -->
    </main>
    <footer>
      <slot name="footer"></slot>
    </footer>
  </div>
</template>

<!-- Usage -->
<template>
  <BaseLayout>
    <template #header>
      <h1>Page Title</h1>
    </template>

    <!-- Default slot content -->
    <p>Main content here</p>

    <template #footer>
      <p>Footer content</p>
    </template>
  </BaseLayout>
</template>
```

**Slot Props (scoped slots):**

```vue
<!-- Component -->
<template>
  <slot :item="item" :index="index"></slot>
</template>

<!-- Usage -->
<template>
  <MyComponent v-slot="{ item, index }">
    {{ index }}: {{ item.name }}
  </MyComponent>
</template>
```

---

### 8. `v-pre` — Skip Compilation

Skip compilation untuk element dan semua children-nya.

```vue
<template>
  <!-- {{ ini tidak akan di-compile -->
  <span v-pre>{{ raw mustache }}</span>

  <!-- Berguna untuk menampilkan raw {{ tanpa compilation -->
  <code v-pre>{{ literal }}</code>
</template>
```

**Use case:**
- Menampilkan raw `{{ }}` tanpa di-compile
- Optimasi performance untuk static content

---

### 9. `v-once` — One-Time Render

Render hanya sekali, tidak update saat data berubah.

```vue
<template>
  <!-- Render sekali, meski message berubah -->
  <p v-once>{{ message }}</p>

  <!-- Berguna untuk expensive computations -->
  <p v-once>{{ expensiveComputation() }}</p>
</template>
```

**Use case:**
- Static content yang tidak perlu re-render
- Expensive computations yang hasilnya tidak berubah
- Optimasi performance

---

### 10. `v-memo` — Memoized Sub-tree

Memoize rendered sub-tree berdasarkan dependencies.

```vue
<script setup>
const count = ref(0)
const selected = ref('A')
</script>

<template>
  <!-- Hanya re-render saat count berubah -->
  <div v-memo="[count]">
    <p>Count: {{ count }}</p>
    <p>Selected: {{ selected }}</p>  <!-- selected berubah TIDAK trigger re-render -->
  </div>

  <!-- v-for + v-memo -->
  <div v-for="item in list" :key="item.id" v-memo="[item.selected]">
    <p>{{ item.name }}</p>
    <p>{{ item.selected ? 'Active' : 'Inactive' }}</p>
  </div>
</template>
```

**Behavior:**
- Dependencies di-pass sebagai array `[dep1, dep2, ...]`
- Hanya re-render saat salah satu dependency berubah
- Sangat berguna untuk list items yang jarang berubah

---

## Directive Priority (Vue 3)

```
1. v-if      (dievaluasi duluan)
2. v-for     (dievaluasi kedua)
3. v-show    (di-toggle terakhir)

Catatan: v-if punya prioritas lebih tinggi dari v-for di Vue 3
         (kebalikan dari Vue 2!)
```

## Complete Quick Reference

| Directive | Purpose | Shorthand | Example |
|-----------|---------|-----------|---------|
| `v-bind` | Attribute binding | `:` | `:href="url"` |
| `v-on` | Event handling | `@` | `@click="handler"` |
| `v-model` | Two-way binding | — | `v-model="text"` |
| `v-if` | Conditional render | — | `v-if="show"` |
| `v-else-if` | Else-if condition | — | `v-else-if="type === 'a'"` |
| `v-else` | Else condition | — | `v-else` |
| `v-show` | CSS display toggle | — | `v-show="visible"` |
| `v-for` | List rendering | — | `v-for="item in list"` |
| `v-slot` | Named slot | `#` | `#header` |
| `v-pre` | Skip compilation | — | `v-pre` |
| `v-once` | One-time render | — | `v-once` |
| `v-memo` | Memoized sub-tree | — | `v-memo="[dep]"` |

## Best Practices

1. **Selalu pakai shorthand** — `:` bukan `v-bind:`, `@` bukan `v-on:`
2. **Gunakan `v-if` untuk kondisi jarang berubah** — Destroy/recreate DOM
3. **Gunakan `v-show` untuk sering on/off** — Toggle CSS display
4. **Jangan `v-if` + `v-for` di element sama** — Pakai `<template>` wrapper
5. **Unique key untuk `v-for`** — Gunakan ID, bukan index
6. **`v-memo` untuk optimasi** — List items yang jarang berubah
7. **`v-once` untuk static content** — Tidak perlu re-render
8. **`v-pre` untuk raw mustache** — Menampilkan `{{ }}` literal
