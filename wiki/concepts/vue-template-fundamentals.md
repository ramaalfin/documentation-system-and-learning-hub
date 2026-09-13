---
title: "Vue Template Fundamentals"
type: concept
created: 2026-09-13
updated: 2026-09-13
tags: [vue, vue3, templates, fundamentals, reactivity]
sources: [../../raw/Vue Templates.md]
related:
  - "../sources/vue-templates.md"
  - "template-directives.md"
  - "template-compilation.md"
  - "../learning/vuejs-fundamentals.md"
  - "../projects/vue-portfolio.md"
---
## Vue Template Fundamentals

Template adalah HTML-based syntax yang dideklarasikan secara declarative untuk mengikat rendered DOM ke component data.

## Compilation Pipeline

```
┌─────────────┐    ┌──────────────┐    ┌──────────────┐    ┌─────────┐
│  .vue SFC   │ →  │   Compiler   │ →  │Render Function│ →  │Virtual  │
│  Template   │    │              │    │              │    │  DOM    │
└─────────────┘    └──────────────┘    └──────────────┘    └─────────┘
                         ↓
                   Template AST
              (Abstract Syntax Tree)
```

### Peran Compiler

1. **Parse** — Mengubah HTML template menjadi Template AST
2. **Transform** — Optimasi AST (static hoisting, patch flags)
3. **Generate** — Menghasilkan render function JavaScript

## Parse: HTML Template → Template AST

### Apa itu Template AST?

**Abstract Syntax Tree (AST)** adalah representasi tree dari template dalam bentuk data structure. Vue tidak langsung render HTML ke DOM — ia parse dulu menjadi tree of nodes, lalu proses tree tersebut untuk menghasilkan optimized render function.

**Mengapa pakai AST?**
- Validation — tangkap error di compile-time, bukan runtime
- Optimisasi — identifies static vs dynamic nodes
- Portability — AST bisa di-transform ke render function atau bahkan optimized HTML

### Pipeline Parse

```
HTML string
    ↓
┌───────────────┐
│  Tokenizer    │  Pecah string jadi tokens
└───────┬───────┘
        ↓
   Token List
   [{type, value, ...}]
        ↓
┌───────────────┐
│  AST Builder  │  Konversi tokens → AST nodes
└───────┬───────┘
        ↓
  Template AST
  {type, children, props, ...}
```

### AST Node Types (Vue 3)

Vue 3 menggunakan numeric type constants untuk setiap node:

```
Type  Constant           Description
────  ─────────────────  ──────────────────────────────────
0     ROOT               Root node (container seluruh AST)
1     ELEMENT            HTML element (<div>, <p>, <button>)
2     TEXT               Static text content
3     COMMENT            HTML comment (<!-- -->)
4     SIMPLE_EXPRESSION  JavaScript expression ({{ expr }})
5     INTERPOLATION      Wrapper untuk simple expression
6     ATTRIBUTE          Static attribute (class="foo")
7     DIRECTIVE          Dynamic directive (v-bind, v-on, v-if)
8     COMPOUND_EXPRESSION Gabungan text + interpolation
9     IF                 v-if block
10    IF_BRANCH          Branch dalam v-if
11    FOR                v-for block
12    TEXT_CALL           Text node (optimized)
13    VNODE_CALL         VNode creation call
```

### Contoh Konkret: Template → AST

**Input template:**

```vue
<div class="container">
  <p>{{ message }}</p>
  <button @click="increment">Count: {{ count }}</button>
</div>
```

**Output AST (simplified):**

```json
{
  "type": 0,
  "children": [
    {
      "type": 1,
      "tag": "div",
      "props": [
        {
          "type": 6,
          "name": "class",
          "value": { "type": 2, "content": "container" }
        }
      ],
      "children": [
        {
          "type": 1,
          "tag": "p",
          "children": [
            {
              "type": 5,
              "content": {
                "type": 4,
                "content": "message",
                "isConstant": false,
                "locations": null
              }
            }
          ]
        },
        {
          "type": 1,
          "tag": "button",
          "props": [
            {
              "type": 7,
              "name": "on",
              "arg": {
                "type": 4,
                "content": "click",
                "isConstant": true
              },
              "exp": {
                "type": 4,
                "content": "increment",
                "isConstant": false
              }
            }
          ],
          "children": [
            {
              "type": 8,
              "children": [
                { "type": 2, "content": "Count: " },
                {
                  "type": 5,
                  "content": {
                    "type": 4,
                    "content": "count",
                    "isConstant": false
                  }
                }
              ]
            }
          ]
        }
      ]
    }
  ]
}
```

