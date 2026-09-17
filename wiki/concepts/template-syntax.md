---
title: "Template Syntax"
type: concept
created: 2026-09-17
updated: 2026-09-17
tags: [vue, vue3, templates, syntax, interpolation, binding, directives]
sources: [../../raw/Vue Templates.md]
related:
  - "../sources/vue-templates.md"
  - "vue-template-fundamentals.md"
  - "template-directives.md"
  - "template-compilation.md"
  - "../learning/vuejs-fundamentals.md"
---

## Template Syntax

Vue menggunakan HTML-based template syntax untuk declaratively bind rendered DOM ke component data. Semua template Vue adalah valid HTML yang bisa di-parse oleh browser.

## 1. Text Interpolation

Cara paling basic untuk menampilkan data:

```vue
<script setup>
import { ref } from 'vue'

const msg = ref('Hello Vue 3!')
const count = ref(42)
</script>

<template>
  <span>Message: {{ msg }}</span>

  <!-- JavaScript expressions -->
  <p>{{ count + 1 }}</p>
  <p>{{ ok ? 'YES' : 'NO' }}</p>
  <p>{{ message.split('').reverse().join('') }}</p>
  <p>{{ count > 0 ? 'Positive' : 'Zero' }}</p>
</template>
```

### Rules: Expression vs Statement

```
✅ Diperbolehkan (Expression):
   {{ number + 1 }}
   {{ ok ? 'YES' : 'NO' }}
   {{ message.split('').reverse().join('') }}
   {{ toTitleDate(date) }}
   {{ items.length }}

❌ TIDAK Diperbolehkan (Statement):
   {{ var a = 1 }}
   {{ if (ok) { return message } }}
   {{ console.log('debug') }}
```

> **Test:** Jika bisa digunakan setelah `return`, itu expression.

### Function Calls

```vue
<time :title="toTitleDate(date)" :datetime="date">
  {{ formatDate(date) }}
</time>
```

> Functions dipanggil **setiap kali component update** — jangan ada side effects.

## 2. Raw HTML

`{{ }}` menginterpretasi data sebagai **plain text**, bukan HTML:

```vue
<script setup>
const rawHtml = ref('<span style="color: red">Red text</span>')
</script>

<template>
  <!-- ✅ Plain text -->
  <p>Text interpolation: {{ rawHtml }}</p>

  <!-- ✅ HTML rendered -->
  <p>Directives: <span v-html="rawHtml"></span></p>
</template>
```

### ⚠️ Security Warning

`v-html` bisa menyebabkan **XSS attacks**. Hanya gunakan untuk trusted content, **jangan** untuk user-generated content.

## 3. Attribute Binding (`v-bind`)

Mustache **TIDAK** bisa digunakan di HTML attributes. Gunakan `v-bind`:

```vue
<template>
  <!-- Full syntax -->
  <div v-bind:id="dynamicId"></div>

  <!-- Shorthand (recommended) -->
  <img :src="imageUrl" :alt="imageAlt">
  <button :disabled="isDisabled">Click</button>
</template>
```

### Boolean Attributes

```vue
<template>
  <!-- true  → attribute rendered -->
  <!-- false → attribute removed -->
  <button :disabled="isDisabled">Button</button>
</template>
```

### Same-name Shorthand (Vue 3.4+)

```vue
<template>
  <!-- Sama dengan :id="id" -->
  <div :id></div>

  <!-- Juga bisa -->
  <div v-bind:id></div>
</template>
```

### Binding Multiple Attributes

```vue
<script setup>
const attrs = {
  id: 'container',
  class: 'wrapper',
  style: 'background-color: green'
}
</script>

<template>
  <!-- v-bind tanpa argument = bind semua properties -->
  <div v-bind="attrs"></div>
</template>
```

### `null` / `undefined` Behavior

```
null      → attribute removed
undefined → attribute removed
false     → attribute removed (boolean)
true      → attribute rendered
""        → attribute rendered (empty string)
```

## 4. JavaScript Expressions

Vue mendukung **full JavaScript expressions** di semua data bindings:

