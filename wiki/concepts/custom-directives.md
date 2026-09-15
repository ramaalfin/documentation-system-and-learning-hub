---
title: "Custom Directives"
type: concept
created: 2026-09-15
updated: 2026-09-15
tags: [vue, vue3, custom-directives, lifecycle, hooks]
sources: [../../raw/Vue Directives.md]
related:
  - "../sources/vue-directives.md"
  - "../concepts/template-directives.md"
  - "../learning/vuejs-fundamentals.md"
---

## Custom Directives

Custom directives memungkinkan kamu membuat reusable DOM behaviors sendiri, menggunakan `v-` prefix yang bisa dipasang ke element seperti built-in directives.

### Syntax

```js
// Global registration
app.directive('focus', {
  mounted(el) {
    el.focus()
  }
})

// Local registration (dalam component)
const vFocus = {
  mounted(el) {
    el.focus()
  }
}
```

### Lifecycle Hooks

Custom directives punya lifecycle hooks yang dipanggil saat directive attach/detach:

```
created    → Element attribute pertama kali dipasang
beforeMount → Element akan dimasukkan ke DOM
mounted    → Element sudah ada di DOM
beforeUpdate → Parent element akan update
updated    → Parent element sudah di-update
beforeUnmount → Element akan dihapus
unmounted  → Element sudah dihapus dari DOM
```

#### Hook Arguments

Semua hooks menerima 3 arguments:

```
(el, binding, vnode)

el        → DOM element yang dipasang directive
binding   → object dengan:
  .value  → nilai expression v-directive="value"
  .oldValue → nilai sebelum update
  .arg    → argument v-directive:arg
  .modifiers → object modifiers
  .instance → instance component
vnode     → virtual node Vue
```

#### Example: Draggable Directive

```js
app.directive('draggable', {
  mounted(el) {
    el.style.cursor = 'grab'

    el.addEventListener('mousedown', (e) => {
      el.style.cursor = 'grabbing'

      const onMouseMove = (e) => {
        el.style.left = e.clientX + 'px'
        el.style.top = e.clientY + 'px'
      }

      const onMouseUp = () => {
        el.style.cursor = 'grab'
        document.removeEventListener('mousemove', onMouseMove)
        document.removeEventListener('mouseup', onMouseUp)
      }

      document.addEventListener('mousemove', onMouseMove)
      document.addEventListener('mouseup', onMouseUp)
    })
  }
})
```

```vue
<template>
  <div v-draggable class="box">Drag me!</div>
</template>
```

### Memory Leak Prevention

Gunakan hook `unmounted` untuk cleanup event listeners dan timers:

```js
app.directive('track-scroll', {
  mounted(el, binding) {
    const handler = () => binding.value(window.scrollY)
    window.addEventListener('scroll', handler)

    // Simpan reference untuk cleanup
    el._scrollHandler = handler
  },
  unmounted(el) {
    // ✅ Cleanup saat element dihapus
    window.removeEventListener('scroll', el._scrollHandler)
    delete el._scrollHandler
  }
})
```

### v-html Security Risk

`v-html` merender raw HTML ke DOM — bisa menyebabkan **XSS (Cross-Site Scripting)** jika digunakan dengan user-generated content:

```vue
<!-- ❌ BERBAHAYA dengan user input -->
<div v-html="userContent"></div>

<!-- ✅ Safe: gunakan text interpolation -->
<div>{{ userContent }}</div>

<!-- ✅ Safe: sanitasi dulu -->
<div v-html="sanitize(userContent)"></div>
```

**Aturan:**
- Jangan pernah render raw HTML dari user input tanpa sanitasi
- Gunakan library seperti DOMPurify untuk sanitasi
- Prefertext interpolation `{{ }}` untuk output teks
- `v-html` hanya untuk trusted content (admin CMS, dll)

### Key Takeaways

- Custom directives = reusable DOM behaviors dengan lifecycle hooks
- Selalu cleanup di `unmounted` untuk prevent memory leaks
- `v-html` = XSS risk — hindari untuk user-generated content
- Gunakan `binding` object untuk akses directive value, arg, dan modifiers