**Visualisasi tree:**

```
RootNode (type: 0)
└── ElementNode (div, class="container")
    ├── ElementNode (p)
    │   └── InterpolationNode (message)
    └── ElementNode (button)
        ├── DirectiveNode (@click = increment)
        └── CompoundExpressionNode
            ├── TextNode ("Count: ")
            └── InterpolationNode (count)
```

### HTML Parser Standar vs Vue Parser

| Aspek | HTML Parser | Vue Parser |
|---|---|---|
| **Input** | HTML string | Vue template string |
| **Interpolation** | ❌ Tidak handle `{{ }}` | ✅ Parse `{{ }}` jadi InterpolationNode |
| **Directives** | ❌ Tidak ada konsep v-* | ✅ Parse `v-if`, `v-for`, `v-bind`, `v-on` |
| **Shorthand** | ❌ Tidak ada | ✅ Desugar `:` → `v-bind`, `@` → `v-on` |
| **Output** | DOM tree | AST nodes (type 0-13) |
| **Validation** | Minimal | Error untuk invalid expression, missing key, dll |

**Contoh desugar:**

```
Input:           @click="handleClick"
Desugared:       v-on:click="handleClick"

Input:           :class="activeClass"
Desugared:       v-bind:class="activeClass"

Input:           v-slot:header
Desugared:       v-slot:header (sudah full syntax)
```

### Programmatic Compilation

```javascript
import { compile } from 'vue'

const template = `
  <div class="container">
    <p>{{ message }}</p>
    <button @click="increment">Count: {{ count }}</button>
  </div>
`

// Compile template → render function source
const { code, ast, tips, errors } = compile(template, {
  mode: 'module',    // atau 'function'
  hoistStatic: true, // static node hoisting
  prefixIdentifiers: true
})

console.log(code)
// Output:
// import { toDisplayString as _toDisplayString, ... } from "vue"
// export function render(_ctx, _cache) {
//   return (_openBlock(), _createBlock("div", { class: "container" }, [
//     _createVNode("p", null, _toDisplayString(_ctx.message), 1 /* TEXT */),
//     _createVNode("button", { onClick: _ctx.increment },
//       "Count: " + _toDisplayString(_ctx.count), 1 /* TEXT */)
//   ]))
// }

console.log(ast)  // Full AST object (bisa diinspeksi)
console.log(tips) // Compile-time tips
console.log(errors) // Compile-time errors
```

### Flow Lengkap Parse → Render

```
Template String
    │
    ▼
Tokenizer ──→ [Token, Token, Token, ...]
    │
    ▼
AST Builder ──→ RootNode
    │              └── ElementNode
    │                    ├── AttributeNode
    │                    ├── TextNode
    │                    ├── InterpolationNode
    │                    └── ...
    ▼
AST Validation ──→ Error if invalid
    │
    ▼
Transform ──→ Patch flags, static hoisting
    │
    ▼
Code Generation ──→ render function (JavaScript)
    │
    ▼
Runtime: render() → VNodes → Virtual DOM → Real DOM
```

## Transform: Optimasi AST

Setelah AST dibentuk, Vue 3 melakukan **transform pass** untuk mengoptimasi AST sebelum generate render function. Transformasi ini adalah kunci performa Vue 3 dibandingkan Vue 2.

### Apa yang Dilakukan Transform?

```
Template AST (raw)
    │
    ├── 1. Static Hoisting
    │       Angkat node statis keluar render scope
    │
    ├── 2. Patch Flagging
    │       Tandai apa yang berubah pada setiap dynamic node
    │
    ├── 3. Tree Flattening
    │       Flatten template tree untuk efficient diffing
    │
    ├── 4. Block Tree Collection
    │       Kumpulkan dynamic nodes ke dalam blocks
    │
    └── 5. v-once / v-memo Handling
            Handle one-time render dan memoization
    │
    ▼
Optimized AST
```

### 1. Static Hoisting

Node yang **tidak mengandung data reactive** diangkat keluar render function, dibuat hanya sekali.

**Sebelum optimasi:**