```vue
<template>
  <!-- Arithmetic -->
  {{ number + 1 }}

  <!-- Ternary -->
  {{ ok ? 'YES' : 'NO' }}

  <!-- Method calls -->
  {{ message.split('').reverse().join('') }}

  <!-- Template literals -->
  <div :id="`list-${id}`"></div>

  <!-- Property access -->
  {{ user.name }}

  <!-- Optional chaining -->
  {{ user?.address?.city }}
</template>
```

### Limited Globals Access

Template expressions **sandboxed** — hanya bisa akses globals terbatas:

```
✅ Tersedia: Math, Date, parseInt, parseFloat, isNaN, ...
❌ Tidak tersedia: window, document, console
   (kecuali ditambahkan ke app.config.globalProperties)
```

## 5. Directives

Directives adalah special attributes dengan prefix `v-`:

```vue
<template>
  <!-- v-if: conditional rendering -->
  <p v-if="seen">Now you see me</p>

  <!-- v-on: event handling -->
  <button @click="doSomething">Click</button>

  <!-- v-bind: attribute binding -->
  <a :href="url">Link</a>
</template>
```

### Arguments

Directive bisa menerima argument setelah tanda `:`:

```vue
<template>
  <!-- v-bind:argument -->
  <a v-bind:href="url">Link</a>
  <a :href="url">Link</a>

  <!-- v-on:argument -->
  <a v-on:click="doSomething">Click</a>
  <a @click="doSomething">Click</a>
</template>
```

### Dynamic Arguments

Argument bisa dibuat dinamis dengan `[ ]`:

```vue
<template>
  <!-- Dynamic attribute name -->
  <a :[attributeName]="url">Link</a>

  <!-- Dynamic event name -->
  <a @[eventName]="doSomething">Click</a>
</template>
```

### Dynamic Argument Constraints

```
✅ Nilai harus string (atau null untuk remove binding)
❌ Tidak boleh spasi atau quotes di expression
   <a :['foo' + bar]="value"> → ⚠️ Warning
```

### Modifiers

Postfix dengan `.` untuk special behavior:

```vue
<template>
  <!-- .prevent: event.preventDefault() -->
  <form @submit.prevent="onSubmit">...</form>

  <!-- .stop: event.stopPropagation() -->
  <div @click.stop="handleClick">...</div>

  <!-- .once: listener sekali -->
  <button @click.once="handleClick">Click once</button>

  <!-- Key modifiers -->
  <input @keyup.enter="submit">
  <input @keyup.esc="cancel">
</template>
```

## Directive Syntax Diagram

```
v-bind:argument.modifier="expression"
│     │         │         │
│     │         │         └─ JavaScript expression (value)
│     │         └─ Modifier (optional)
│     └─ Argument (optional)
└─ Directive name

Contoh:
:href="url"           → v-bind + href + url
@click.stop="handler" → v-on + click + .stop + handler
:[attr]="val"         → v-bind + dynamic argument + val
```

## Quick Reference

| Feature | Syntax | Contoh |
|---------|--------|--------|
| Text Interpolation | `{{ }}` | `{{ message }}` |
| Raw HTML | `v-html` | `<span v-html="rawHtml">` |
| Attribute Binding | `:` | `:href="url"` |
| Boolean Attribute | `:` | `:disabled="isDisabled"` |
| Multiple Attributes | `v-bind` | `v-bind="objectOfAttrs"` |
| Event Handling | `@` | `@click="handler"` |
| Conditional | `v-if` | `v-if="seen"` |
| Dynamic Argument | `[expr]` | `:[attr]="value"` |
| Modifiers | `.modifier` | `@submit.prevent` |
| Same-name Shorthand | `:attr` | `<div :id>` |

## Best Practices

1. **Selalu pakai shorthand** — `:` bukan `v-bind:`, `@` bukan `v-on:`
2. **Expression saja** — Jangan letakkan statements atau side effects di template
3. **Hindari `v-html`** — Kecuali trusted content, pakai text interpolation
4. **Boolean attributes** — `:disabled="condition"` bukan `disabled="{{condition}}"`
5. **Dynamic arguments** — Gunakan computed property untuk complex expressions
6. **Modifiers** — Manfaatkan built-in modifiers seperti `.prevent`, `.stop`, `.once`
