---
title: "Component Registration"
type: concept
created: 2026-09-17
updated: 2026-09-17
tags: [vue, vue3, components, registration, global, local]
sources: [../../raw/Component Registration.md]
related:
  - "../sources/component-registration.md"
  - "../concepts/error-handling.md"
  - "../learning/vuejs-fundamentals.md"
---

## Component Registration

Komponen Vue perlu didaftarkan agar Vue tahu dimana menemukan implementasinya saat digunakan di template. Ada dua cara pendaftaran: **global** dan **local**.

## Global Registration

Gunakan `app.component()` untuk membuat komponen tersedia di seluruh aplikasi:

```js
import { createApp } from 'vue'
import MyComponent from './MyComponent.vue'

const app = createApp({})

// Register komponen
app.component('MyComponent', MyComponent)

// Bisa di-chaining
app
  .component('ComponentA', ComponentA)
  .component('ComponentB', ComponentB)
  .component('ComponentC', ComponentC)

app.mount('#app')
```

Setelah diregistrasi global, komponen bisa dipakai di template mana saja:

```vue
<template>
  <!-- Bisa dipakai di component mana saja -->
  <ComponentA />
  <ComponentB />
  <ComponentC />
</template>
```

### Kekurangan Global Registration

1. **Tree-shaking tidak optimal** — Komponen yang didaftarkan global tetap masuk bundle meski tidak dipakai
2. **Dependency tidak explicit** — Sulit melacak dari mana komponen berasal di large apps
3. **Menyerupai global variables** — Bisa menyebabkan maintainability issue dalam jangka panjang

## Local Registration

Membatasi ketersediaan komponen hanya di component yang meregistrasinya:

### Menggunakan `<script setup>` (Recommended)

```vue
<script setup>
import ComponentA from './ComponentA.vue'
// Langsung bisa dipakai di template tanpa registrasi manual
</script>

<template>
  <ComponentA />
</template>
```

`<script setup>` secara otomatis mendaftarkan komponen yang di-import — ini adalah cara paling simple dan recommended.

### Menggunakan Options API

```vue
<script>
import ComponentA from './ComponentA.vue'

export default {
  components: {
    ComponentA
    // Sama dengan: ComponentA: ComponentA
  }
}
</script>

<template>
  <ComponentA />
</template>
```

### Kelebihan Local Registration

1. **Tree-shaking friendly** — Komponen yang tidak dipakai bisa di-remove oleh build tools
2. **Dependency explicit** — Langsung terlihat komponen apa saja yang digunakan
3. **Lebih maintainable** — Dependency relationships jelas, tidak seperti global variables

### Penting

> Komponen yang didaftarkan secara lokal **TIDAK tersedia di child/descendant components**. Hanya bisa dipakai di component yang mendaftarkannya saja.

## Component Name Casing

### PascalCase (Recommended untuk SFC)

```vue
<!-- ✅ Recommended untuk SFC dan string templates -->
<MyComponent />
```

Alasan menggunakan PascalCase:
1. **Valid JavaScript identifier** — Memudahkan import dan auto-completion di IDE
2. **Explicit Vue component** — Terlihat jelas ini Vue component, bukan native HTML element
3. **Pembeda dari web components** — Membedakan dari custom elements

### Kebab-case (Untuk in-DOM templates)

```html
<!-- Harus kebab-case di in-DOM templates -->
<my-component></my-component>
```

Vue otomatis resolve kebab-case ke PascalCase yang terdaftar. Jadi komponen yang didaftarkan sebagai `MyComponent` bisa dipakai dengan kedua cara:

```vue
<template>
  <!-- Keduanya work untuk komponen yang sama -->
  <MyComponent />
  <my-component />
</template>
```

## Perbandingan

```
                    Global          Local
Availability       Seluruh app     Component ini saja
Tree-shaking       ❌ Tidak        ✅ Ya
Dependency clarity  ❌ Buruk        ✅ Jelas
Kemudahan          ✅ Simpel       ⚠️ Perlu import
Descendants        ✅ Tersedia     ❌ Tidak tersedia
```

## Best Practices

1. **Gunakan `<script setup>` + import** — Paling simpel dan tree-shaking friendly
2. **Pakai PascalCase untuk nama komponen** — Lebih mudah dibaca dan di-import
3. **Hindari global registration untuk production** — Kecuali komponen benar-benar dipakai di banyak tempat (contoh: Button, Icon)
4. **Gunakan global untuk shared/common components** — Agar tidak perlu import berulang di banyak file