```javascript
// Setiap render, semua node dibuat ulang
function render(ctx) {
  return createVNode('div', null, [
    createVNode('p', null, 'Static text'),        // ← selalu baru
    createVNode('p', null, ctx.dynamic),           // ← dynamic
    createVNode('p', null, 'Static text 2'),       // ← selalu baru
    createVNode('img', { src: ctx.imageUrl }),      // ← dynamic
  ])
}
```

**Setelah static hoisting:**

```javascript
// Static nodes dihoist → dibuat sekali saat component mount
const _hoisted_1 = createVNode('p', null, 'Static text')
const _hoisted_2 = createVNode('p', null, 'Static text 2')

function render(ctx) {
  return createVNode('div', null, [
    _hoisted_1,                                    // ← re-use
    createVNode('p', null, ctx.dynamic),           // ← tetap baru
    _hoisted_2,                                    // ← re-use
    createVNode('img', { src: ctx.imageUrl }),      // ← tetap baru
  ])
}
```

**Template yang menghasilkan hoisting:**

```vue
<template>
  <div>
    <!-- STATIC: tidak ada reactive data, dihoist -->
    <p>I am static</p>
    <footer>© 2026 Vue Wiki</footer>

    <!-- DYNAMIC: mengandung data reactive, tetap di render -->
    <p>{{ message }}</p>

    <!-- STATIC: attribute juga statis -->
    <img src="/logo.png" alt="Logo">

    <!-- DYNAMIC: attribute bind reactive -->
    <img :src="imageUrl" :alt="imageAlt">
  </div>
</template>
```

**Kriteria node yang dihoist:**
- Tidak mengandung `{{ }}` interpolation
- Tidak mengandung `v-bind` / `:` dynamic attribute
- Tidak mengandung `v-if` / `v-for` directive
- Tidak mengandung component reference
- Text content statis

### 2. Patch Flagging

Setiap dynamic node diberi **patch flag** (bitmask) yang memberitahu runtime **apa yang perlu di-patch**. Vue 3 tidak perlu diff seluruh tree — ia hanya memeriksa bagian yang ditandai.

```
Patch Flag Constants (vue/src/shared/patchFlags.ts):

  TEXT                  = 1         // text content berubah
  CLASS                 = 2         // class binding berubah
  STYLE                 = 4         // style binding berubah
  PROPS                 = 8         // non-class/style props berubah
  FULL_PROPS            = 16        // dynamic key props (v-bind objek)
  NEED_HYDRATION        = 32        // needs hydration (SSR)
  STABLE_FRAGMENT       = 64        // stable fragment (v-for tanpa key)
  KEYED_FRAGMENT        = 128       // keyed fragment (v-for + key)
  UNKEYED_FRAGMENT      = 256       // unkeyed fragment
  NEED_PATCH            = 512       // non-prop node ref
  DYNAMIC_SLOTS         = 1024      // dynamic slots
  HOISTED               = -1        // static, skip patching
  BAIL                  = -2        // bail out of optimization
```

**Contoh patch flags dalam render function:**

```vue
<!-- Template -->
<template>
  <div>
    <p class="title">{{ text }}</p>
    <p :class="className">{{ text }}</p>
    <p :style="{ color: textColor }">{{ text }}</p>
    <p v-bind="{ id: dynamicId, class: 'base' }">{{ text }}</p>
  </div>
</template>
```

```javascript
// Render function output
function render(ctx) {
  return createVNode('div', null, [
    // Flag: 1 (TEXT) — hanya text yang di-patch
    createVNode('p', { class: "title" }, ctx.text, 1 /* TEXT */),

    // Flag: 3 (TEXT | CLASS) — text + class di-patch
    createVNode('p', { class: ctx.className }, ctx.text, 3 /* TEXT | CLASS */),

    // Flag: 5 (TEXT | STYLE) — text + style di-patch
    createVNode('p', { style: { color: ctx.textColor } }, ctx.text, 5 /* TEXT | STYLE */),

    // Flag: 9 (TEXT | PROPS) — text + props di-patch
    createVNode('p', { id: ctx.dynamicId, class: 'base' }, ctx.text, 9 /* TEXT | PROPS */),
  ])
}
```

**Visualisasi bitmask:**

