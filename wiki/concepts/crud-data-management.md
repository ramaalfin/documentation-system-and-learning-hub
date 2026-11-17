---
title: "CRUD Data Management — Ringkasan"
type: concept
created: 2026-10-08
updated: 2026-11-08
tags: [vue, crud, data-management, table, modal, options-api, composition-api, routing, pinia, axios]
sources:
  - https://vuejs.org/guide/scaling-up/routing.html
  - https://vuejs.org/api/options-state
  - https://vuejs.org/api/options-composition
  - https://vuejs.org/guide/essentials/component-basics.html
related:
  - "cases/crud/index.md"
  - "cases/crud/item-index.md"
  - "cases/crud/item-add.md"
  - "cases/crud/item-edit.md"
  - "cases/crud/item-detail.md"
  - "cases/crud/item-delete.md"
  - "cases/crud/pinia-store.md"
  - "options-api-vs-composition.md"
  - "composition-api.md"
  - "reactivity-fundamentals.md"
  - "lifecycle-hooks.md"
  - "data-fetching-patterns.md"
  - "component-events.md"
  - "props.md"
  - "teleport-dynamic-components.md"
  - "pinia-state-management.md"
  - "axios-interceptors.md"
  - "../learning/askvue-vue-roadmap.md"
status: active
priority: high
roadmap-order: 50
roadmap-topic: crud-ui
---

# CRUD Data Management — Ringkasan

Implementasi detail CRUD lengkap (tabel index, tambah, edit, detail, hapus via modal) telah dipindah ke folder kasus:

[[cases/crud/index.md]]

Berikut adalah gambaran singkat setiap file kasus di `wiki/concepts/cases/crud/`:

| File                          | Isi                                                                                                       |
| ----------------------------- | --------------------------------------------------------------------------------------------------------- |
| [[cases/crud/index.md]]       | Overview, data model & API service (fetch native), routing, cross-reference ke 13 konsep terkait, pitfall |
| [[cases/crud/item-index.md]]  | Halaman utama — tabel data + kontrol modal visibility (Options API & Composition API)                     |
| [[cases/crud/item-add.md]]    | Modal Tambah data (form baru)                                                                             |
| [[cases/crud/item-edit.md]]   | Modal Edit data (form ubah, fetch detail saat dibuka)                                                     |
| [[cases/crud/item-detail.md]] | Modal Detail data (lihat read-only)                                                                       |
| [[cases/crud/item-delete.md]] | Modal Konfirmasi Hapus                                                                                    |
| [[cases/crud/pinia-store.md]] | Pinia store — state global untuk data yang dibuka banyak komponen                                         |

Setiap file kasus menyediakan kode lengkap dalam **dua gaya API berdampingan**: Options API dan Composition API (`<script setup>`).

Semua operasi CRUD menggunakan **modal/popup** (via `<teleport to="body">`) supaya pengguna tidak keluar dari halaman index saat menambah, mengubah, melihat detail, atau konfirmasi hapus.

Jika ingin halaman terpisah (bukan modal), tambahkan route untuk `/items/create`, `/items/:id/edit`, dan `/items/:id/detail`, lalu gunakan pola yang sama di tiap halaman.