```
Flag = 1  (0b0001) → TEXT
Flag = 2  (0b0010) → CLASS
Flag = 4  (0b0100) → STYLE
Flag = 8  (0b1000) → PROPS

Flag = 3  (0b0011) → TEXT + CLASS
Flag = 5  (0b0101) → TEXT + STYLE
Flag = 9  (0b1001) → TEXT + PROPS
Flag = 12 (0b1100) → CLASS + STYLE
```

**Benefit:** Runtime hanya check flag, bukan melakukan full diff:

```javascript
// Runtime patch logic (simplified)
function patchElement(oldVNode, newVNode) {
  const flags = newVNode.patchFlag

  if (flags & TEXT)    patchText(oldVNode, newVNode)     // update text
  if (flags & CLASS)   patchClass(oldVNode, newVNode)    // update class
  if (flags & STYLE)   patchStyle(oldVNode, newVNode)    // update style
  if (flags & PROPS)   patchProps(oldVNode, newVNode)    // update props

  // Jika HOISTED (-1) → skip entirely!
}
```

### 3. Tree Flattening

Template tree di-flatten menjadi **flat array** untuk mempercepat diffing. Vue tidak perlu traverse tree secara rekursif.

```
Before flattening (nested tree):
  div
    ├── p
    │   └── "text"
    ├── div
    │   ├── span
    │   │   └── "nested"
    │   └── p
    │       └── "deep"
    └── p
        └── "text"

After flattening (flat array):
  [p, div, span, p, p]  ← all at one level
```

### 4. Block Tree Collection

Vue 3 mengumpulkan semua dynamic nodes ke dalam **blocks**. Setiap block memiliki array flat children yang hanya berisi dynamic nodes.

```vue
<!-- Template -->
<template>
  <div>
    <!-- Block root -->
    <p>{{ msg }}</p>
    <div>
      <span>static</span>
    </div>
    <p>{{ count }}</p>
  </div>
</template>
```

```javascript
// Render function dengan block
function render(ctx) {
  // Block: children hanya berisi dynamic nodes
  return (_openBlock(), _createBlock("div", null, [
    _createVNode("p", null, ctx.msg, 1 /* TEXT */),
    // ^--- dynamic node, included in block
    // <span>static</span> TIDAK ada di sini — sudah dihoist
    _createVNode("p", null, ctx.count, 1 /* TEXT */)
    // ^--- dynamic node, included in block
  ]))
}
```

**Block tree structure:**

```
BlockTree {
  type: 'block',
  children: [
    { type: 'element', tag: 'div', children: [
        // Hanya dynamic nodes:
        { type: 'vnode', patchFlag: 1, content: 'msg' },
        { type: 'vnode', patchFlag: 1, content: 'count' }
    ]}
  ]
}

Static nodes di-cache terpisah, tidak masuk block children.
```

### 5. v-once / v-memo Handling

```vue
<!-- v-once: render sekali, tidak pernah update -->
<p v-once>{{ expensiveComputation }}</p>

<!-- v-memo: hanya update saat dependencies berubah -->
<div v-for="item in list" :key="item.id" v-memo="[item.selected]">
  <p>{{ item.name }}</p>
  <p>{{ item.selected ? 'Selected' : 'Not selected' }}</p>
</div>
```

```javascript
// v-once dalam render function
function render(ctx) {
  return createBlock('div', null, [
    // Marked as ONCE — runtime skip patching
    createVNode('p', null, ctx.expensiveComputation, 1 | 128 /* TEXT | FALLBACK */)
  ])
}

// v-memo: wrapper dengan dependency check
function render(ctx) {
  return createBlock('div', null, [
    _withMemo(
      [item.value.selected],           // dependencies
      () => createVNode('p', null, item.value.name),
      memoId,                          // unique id
      false                            // dirty flag
    )
  ])
}
```

## Generate: Render Function Output

Tahap terakhir: AST yang sudah dioptimasi di-convert menjadi **JavaScript render function**.

### Output Types

Vue bisa menghasilkan dua format render function:

```
1. Module mode (recommended)
   - Menggunakan ES module import/export
   - Compatible dengan build tools (Vite, Webpack)

2. Function mode
   - Menghasilkan function string
   - Cocok untuk runtime compilation
   - Lebih besar bundle size
```

### Module Mode (Build-time)

```javascript
// Input template
`<div class="container"><p>{{ msg }}</p></div>`

// Output render function (module mode)
import { createElementVNode as _createElementVNode,
         toDisplayString as _toDisplayString,
         openBlock as _openBlock,
         createBlock as _createBlock } from "vue"

export function render(_ctx, _cache) {
  return (_openBlock(), _createBlock("div", { class: "container" }, [
    _createElementVNode("p", null, _toDisplayString(_ctx.msg), 1 /* TEXT */)
  ]))
}

// Production build (minified)
// import{openBlock as e,createBlock as t,createElementVNode as n,toDisplayString as o}from"vue"
// export function r(r,a){return e(),t("div",{class:"container"},[n("p",null,o(r.msg),1)])}
```

### Function Mode (Runtime)

```javascript
// Input template
const template = `<div><p>{{ msg }}</p></div>`

// Compile
const { code } = compile(template, { mode: 'function' })

// Output
`function render(_ctx, _cache) {
  return (_openBlock(), _createBlock("div", null, [
    _createElementVNode("p", null, _toDisplayString(_ctx.msg), 1)
  ]))
}`

// Runtime: create component dari compiled function
import { createApp } from 'vue'
const app = createApp({ render: compiledRenderFunction })
app.mount('#app')
```

### Perbedaan Mode

```
Module Mode:
  ✅ Smaller bundle (import helpers)
  ✅ Tree-shaking compatible
  ✅ Used by default in .vue SFC
  ✅ Best for production

Function Mode:
  ✅ No build step needed
  ✅ Dynamic templates possible
  ❌ Larger bundle (+15KB for full compiler)
  ❌ No tree-shaking
  ❌ Worse performance
```

### Generated Helpers

Vue 3 meng-import helpers dari `'vue'` package:

```javascript
// Generated imports
import {
  openBlock,           // Buka tracking scope
  createBlock,         // Buat block VNode
  createElementVNode,  // Buat element VNode (optimized)
  toDisplayString,     // Konversi value ke display string
  normalizeClass,      // Normalisasi class binding
  normalizeStyle,      // Normalisasi style binding
  normalizeProps,      // Normalisasi props object
  withCtx,             // Bind context ke handler
  renderList,          // Helper untuk v-for
  renderSlot,          // Helper untuk slot
  createVNode,         // Buat VNode
  Fragment,            // Fragment type constant
  withDirectives,      // Attach directives ke VNode
  resolveDirective,    // Resolve directive instance
  createComment,       // Buat comment VNode
} from "vue"
```

### Render Function Anatomy

```javascript
function render(_ctx, _cache) {
  // _ctx    = component instance (reactive proxy)
  // _cache  = compiled filters/memos cache

  // openBlock: mulai tracking dynamic nodes
  return (_openBlock(), _createBlock("div", { class: "container" }, [
    // Static node (hoisted)
    _hoisted_1,

    // Dynamic text node
    _createElementVNode("p", null, _toDisplayString(_ctx.message), 1 /* TEXT */),

    // Dynamic element with props
    _createElementVNode("button", {
      onClick: _cache[0] || (_cache[0] = ($event) => (_ctx.increment()))
    }, "Count: " + _toDisplayString(_ctx.count), 1 /* TEXT */),

    // v-if conditional (createBlock)
    (_ctx.show)
      ? (_openBlock(), _createBlock("div", { key: 0 }, "Conditional content"))
      : _createCommentVNode("v-if", true),

    // v-for list (renderList)
    (_openBlock(true), _createBlock(Fragment, null, _renderList(_ctx.items, (item) => {
      return (_openBlock(), _createBlock("div", { key: item.id }, item.name))
    }), 128 /* KEYED_FRAGMENT */))
  ]))
}
```

### Flow Lengkap: Source → Runtime

```
.vue SFC Template
    │
    ▼
[PARSE]
    Tokenizer ──→ Token List
         │
    AST Builder ──→ Template AST (raw)
         │
    Validation ──→ Error messages (if any)
    │
    ▼
[TRANSFORM]
    Static Hoisting ──→ Hoisted nodes array
         │
    Patch Flagging ──→ Patch flags on dynamic nodes
         │
    Tree Flattening ──→ Flat children array
         │
    Block Collection ──→ Block tree structure
         │
    v-once/v-memo ──→ Memo wrappers
    │
    ▼
[GENERATE]
    AST ──→ JavaScript code string
         │
    Mode selection (module/function)
         │
    Helper imports ──→ import { openBlock, ... } from 'vue'
         │
    Render function ──→ export function render(_ctx, _cache) { ... }
    │
    ▼
[RUNTIME]
    render() ──→ VNodes (Virtual DOM)
         │
    patch() ──→ Diff VNodes
         │
    update() ──→ Apply to Real DOM
```

## Text Interpolation

Menggunakan `{{ }}` untuk menampilkan reactive data:

```vue
<script setup>
import { ref } from 'vue'

const message = ref('Hello Vue 3!')
const count = ref(42)
</script>

<template>
  <!-- Basic -->
  <p>{{ message }}</p>

  <!-- JavaScript expression -->
  <p>{{ count + 1 }}</p>
  <p>{{ count > 0 ? 'Positive' : 'Zero' }}</p>
  <p>{{ message.split('').reverse().join('') }}</p>
</template>
```

### Expression Rules

| Diperbolehkan | Tidak Diperbolehkan |
|---|---|
| Ternary expressions | `if`/`else` statements |
| Method calls | Variable declarations |
| Arithmetic operators | `for`/`while` loops |
| Property access | Assignment expressions |
| Global functions (有限) | Side effects |

## Attribute Binding

### Basic Binding

```vue
<template>
  <!-- Full syntax -->
  <div v-bind:id="dynamicId">Content</div>

  <!-- Shorthand (recommended) -->
  <img :src="imageUrl" :alt="imageAlt">

  <!-- Boolean attribute -->
  <button :disabled="isDisabled">Click</button>
</template>
```

### Boolean Attribute Behavior (Vue 3)

```
true   → attribute rendered (tanpa value)
false  → attribute removed
null   → attribute removed
undefined → attribute removed
```

### Object Syntax

```vue
<template>
  <div v-bind="{ id: 'foo', class: 'bar', 'data-id': 1 }">
    Multiple attributes sekaligus
  </div>
</template>
```

## Reactive Data Flow

```
┌─────────────────────────────────────────────┐
│                Component                     │
│                                              │
│  ref() ──→ Template ──→ DOM                  │
│    ↑         │         (auto-update)          │
│    │         │                                │
│    └─────────┘ (two-way: v-model)            │
│                                              │
│  Event ──→ Method ──→ Mutate ref ──→ Re-render│
└─────────────────────────────────────────────┘
```

### Three Reactivity Levels

1. **Single component** — `ref()`, `reactive()`
2. **Parent → Child** — `props`
3. **Child → Parent** — `$emit`, `v-model`
4. **Deep sharing** — `provide/inject`

## Template Expression Scope

Template expressions hanya bisa mengakses **component scope**:

```vue
<script setup>
import { ref } from 'vue'

const message = ref('Hello')
const items = ref([1, 2, 3])
</script>

<template>
  <!-- ✅ Access component data -->
  <p>{{ message }}</p>
  <p>{{ items.length }}</p>

  <!-- ❌ Cannot access global scope -->
  <!-- <p>{{ window.location }}</p> -->

  <!-- ❌ Cannot have side effects -->
  <!-- <p>{{ console.log('debug') }}</p> -->
</template>
```

## Key Takeaways

### Compilation Pipeline
1. **Parse** — Template → AST (tokenizer → AST builder → validation)
2. **Transform** — AST optimization (hoisting, patch flags, flattening, blocks)
3. **Generate** — AST → render function (module mode or function mode)

### Parse
4. AST nodes have 14 type constants (0-13)
5. Vue parser desugars shorthand (`:` → `v-bind`, `@` → `v-on`)
6. `compile()` API bisa digunakan programmatic

### Transform
7. **Static hoisting** — node statis dibuat sekali, di-reuse
8. **Patch flags** — bitmask menandai apa yang berubah (TEXT=1, CLASS=2, STYLE=4, PROPS=8)
9. **Tree flattening** — flat array untuk efficient diffing
10. **Block tree** — dynamic nodes dikumpulkan ke blocks

### Generate
11. **Module mode** — ES imports, tree-shakeable, recommended
12. **Function mode** — runtime compilation, larger bundle
13. **Helpers** — `openBlock`, `createBlock`, `toDisplayString`, dll

### Runtime
14. Templates adalah **declarative** — tidak imperative
15. `{{ }}` hanya untuk **expressions**, bukan statements
16. `v-bind` menghubungkan **attribute DOM** ke **reactive data**
17. Boolean attributes di-handle otomatis oleh Vue
18. Template scope terbatas pada **component scope**
