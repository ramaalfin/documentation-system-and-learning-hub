---
title: "AskVue — Dokumentasi Belajar CRUD Team (Referensi bht-pms-ai)"
type: learning
created: 2026-12-21
updated: 2026-12-21
tags: [vue, nuxt, crud, team, pinia, axios, tailwind, roadmap, askvue, learning-path, mastery]
status: active
priority: high
related:
  - askvue-vue-roadmap.md
  - askvue-progress.md
  - ../projects/askvue.md
  - ../concepts/pinia-state-management.md
  - ../concepts/data-fetching-patterns.md
  - ../concepts/forms-validation.md
roadmap-order: [54, 55, 43, 44, 45, 46, 56, 57, 63, 8, 39, 49, 50, 51]
---

# AskVue — Dokumentasi Belajar CRUD Team (Referensi bht-pms-ai)

Dokumentasi ini berisi **penjelasan per baris kode** dan **Code Walkthrough / Code Tracing** untuk fitur CRUD Team dari project `bht-pms-ai` (kontribusi `ramaalfin7`). Setiap snippet code diikuti oleh penjelasan detail fungsi setiap baris. Selain itu, terdapat **Data Flow** yang menelusuri perjalanan data dari input user hingga output akhir di layar.

> **Sumber:** `bangunindo/bht-pms-ai` → `src/frontend_nuxt4/app/` → fitur `planning/team` (commit `31ce4d67` dan terkait)  
> **Roadmap AskVue:** Cocok dengan `askvue-vue-roadmap.md` (Nuxt 4, Pinia, Axios, Tailwind, Composition API)

---

## 1. Pendahuluan

### 1.1 Mengapa CRUD Team Dipilih sebagai Referensi AskVue?

Fitur CRUD Team di `bht-pms-ai` dipilih karena **semua pilar teknis yang dibutuhkan AskVue sudah terpenuhi**:

| Pilar Roadmap AskVue | Spesifikasi AskVue | Implementasi bht-pms-ai Team CRUD | Status |
|----------------------|-------------------|-----------------------------------|--------|
| Framework | Nuxt 4 + Vue 3 Composition API | Nuxt 4.5.1 + `<script setup lang="ts">` | ✅ Sama |
| State Management | Pinia (#54, #55) | `defineStore('planning/team', () => {...})` | ✅ Sama |
| HTTP Client | Axios (#46) | `apiGetData`, `apiPostData` via `~/helpers` | ✅ Sama |
| Styling | Tailwind CSS (#63) | Tailwind 3.4.19 | ✅ Sama |
| Routing | Vue Router (#56), Nuxt Routing (#57) | `team.vue`, `team_member/[id].vue` | ✅ Sama |
| Forms Handling | Vee-Validate (#51), input binding (#8, 39) | Custom form composable + `v-model` | ✅ Sama |
| API Calls | REST (#44), fetch (#45) | Python FastAPI `/v1/team/*` | ✅ Sama |
| Rendering Lists | `v-for` (#25), rendering-lists (#4) | `AppTable` + server-side pagination | ✅ Sama |

### 1.2 Cakupan Dokumentasi

Dokumentasi ini mencakup:

1. **Struktur Berkas** — semua file yang terlibat dalam CRUD Team.
2. **Detail Kode per Snippet** — penjelasan tiap baris kode untuk setiap file.
3. **Composable CRUD Generik** — `useCrud`, `useSimpleForm`, `useFormDialog`, `useBTableData` dengan penjelasan per baris.
4. **Data Flow Lengkap** — alur data Read → Create → Update → Delete dari input user hingga output layar.
5. **Code Walkthrough / Code Tracing** — penelusuran baris demi baris untuk operasi CREATE.
6. **Checklist Latihan Praktis** — daftar task untuk mempercepat mastery Vue.

---

## 2. Struktur Berkas CRUD Team

Semua berkas berada di `src/frontend_nuxt4/app/`:

```
api/
  team.api.ts                      ← Service layer: semua endpoint REST team
components/
  Planning/
    Team/
      Table.vue                    ← Tabel daftar team (Read)
      Form.vue                     ← Form create/edit team (Create/Update)
      AddSiteModal.vue             ← Modal tambah site ke team (Create relasi)
constants/
  planning/
    team.constant.ts               ← Konfigurasi kolom tabel, filter, sortable
stores/
  planning/
    team.store.ts                  ← Pinia store: state + aksi CRUD
types/
  planning/
    team.d.ts                      ← TypeScript types: ITeamItem, payload, params
pages/
  admin_planning/
    team.vue                       ← Halaman daftar team
    team_member/
      [id].vue                     ← Halaman detail member team
composables/                       ← Composable generik (reusable)
  useCrud.ts
  useSimpleForm.ts
  useFormDialog.ts
  useBTableData.ts
```

---

## 3. Detail Kode per Snippet (dengan Penjelasan Tiap Baris)

### 3.1 `stores/planning/team.store.ts` — Pinia Store

#### Snippet 1: Import dan definisi store

```ts
import teamApi from '~/api/team.api'
import teamConstant from '~/constants/planning/team.constant'

export const useTeamStore = defineStore('planning/team', () => {
```

**Penjelasan baris demi baris:**
- `import teamApi from '~/api/team.api'` — Mengimpor fungsi-fungsi API (get_team_list, create_team, update_team, delete_team) dari layer service. Store tidak langsung menulis URL atau axios, melainkan memanggil fungsi di sini.
- `import teamConstant from '~/constants/planning/team.constant'` — Mengimpor konfigurasi tabel (kolom, sortable, serverSide, filters) agar tabel dapat dikonfigurasi secara terpusat.
- `defineStore('planning/team', () => {)` — Mendefinisikan Pinia store dengan syntax **functional store** (Pinia 2.x/4.x). Nama store adalah `'planning/team'`. Menggunakan Composition API style dengan `ref`, `computed`, `reactive` di dalamnya.

---

#### Snippet 2: State READ (tabel server-side)

```ts
  const tableProps = computed(() => teamConstant.table)
  const readData = reactive(
    useBTableData<ITeamItem>(teamConstant.table, teamApi.get_team_list),
  )
```

**Penjelasan baris demi baris:**
- `tableProps` — Computed property yang mengubah objek constant tabel menjadi reactive. Setiap kali `teamConstant.table` berubah, nilai ini akan terupdate secara otomatis.
- `readData` — Reactive object yang berisi hasil dari composable `useBTableData`. Berisi state tabel: `items` (data team), `totalRecords`, `filteredRecords`, `loading`, `tableFilters`, dan fungsi `getData()`.
- `useBTableData<ITeamItem>(...)` — Composable generik untuk tabel server-side. Parameter pertama adalah konfigurasi kolom dari constant, parameter kedua adalah fungsi API `get_team_list` untuk mengambil data dari backend.

---

#### Snippet 3: State modal form (Create/Update)

```ts
  const showFormModal = ref(false)
  const actionType = ref<'create' | 'update'>('create')
  const modalTitle = computed(() =>
    actionType.value === 'create' ? 'Add Team' : 'Edit Team',
  )
```

**Penjelasan baris demi baris:**
- `showFormModal` — Ref boolean. `true` = modal form terbuka, `false` = tertutup. Digunakan dengan `v-model` di halaman `team.vue`.
- `actionType` — Ref yang menyimpan mode form: `'create'` (menambah team baru) atau `'update'` (mengedit team yang sudah ada). Default nilai adalah `'create'`.
- `modalTitle` — Computed property yang mengubah teks judul modal berdasarkan `actionType`. Jika create → "Add Team", jika update → "Edit Team". Judul ini ditampilkan di halaman `team.vue` melalui interpolation `{{ teamStore.modalTitle }}`.

---

#### Snippet 4: Fungsi refresh

```ts
  function refresh() {
    readData.getData(readData.tableFilters)
  }
```

**Penjelasan baris demi baris:**
- `refresh()` — Memanggil `readData.getData()` dengan filter saat ini (`readData.tableFilters`). Digunakan setelah operasi Create, Update, atau Delete berhasil agar tabel menampilkan data terbaru dari backend.

---

#### Snippet 5: State CREATE dan UPDATE (form)

```ts
  const createData = reactive(
    useSimpleForm<ICreateTeamPayload>(teamApi.create_team, () => {
      refresh()
      showFormModal.value = false
    }),
  )
  const updateData = reactive(
    useSimpleForm<IUpdateTeamPayload>(teamApi.update_team, () => {
      refresh()
      showFormModal.value = false
    }),
  )
```

**Penjelasan baris demi baris:**
- `createData` — Reactive object dari `useSimpleForm`. Berisi `formData`, `loadingSubmit`, dan fungsi `submit()`. Digunakan saat menambah team baru. Callback setelah submit berhasil: panggil `refresh()` lalu tutup modal (`showFormModal.value = false`).
- `updateData` — Sama seperti `createData` tapi untuk mengedit team. Menggunakan `teamApi.update_team` sebagai API-nya. Callback setelah submit: `refresh()` dan tutup modal.
- Kedua-duanya menggunakan `useSimpleForm` composable yang mengelola state form dan proses submit secara terpisah.

---

#### Snippet 6: State DELETE

```ts
  const deleteData = reactive(
    useFormDialog<IDeleteTeamParams>(
      teamApi.delete_team,
      refresh,
    ),
  )
```

**Penjelasan baris demi baris:**
- `deleteData` — Reactive object dari `useFormDialog`. Berisi `showDialog`, `confirmDialog`, `loadingSubmit`, `formData`, dan fungsi `submit()`. Digunakan untuk konfirmasi hapus team. Callback setelah submit: panggil `refresh()`.

---

#### Snippet 7: Fungsi membuka modal create

```ts
  function openCreateModal() {
    actionType.value = 'create'
    createData.formData = { kontraktor_id: 0, name: '' }
    showFormModal.value = true
  }
```

**Penjelasan baris demi baris:**
- `actionType.value = 'create'` — Mengatur mode form menjadi create agar form tahu akan melakukan operasi create bukan update.
- `createData.formData = { kontraktor_id: 0, name: '' }` — Mereset form data ke nilai kosong (kosongkan nama dan pilih kontraktor default 0) agar tidak ada sisa data dari form sebelumnya.
- `showFormModal.value = true` — Membuka modal form di halaman `team.vue` melalui `v-model`.

---

#### Snippet 8: Fungsi membuka modal update

```ts
  function openUpdateModal(row: ITeamItem) {
    actionType.value = 'update'
    updateData.formData = {
      team_id: row.id,
      kontraktor_id: row.kontraktor_id,
      name: row.name,
    }
    showFormModal.value = true
  }
```

**Penjelasan baris demi baris:**
- `actionType.value = 'update'` — Mengatur mode form menjadi update.
- `updateData.formData = { ... }` — Mengisi form dengan data team yang akan diedit (dari parameter `row` yang diterima dari tabel).
- `showFormModal.value = true` — Membuka modal form dengan data yang sudah diisi (pre-filled).

---

#### Snippet 9: Fungsi konfirmasi delete

```ts
  function confirmDelete(row: ITeamItem) {
    deleteData.formData = { team_id: row.id }
    deleteData.openConfirmDialog()
  }
```

**Penjelasan baris demi baris:**
- `deleteData.formData = { team_id: row.id }` — Menyimpan ID team yang akan dihapus ke dalam form data delete, lalu dikirim ke backend saat konfirmasi.
- `deleteData.openConfirmDialog()` — Membuka dialog konfirmasi hapus (`AppConfirmDialog`) agar user menolak atau setuju sebelum data dihapus.

---

#### Snippet 10: Fungsi tutup modal form

```ts
  function closeFormModal() {
    showFormModal.value = false
  }
```

**Penjelasan baris demi baris:**
- Menutup modal form dengan mengatur `showFormModal` menjadi `false`. Digunakan saat user klik tombol "Cancel" di form.

---

#### Snippet 11: State manajemen site (relasi team-site)

```ts
  const showAddSiteModal = ref(false)
  const selectedTeamId = ref<number>(0)
  const selectedTeamName = ref('')
  const selectedKontraktorId = ref<number>(0)
```

**Penjelasan baris demi baris:**
- `showAddSiteModal` — Ref boolean untuk membuka/tutup modal tambah site ke team (`AddSiteModal.vue`).
- `selectedTeamId`, `selectedTeamName`, `selectedKontraktorId` — Menyimpan data team yang sedang dikelola site-nya. Digunakan saat menambah site ke team tertentu melalui `AddSiteModal.vue`.

---

#### Snippet 12: Fungsi buka modal tambah site

```ts
  function openAddSiteModal(row: ITeamItem) {
    selectedTeamId.value = row.id
    selectedTeamName.value = row.name
    selectedKontraktorId.value = row.kontraktor_id
    showAddSiteModal.value = true
  }
```

**Penjelasan baris demi baris:**
- Menyimpan data team yang dipilih (dari parameter `row`) ke state site, lalu membuka modal `AddSiteModal` dengan `showAddSiteModal.value = true`.

---

#### Snippet 13: Return store

```ts
  return {
    tableProps,
    readData,
    showFormModal,
    actionType,
    modalTitle,
    createData,
    updateData,
    deleteData,
    openCreateModal,
    openUpdateModal,
    confirmDelete,
    closeFormModal,
    showAddSiteModal,
    selectedTeamId,
    selectedTeamName,
    selectedKontraktorId,
    openAddSiteModal,
    closeAddSiteModal,
  }
})
```

**Penjelasan baris demi baris:**
- Semua state dan fungsi di atas di-return agar dapat digunakan oleh komponen lain (halaman, tabel, form, modal) melalui `useTeamStore()`. Tanpa return ini, state dan fungsi tidak bisa diakses dari luar store.

---

### 3.2 `api/team.api.ts` — API Service Layer

#### Snippet 1: Import dan base path

```ts
import {
  apiBase,
  apiGetData,
  apiPostData,
  apiDeleteData,
  CustomURLParameter,
} from '~/helpers'

const pythonPath = '/v1/team'
```

**Penjelasan baris demi baris:**
- `apiBase` — Base URL untuk API (dari environment variable, biasanya `API_BASE_URL`).
- `apiGetData`, `apiPostData`, `apiDeleteData` — Wrapper fungsi axios untuk method HTTP GET, POST, DELETE. Digunakan agar semua panggilan API konsisten dan bisa ditangani error secara terpusat.
- `CustomURLParameter` — Helper untuk membangun query string dengan parameter filter (limit, offset, keyword, order, order_type) secara otomatis.
- `const pythonPath = '/v1/team'` — Path prefix untuk semua endpoint team. Semua endpoint akan diawali dengan `/v1/team`.

---

#### Snippet 2: Fungsi get_team_list (READ)

```ts
export default {
  get_team_list: async (params: Partial<ITeamListParams>) => {
    const url = new CustomURLParameter(`${pythonPath}/get_team_list?`)
    url.generateParameterByObj({
      limit: params.limit,
      offset: params.offset,
      keyword: params.keyword,
      order: params.order,
      order_type: params.order_type,
    })
    return apiGetData<ITeamListResponse>(url, undefined, apiBase)
  },
```

**Penjelasan baris demi baris:**
- `get_team_list` — Fungsi async untuk mengambil daftar team dari backend.
- `params: Partial<ITeamListParams>` — Parameter input yang berisi limit, offset, keyword, order, order_type (semua optional karena `Partial`).
- `new CustomURLParameter(`${pythonPath}/get_team_list?`)` — Membuat objek URL dengan base path `/v1/team/get_team_list?`.
- `url.generateParameterByObj({...})` — Menambahkan parameter query ke URL: `limit`, `offset`, `keyword`, `order`, `order_type`.
- `apiGetData<ITeamListResponse>(url, undefined, apiBase)` — Mengirim GET request ke backend. Response bertipe `ITeamListResponse`. Parameter `undefined` adalah untuk header (tidak digunakan di sini).

---

#### Snippet 3: Fungsi create_team (CREATE)

```ts
  create_team: async (payload: ICreateTeamPayload) =>
    apiPostData<IResponseAPI>(
      `${pythonPath}/create_team`,
      payload,
      undefined,
      apiBase,
    ),
```

**Penjelasan baris demi baris:**
- `create_team` — Fungsi async untuk menambah team baru.
- `payload: ICreateTeamPayload` — Data yang akan dikirim, berisi `kontraktor_id` dan `name`.
- `apiPostData<IResponseAPI>(...)` — Mengirim POST request ke endpoint `/v1/team/create_team` dengan payload sebagai body request.
- `undefined` — Parameter untuk query string (tidak digunakan pada POST ini).
- `apiBase` — Base URL API.

---

#### Snippet 4: Fungsi update_team (UPDATE)

```ts
  update_team: async (payload: IUpdateTeamPayload) =>
    apiPostData<IResponseAPI>(
      `${pythonPath}/update_team`,
      payload,
      undefined,
      apiBase,
    ),
```

**Penjelasan baris demi baris:**
- `update_team` — Fungsi async untuk memperbarui team yang sudah ada.
- `payload: IUpdateTeamPayload` — Data yang akan dikirim, berisi `team_id`, `kontraktor_id`, dan `name`.
- Mengirim POST request ke endpoint `/v1/team/update_team` dengan payload sebagai body request.

---

#### Snippet 5: Fungsi delete_team (DELETE)

```ts
  delete_team: async (params: IDeleteTeamParams) => {
    const url = new CustomURLParameter(`${pythonPath}/delete_team?`)
    url.generateParameterByObj({ team_id: params.team_id })
    return apiGetData<IResponseAPI>(url, undefined, apiBase)
  },
```

**Penjelasan baris demi baris:**
- `delete_team` — Fungsi async untuk menghapus team.
- `params: IDeleteTeamParams` — Parameter yang berisi `team_id`.
- `new CustomURLParameter(`${pythonPath}/delete_team?`)` — Membuat objek URL dengan base path `/v1/team/delete_team?`.
- `url.generateParameterByObj({ team_id: params.team_id })` — Menambahkan query parameter `team_id` ke URL.
- `apiGetData<IResponseAPI>(url, undefined, apiBase)` — Mengirim GET request ke backend untuk menghapus team berdasarkan `team_id`.

---

#### Snippet 6: Fungsi relasi site dan member

```ts
  create_team_site: async (payload: ICreateTeamSitePayload) =>
    apiPostData<IResponseAPI>(
      `${pythonPath}/create_team_site`,
      payload,
      undefined,
      apiBase,
    ),

  team_member_add: async (payload: ITeamMemberAddPayload) =>
    apiPostData<IResponseAPI>(
      `${pythonPath}/team_member_add`,
      payload,
      undefined,
      apiBase,
    ),

  team_member_edit: async (payload: ITeamMemberEditPayload) =>
    apiPostData<IResponseAPI>(
      `${pythonPath}/team_member_edit`,
      payload,
      undefined,
      apiBase,
    ),

  team_member_delete: async (payload: ITeamMemberDeletePayload) =>
    apiPostData<IResponseAPI>(
      `${pythonPath}/team_member_delete`,
      payload,
      undefined,
      apiBase,
    ),
```

**Penjelasan baris demi baris:**
- `create_team_site` — Menambah site ke team (relasi many-to-many antara team dan site).
- `team_member_add` — Menambah member baru ke dalam team.
- `team_member_edit` — Mengedit data member yang sudah ada dalam team.
- `team_member_delete` — Menghapus member dari team.
- Semua menggunakan `apiPostData` dengan endpoint yang berbeda-beda di backend Python FastAPI.

---

### 3.3 `constants/planning/team.constant.ts` — Konfigurasi Tabel

#### Snippet: Konfigurasi tabel team

```ts
export default {
  table: {
    columns: [
      { key: 'no', indexData: 'no', title: 'No', width: '7%' },
      { key: 'name', indexData: 'name', title: 'Team Name', sortable: true },
      {
        key: 'kontraktor_name',
        indexData: 'kontraktor_name',
        title: 'Kontraktor',
        sortable: true,
      },
      {
        key: 'date_created',
        indexData: 'date_created',
        title: 'Date Created',
        sortable: true,
      },
    ],
    headerStyled: { default: 'text-center' },
    bodyStyled: {
      no: 'text-center',
      name: 'text-center',
      kontraktor_name: 'text-center',
      date_created: 'text-center',
      action: 'text-center',
    },
    striped: true,
    serverSide: true,
    useAction: true,
    filters: { limit: 10, page: 1, search: '', sort: [] },
  },
  // ... teamSiteTable untuk relasi site
}
```

**Penjelasan baris demi baris:**
- `columns` — Array konfigurasi kolom tabel. Tiap kolom memiliki:
  - `key` — Identifier unik untuk kolom.
  - `indexData` — Nama field dari data API yang ditampilkan di kolom ini.
  - `title` — Judul kolom yang ditampilkan di header tabel.
  - `width` — Lebar kolom (opsional, contoh `'7%'` untuk kolom No).
  - `sortable` — Boolean, apakah kolom dapat diurutkan (sortable) atau tidak.
- `headerStyled` — Styling CSS untuk header tabel (default: `text-center`).
- `bodyStyled` — Styling CSS untuk isi sel tabel per kolom (semua `text-center`).
- `striped: true` — Tabel dengan baris bergantian warna (zebra striping).
- `serverSide: true` — Pagination, search, dan sorting diproses di backend, bukan di frontend. Ini penting untuk performa saat data besar.
- `useAction: true` — Menampilkan kolom aksi (Edit, Delete, dll.) di akhir setiap baris tabel.
- `filters` — State filter awal: `limit=10` (data per halaman), `page=1` (halaman pertama), `search=''` (kosong), `sort=[]` (belum ada pengurutan).

---

### 3.4 `pages/admin_planning/team.vue` — Halaman Daftar Team

#### Snippet: Template halaman

```vue
<template>
  <div>
    <AppPageHeader title="Admin Team" />

    <section class="legacy-white-box">
      <div class="flex justify-between items-center mb-4">
        <h3 class="legacy-box-title">Data Site</h3>
        <b-button size="sm" color="success" @click="teamStore.openCreateModal()">
          <i class="fa fa-plus mr-2" /> Add Team
        </b-button>
      </div>
      <PlanningTeamTable />
    </section>

    <b-modal v-model="teamStore.showFormModal" size="md">
      <div class="border-b px-4 py-3 text-lg font-medium">
        {{ teamStore.modalTitle }}
      </div>
      <PlanningTeamForm />
    </b-modal>

    <PlanningTeamAddSiteModal />
  </div>
</template>

<script setup lang="ts">
useHead({ title: 'PMT Smart AI - Team' })
const teamStore = useTeamStore()
</script>
```

**Penjelasan baris demi baris:**
- `<AppPageHeader title="Admin Team" />` — Komponen header halaman dengan judul "Admin Team".
- `<section class="legacy-white-box">` — Kontainer halaman dengan styling kotak putih.
- `<div class="flex justify-between items-center mb-4">` — Baris toolbar dengan judul di kiri dan tombol aksi di kanan.
- `<h3 class="legacy-box-title">Data Site</h3>` — Judul section.
- `<b-button size="sm" color="success" @click="teamStore.openCreateModal()">` — Tombol "Add Team" berwarna hijau (success). Saat diklik, memanggil `teamStore.openCreateModal()` untuk membuka modal form create.
- `<i class="fa fa-plus mr-2" />` — Icon plus dari FontAwesome di sebelah kiri teks tombol.
- `Add Team` — Teks tombol.
- `<PlanningTeamTable />` — Komponen tabel yang menampilkan daftar team (Read).
- `<b-modal v-model="teamStore.showFormModal" size="md">` — Modal form yang terbuka/tertutup berdasarkan state `showFormModal` dari store. Ukuran medium (`md`).
- `<div class="border-b px-4 py-3 text-lg font-medium">` — Header modal dengan border bawah.
- `{{ teamStore.modalTitle }}` — Judul modal berubah otomatis ("Add Team" atau "Edit Team") berdasarkan state `actionType` di store.
- `<PlanningTeamForm />` — Komponen form di dalam modal (Create/Update).
- `<PlanningTeamAddSiteModal />` — Komponen modal tambah site ke team (relasi).
- `useHead({ title: 'PMT Smart AI - Team' })` — Mengatur judul browser tab / SEO title.
- `const teamStore = useTeamStore()` — Mengambil instance Pinia store untuk digunakan di template dan script.

---

### 3.5 `components/Planning/Team/Table.vue` — Komponen Tabel

#### Snippet: Template tabel

```vue
<template>
  <AppTable
    :table-props="teamStore.tableProps"
    :datas="teamStore.readData.tableData.items"
    :total-records="teamStore.readData.tableData.totalRecords"
    :loading="teamStore.readData.tableData.loading"
    @update:filters="teamStore.readData.getData">
    <template #col.action="{ data }">
      <div class="flex justify-center gap-2">
        <b-button size="sm" color="info" @click="openMemberList(data)">
          Member List
        </b-button>
        <b-button size="sm" color="success" @click="teamStore.openAddSiteModal(data)">
          Add Site
        </b-button>
        <b-button size="sm" color="primary" variant="flat" @click="teamStore.openUpdateModal(data)">
          <i class="fa-solid fa-pen-to-square"></i>
        </b-button>
        <b-button size="sm" color="error" variant="flat" @click="teamStore.confirmDelete(data)">
          <i class="fa-solid fa-trash"></i>
        </b-button>
      </div>
    </template>
  </AppTable>

  <AppConfirmDialog
    :model-value="teamStore.deleteData.confirmDialog"
    title="Delete Team"
    message="Hapus Team dari daftar?"
    :loading="teamStore.deleteData.loadingSubmit"
    @update:model-value="(value) => { if (!value) teamStore.deleteData.closeConfirmDialog() }"
    @confirm="teamStore.deleteData.submit" />
</template>

<script setup lang="ts">
const teamStore = useTeamStore()

function openMemberList(row: ITeamItem) {
  navigateTo(`/admin_planning/team_member/${row.id}`)
}

onMounted(() => {
  teamStore.readData.getData({ limit: 10, page: 1, search: '', sort: [] })
})
</script>
```

**Penjelasan baris demi baris:**
- `<AppTable>` — Komponen tabel generik (server-side) yang digunakan untuk menampilkan daftar team.
- `:table-props="teamStore.tableProps"` — Menerima konfigurasi kolom dari store (dari `team.constant.ts`). Berisi daftar kolom, sortable, serverSide, filters, dll.
- `:datas="teamStore.readData.tableData.items"` — Menerima array data team dari state tabel. Digunakan untuk merender setiap baris data.
- `:total-records="teamStore.readData.tableData.totalRecords"` — Menerima total jumlah data untuk pagination (berapa halaman total).
- `:loading="teamStore.readData.tableData.loading"` — Menampilkan loading state (spinner) saat data sedang di-fetch dari backend.
- `@update:filters="teamStore.readData.getData"` — Event yang dipicu saat user ganti halaman, mencari, atau mengurutkan. Memanggil `getData()` untuk memuat ulang data dengan filter baru.
- `<template #col.action="{ data }">` — Slot Vue untuk kolom aksi di setiap baris. `data` adalah objek team dari baris tersebut (berisi id, name, kontraktor_name, date_created, dll.).
- `<div class="flex justify-center gap-2">` — Kontainer tombol aksi yang diatur di tengah dengan jarak 2 unit antar tombol.
- `<b-button size="sm" color="info" @click="openMemberList(data)">Member List</b-button>` — Tombol info untuk melihat daftar member dalam team. Memanggil `openMemberList(data)`.
- `<b-button size="sm" color="success" @click="teamStore.openAddSiteModal(data)">Add Site</b-button>` — Tombol sukses untuk menambah site ke team. Memanggil `teamStore.openAddSiteModal(data)`.
- `<b-button size="sm" color="primary" variant="flat" @click="teamStore.openUpdateModal(data)">` — Tombol primary (biru) dengan style flat untuk edit team. Memanggil `teamStore.openUpdateModal(data)`.
- `<i class="fa-solid fa-pen-to-square"></i>` — Icon pensil dari FontAwesome di dalam tombol edit.
- `<b-button size="sm" color="error" variant="flat" @click="teamStore.confirmDelete(data)">` — Tombol error (merah) dengan style flat untuk hapus team. Memanggil `teamStore.confirmDelete(data)`.
- `<i class="fa-solid fa-trash"></i>` — Icon tong sampah dari FontAwesome di dalam tombol hapus.
- `<AppConfirmDialog>` — Dialog konfirmasi sebelum hapus data.
- `:model-value="teamStore.deleteData.confirmDialog"` — Mengatur apakah dialog terbuka berdasarkan state `confirmDialog` dari store.
- `title="Delete Team"` — Judul dialog konfirmasi.
- `message="Hapus Team dari daftar?"` — Pesan konfirmasi yang ditampilkan ke user.
- `:loading="teamStore.deleteData.loadingSubmit"` — Menampilkan loading state di tombol konfirmasi saat proses hapus berlangsung.
- `@update:model-value="(value) => { if (!value) teamStore.deleteData.closeConfirmDialog() }"` — Event saat dialog ditutup. Jika user menutup tanpa konfirmasi (`!value`), panggil `closeConfirmDialog()`.
- `@confirm="teamStore.deleteData.submit"` — Event saat user klik tombol konfirmasi hapus. Memanggil `submit()` dari `useFormDialog`.
- `const teamStore = useTeamStore()` — Mengambil instance store di script setup.
- `function openMemberList(row: ITeamItem)` — Fungsi untuk navigasi ke halaman detail member team.
- `navigateTo(`/admin_planning/team_member/${row.id}`)` — Navigasi Nuxt ke halaman detail member dengan ID team sebagai parameter URL.
- `onMounted(() => { ... })` — Hook lifecycle Vue yang dipanggil saat komponen pertama kali dipasang ke DOM.
- `teamStore.readData.getData({ limit: 10, page: 1, search: '', sort: [] })` — Memuat data awal saat halaman dibuka.

---

### 3.6 `components/Planning/Team/Form.vue` — Form Create/Edit

#### Snippet: Template form

```vue
<template>
  <form @submit.prevent="onSubmit">
    <div class="p-4">
      <AppSelectKontraktor
        v-model="form.kontraktor_id"
        label="Kontraktor *"
        :include-all="false"
        required />
      <AppInputText
        v-model="form.name"
        label="Team Name *"
        placeholder="Enter team name"
        required />
    </div>
    <div class="flex justify-end gap-2 border-t px-4 py-3">
      <b-button
        type="button"
        color="secondary"
        variant="outline"
        @click="teamStore.closeFormModal()">
        Cancel
      </b-button>
      <b-button type="submit" color="info" :disabled="loading">
        {{ loading ? 'Saving…' : 'Save' }}
      </b-button>
    </div>
  </form>
</template>
```

**Penjelasan baris demi baris:**
- `<form @submit.prevent="onSubmit">` — Form dengan event submit. `.prevent` mencegah halaman reload (default behavior form) saat submit. Memanggil fungsi `onSubmit()`.
- `<div class="p-4">` — Kontainer form dengan padding 4 unit.
- `<AppSelectKontraktor v-model="form.kontraktor_id" label="Kontraktor *" :include-all="false" required />` — Komponen select custom untuk memilih kontraktor. `v-model` membuat two-way binding antara input dan `form.kontraktor_id`. `label="Kontraktor *"` menampilkan label. `:include-all="false"` menyembunyikan opsi "All". `required` menandai field wajib diisi.
- `<AppInputText v-model="form.name" label="Team Name *" placeholder="Enter team name" required />` — Komponen input teks untuk nama team. `v-model` membuat two-way binding dengan `form.name`. Placeholder memberikan petunjuk input. `required` menandai field wajib.
- `<div class="flex justify-end gap-2 border-t px-4 py-3">` — Footer form dengan tombol di kanan (`justify-end`), jarak antar tombol 2 unit, border atas, padding horizontal dan vertikal.
- `<b-button type="button" color="secondary" variant="outline" @click="teamStore.closeFormModal()">Cancel</b-button>` — Tombol batal berwarna secondary dengan style outline. Saat diklik, memanggil `teamStore.closeFormModal()` untuk menutup modal.
- `<b-button type="submit" color="info" :disabled="loading">` — Tombol submit berwarna info (biru). `:disabled="loading"` mencegah double submit saat proses berlangsung (loading = true).
- `{{ loading ? 'Saving…' : 'Save' }}` — Teks tombol berubah secara dinamis: "Saving…" saat loading, "Save" saat tidak loading.

#### Snippet: Script form

```vue
<script setup lang="ts">
const teamStore = useTeamStore()
const isCreate = computed(() => teamStore.actionType === 'create')
const form = computed(() =>
  isCreate.value
    ? teamStore.createData.formData
    : teamStore.updateData.formData,
)
const loading = computed(() =>
  isCreate.value
    ? teamStore.createData.loadingSubmit
    : teamStore.updateData.loadingSubmit,
)

async function onSubmit() {
  if (!form.value.name || !form.value.kontraktor_id) return
  if (isCreate.value) await teamStore.createData.submit()
  else await teamStore.updateData.submit()
}
</script>
```

**Penjelasan baris demi baris:**
- `const teamStore = useTeamStore()` — Mengambil instance Pinia store.
- `const isCreate = computed(() => teamStore.actionType === 'create')` — Computed property. Mengembalikan `true` jika mode form adalah create, `false` jika update. Digunakan untuk memilih form data mana yang akan digunakan.
- `const form = computed(() => isCreate.value ? teamStore.createData.formData : teamStore.updateData.formData)` — Computed property yang memilih form data mana yang dipakai: `createData.formData` (untuk create) atau `updateData.formData` (untuk update). Digunakan sebagai `v-model` target di template.
- `const loading = computed(() => isCreate.value ? teamStore.createData.loadingSubmit : teamStore.updateData.loadingSubmit)` — Computed property yang memilih loading state mana yang dipakai untuk tombol submit.
- `async function onSubmit()` — Fungsi async yang dieksekusi saat form disubmit.
- `if (!form.value.name || !form.value.kontraktor_id) return` — Validasi sederhana: jika nama atau kontraktor kosong, henti eksekusi (tidak lanjut ke submit).
- `if (isCreate.value) await teamStore.createData.submit()` — Jika mode create, panggil fungsi `submit()` dari `createData` (useSimpleForm).
- `else await teamStore.updateData.submit()` — Jika mode update, panggil fungsi `submit()` dari `updateData` (useSimpleForm).

---

### 3.7 `components/Planning/Team/AddSiteModal.vue` — Modal Tambah Site

#### Snippet: Script modal site

```vue
<script setup lang="ts">
import teamApi from '~/api/team.api'

const teamStore = useTeamStore()

const selectedProjectPhaseIds = ref<Array<string | number>>([])
const selectedSiteIds = ref<Array<string | number>>([])
const siteList = ref<ITeamSiteItem[]>([])
const siteOptions = computed(() =>
  siteList.value.map((site) => ({
    label: `${site.site_name}`,
    value: site.site_id,
  })),
)
const loadingSites = ref(false)
const loadingSubmit = ref(false)
const sitesLoaded = ref(false)

async function loadSiteData() {
  if (sitesLoaded.value) return
  loadingSites.value = true
  try {
    const chosenSites = await teamApi.team_site_choosed(teamStore.selectedTeamId)
    const chosenIds = new Set((chosenSites || []).map((s) => s.site_id))

    const allSites: ITeamSiteItem[] = []
    let offset = 0
    const limit = 100
    let hasMore = true

    while (hasMore) {
      const resp = await teamApi.get_team_site_list({ limit, offset })
      const page = resp.data || []
      allSites.push(...page)

      const foundAll = [...chosenIds].every((id) => allSites.some((s) => s.site_id === id))
      if (foundAll || page.length < limit) {
        hasMore = false
      } else {
        offset += limit
      }
    }

    selectedSiteIds.value = [...chosenIds]
    siteList.value = allSites
    sitesLoaded.value = true
  } finally {
    loadingSites.value = false
  }
}

async function onSubmit() {
  if (!selectedSiteIds.value.length) return

  loadingSubmit.value = true
  try {
    const ids = selectedSiteIds.value.map(Number)
    const userIds = siteList.value
      .filter((s) => ids.includes(s.site_id))
      .map((s) => s.user_id)
    const payload: ICreateTeamSitePayload = {
      team_id: teamStore.selectedTeamId,
      ...(ids.length === 1 ? { site_id: ids[0] } : { site_ids: ids }),
      ...(userIds.length === 1 ? { user_id: userIds[0] } : { user_ids: user_ids }),
    }
    console.log('create_team_site payload:', JSON.stringify(payload))
    await teamApi.create_team_site(payload)
    teamStore.closeAddSiteModal()
  } finally {
    loadingSubmit.value = false
  }
}

watch(
  () => teamStore.showAddSiteModal,
  (val) => {
    if (val) {
      selectedProjectPhaseIds.value = []
      selectedSiteIds.value = []
      sitesLoaded.value = false
      siteList.value = []
      loadSiteData()
    }
  },
)
</script>
```

**Penjelasan baris demi baris:**
- `import teamApi from '~/api/team.api'` — Mengimpor fungsi API team untuk memuat daftar site dan menyimpan relasi team-site.
- `const teamStore = useTeamStore()` — Mengambil instance store untuk mengakses `selectedTeamId` dan `showAddSiteModal`.
- `const selectedProjectPhaseIds = ref<Array<string | number>>([])` — Ref array untuk menyimpan ID project phase yang dipilih (kosong awalnya).
- `const selectedSiteIds = ref<Array<string | number>>([])` — Ref array untuk menyimpan ID site yang dipilih (kosong awalnya).
- `const siteList = ref<ITeamSiteItem[]>([])` — Ref array untuk menyimpan daftar semua site yang tersedia dari backend.
- `const siteOptions = computed(() => siteList.value.map((site) => ({ label: `${site.site_name}`, value: site.site_id })))` — Computed property yang mengubah `siteList` menjadi format opsi untuk komponen select (`{ label, value }`).
- `const loadingSites = ref(false)` — Ref boolean untuk state loading saat memuat data site.
- `const loadingSubmit = ref(false)` — Ref boolean untuk state loading saat submit form.
- `const sitesLoaded = ref(false)` — Ref boolean untuk menandai apakah data site sudah dimuat (hindari pemuatan berulang).
- `async function loadSiteData()` — Fungsi untuk memuat daftar site dan site yang sudah dipilih (chosen sites) dari backend.
- `if (sitesLoaded.value) return` — Jika data sudah dimuat, henti (hindari reload berulang).
- `loadingSites.value = true` — Set state loading menjadi true saat memulai memuat data.
- `const chosenSites = await teamApi.team_site_choosed(teamStore.selectedTeamId)` — Memanggil API untuk mengambil daftar site yang sudah terpilih untuk team ini.
- `const chosenIds = new Set((chosenSites || []).map((s) => s.site_id))` — Mengubah array chosen sites menjadi Set dari site_id untuk pencarian cepat.
- `const allSites: ITeamSiteItem[] = []` — Array untuk menampung semua site yang diambil dari backend (dengan pagination).
- `let offset = 0` — Offset awal untuk pagination.
- `const limit = 100` — Jumlah data per halaman saat memuat site.
- `let hasMore = true` — Flag untuk menandai apakah masih ada data yang perlu diambil.
- `while (hasMore) { ... }` — Loop untuk mengambil data site bertahap (pagination) sampai semua chosen site ditemukan atau tidak ada data lagi.
- `const resp = await teamApi.get_team_site_list({ limit, offset })` — Memanggil API untuk mengambil daftar site dengan limit dan offset.
- `const page = resp.data || []` — Mengambil data site dari response (atau array kosong jika null).
- `allSites.push(...page)` — Menambahkan data site dari halaman ini ke array semua site.
- `const foundAll = [...chosenIds].every((id) => allSites.some((s) => s.site_id === id))` — Memeriksa apakah semua chosen site sudah ditemukan dalam data yang diambil.
- `if (foundAll || page.length < limit) { hasMore = false }` — Jika semua chosen site ditemukan atau halaman terakhir (data kurang dari limit), henti loop.
- `else { offset += limit }` — Jika belum, tambah offset dan lanjut ke halaman berikutnya.
- `selectedSiteIds.value = [...chosenIds]` — Set site yang dipilih ke state.
- `siteList.value = allSites` — Set semua site ke state.
- `sitesLoaded.value = true` — Tandai data sudah dimuat.
- `} finally { loadingSites.value = false }` — Terakhir, matikan state loading (baik sukses atau error).
- `async function onSubmit()` — Fungsi async saat form disubmit.
- `if (!selectedSiteIds.value.length) return` — Validasi: jika tidak ada site yang dipilih, henti.
- `loadingSubmit.value = true` — Set loading true saat submit.
- `const ids = selectedSiteIds.value.map(Number)` — Mengubah array ID site dari string/number menjadi number.
- `const userIds = siteList.value.filter((s) => ids.includes(s.site_id)).map((s) => s.user_id)` — Mencari user_id dari site yang dipilih.
- `const payload: ICreateTeamSitePayload = { ... }` — Membuat payload untuk dikirim ke backend. Jika hanya 1 site, kirim `site_id` tunggal. Jika lebih, kirim `site_ids` array. Sama untuk `user_id` / `user_ids`.
- `console.log('create_team_site payload:', JSON.stringify(payload))` — Debug log payload yang akan dikirim.
- `await teamApi.create_team_site(payload)` — Mengirim payload ke backend untuk menyimpan relasi team-site.
- `teamStore.closeAddSiteModal()` — Menutup modal setelah sukses.
- `} finally { loadingSubmit.value = false }` — Matikan loading submit setelah selesai.
- `watch(() => teamStore.showAddSiteModal, (val) => { ... })` — Memantau perubahan status modal add site.
- `if (val) { ... }` — Saat modal dibuka (`val = true`), reset state dan muat ulang data site.
- `selectedProjectPhaseIds.value = []`, `selectedSiteIds.value = []`, `sitesLoaded.value = false`, `siteList.value = []` — Reset semua state ke nilai awal.
- `loadSiteData()` — Memuat ulang data site dari backend.

---

## 4. Composable CRUD Generik (Penjelasan Tiap Baris)

### 4.1 `composables/useCrud.ts`

```ts
export const useCrud = <TItem, TCreatePayload, TDeleteParams, TUpdatePayload>(
  headers: any[],
  getsApi: (params: any) => void,
  createApi: (params: any) => void,
  deleteApi: (params: any) => void,
  updateApi: (params: any) => void,
) => {
  const readData = reactive(
    useTableData<TItem, IMinimalFilter>(headers, getsApi),
  )
  const createData = reactive(
    useFormDialog<TCreatePayload>(createApi, readData.getData),
  )
  const deleteData = reactive(
    useFormDialog<TDeleteParams>(deleteApi, readData.getData),
  )
  const updateData = reactive(
    useFormDialog<TUpdatePayload>(updateApi, readData.getData),
  )
  return {
    readData,
    createData,
    deleteData,
    updateData,
  }
}
```

**Penjelasan baris demi baris:**
- `export const useCrud = <...>(...)` — Composable generik dengan 4 parameter tipe (generic): `TItem` (tipe data item), `TCreatePayload` (payload create), `TDeleteParams` (parameter delete), `TUpdatePayload` (payload update).
- Parameter `headers` — Konfigurasi kolom tabel untuk read data.
- Parameter `getsApi`, `createApi`, `deleteApi`, `updateApi` — Fungsi API untuk setiap operasi CRUD.
- `const readData = reactive(useTableData<TItem, IMinimalFilter>(headers, getsApi))` — State untuk READ (tabel), menggunakan `useTableData` dengan header dan fungsi API get.
- `const createData = reactive(useFormDialog<TCreatePayload>(createApi, readData.getData))` — State untuk CREATE (form dialog), menggunakan `useFormDialog` dengan fungsi API create dan callback `readData.getData` untuk refresh tabel setelah submit.
- `const deleteData = reactive(useFormDialog<TDeleteParams>(deleteApi, readData.getData))` — State untuk DELETE (dialog konfirmasi), menggunakan `useFormDialog` dengan fungsi API delete dan callback refresh.
- `const updateData = reactive(useFormDialog<TUpdatePayload>(updateApi, readData.getData))` — State untuk UPDATE (form dialog), menggunakan `useFormDialog` dengan fungsi API update dan callback refresh.
- `return { readData, createData, deleteData, updateData }` — Mengembalikan keempat objek state CRUD agar dapat digunakan oleh komponen.

---

### 4.2 `composables/useSimpleForm.ts`

```ts
export const useSimpleForm = <TPayloadOrParams>(
  apiForm: any,
  afterSubmit?: any,
  isResetAfterSubmit: boolean = true,
) => {
  const loadingSubmit = ref(false)
  const formData = ref<TPayloadOrParams>({} as TPayloadOrParams)
  const submit = async () => {
    loadingSubmit.value = true
    await actionWrapper(async () => {
      return apiForm(formData.value)
    })
      .then((resp) => {
        if (resp?.status === 'error') return
        if (afterSubmit) afterSubmit(resp)
        if (isResetAfterSubmit)
          formData.value = {} as UnwrapRef<TPayloadOrParams>
      })
      .finally(() => {
        loadingSubmit.value = false
      })
  }
  return { loadingSubmit, formData, submit }
}
```

**Penjelasan baris demi baris:**
- `export const useSimpleForm = <TPayloadOrParams>(...)` — Composable generik untuk form sederhana dengan parameter tipe `TPayloadOrParams`.
- `apiForm: any` — Fungsi API yang akan dipanggil saat submit (misal: `teamApi.create_team`).
- `afterSubmit?: any` — Callback yang dipanggil setelah submit sukses (misal: refresh tabel + tutup modal).
- `isResetAfterSubmit: boolean = true` — Apakah form direset setelah submit sukses (default true).
- `const loadingSubmit = ref(false)` — Ref boolean untuk state loading saat submit.
- `const formData = ref<TPayloadOrParams>({} as TPayloadOrParams)` — Ref untuk menyimpan data form, diinisialisasi dengan objek kosong.
- `const submit = async () => { ... }` — Fungsi async untuk mengirim form.
- `loadingSubmit.value = true` — Set loading true saat memulai submit (tombol submit akan disabled).
- `await actionWrapper(async () => { return apiForm(formData.value) })` — Memanggil fungsi API melalui `actionWrapper` yang menangani error dan toast. Mengirim `formData.value` sebagai payload.
- `.then((resp) => { ... })` — Menangani response setelah API selesai.
- `if (resp?.status === 'error') return` — Jika backend mengembalikan status 'error' (meski HTTP 200), henti eksekusi (tidak lanjut ke afterSubmit). Ini menangani kasus backend yang mengembalikan error over HTTP 200.
- `if (afterSubmit) afterSubmit(resp)` — Jika ada callback afterSubmit, panggil dengan response sebagai parameter.
- `if (isResetAfterSubmit) formData.value = {} as UnwrapRef<TPayloadOrParams>` — Reset form data ke objek kosong jika opsi reset diaktifkan.
- `.finally(() => { loadingSubmit.value = false })` — Terakhir, matikan state loading (baik sukses atau error).
- `return { loadingSubmit, formData, submit }` — Mengembalikan state dan fungsi untuk digunakan oleh komponen.

---

### 4.3 `composables/useFormDialog.ts`

```ts
export const useFormDialog = <TPayloadOrParams>(
  apiForm?: any,
  afterSubmit?: any,
  isResetAfterSubmit: boolean = true,
  isResetAfterClose: boolean = true,
) => {
  const $toast = useToast()
  const showDialog = ref(false)
  const confirmDialog = ref(false)
  const isEdit = ref(false)
  const formData = ref<TPayloadOrParams>({} as TPayloadOrParams)
  // ... fungsi openDialog, closeDialog, submit, openConfirmDialog, closeConfirmDialog
  // submit akan menampilkan toast sukses/gagal melalui $toast
  return { showDialog, loadingSubmit, formData, openDialog, closeDialog, submit, ... }
}
```

**Penjelasan baris demi baris:**
- `export const useFormDialog = <TPayloadOrParams>(...)` — Composable generik untuk dialog form dengan konfirmasi.
- `apiForm?: any` — Fungsi API yang akan dipanggil saat submit (optional).
- `afterSubmit?: any` — Callback setelah submit sukses.
- `isResetAfterSubmit: boolean = true` — Reset form setelah submit (default true).
- `isResetAfterClose: boolean = true` — Reset form setelah dialog ditutup (default true).
- `const $toast = useToast()` — Instance toast untuk menampilkan notifikasi sukses/gagal ke user.
- `const showDialog = ref(false)` — Ref boolean untuk membuka/tutup dialog form.
- `const confirmDialog = ref(false)` — Ref boolean untuk dialog konfirmasi (hapus).
- `const isEdit = ref(false)` — Ref boolean untuk menandai mode edit.
- `const formData = ref<TPayloadOrParams>({} as TPayloadOrParams)` — Ref untuk data form.
- `submit()` — Fungsi untuk mengirim form, menampilkan toast sukses/gagal, lalu menutup dialog dan memanggil `afterSubmit`.
- Digunakan untuk DELETE dialog di fitur Team (`deleteData` di `team.store.ts`).

---

### 4.4 `composables/useBTableData.ts`

```ts
export const useBTableData = <TItem>(props: any, apiGet: any) => {
  const tableData = ref<IBTable>({
    items: <TItem[]>[],
    totalRecords: 0,
    filteredRecords: 0,
    limit: 10,
    page: 1,
    loading: false,
  } as IBTable)
  const tableFilters = ref<Partial<IBTableMinFilter>>(
    {} as Partial<IBTableMinFilter>,
  )
  const orderableColumns = ref<string[]>([])
  const responseFlags = ref<Record<string, any>>({})
  let seq = 0

  async function getData(filters: Partial<IBTableMinFilter>) {
    const ticket = ++seq
    tableData.value.loading = true
    let filterParams: Record<string, any> = { limit: 10, offset: 0 }
    let counterStart = 0

    if (filters && Object.keys(filters).length > 0) {
      tableFilters.value = filters
      const limit = filters.limit || 10
      const page = filters.page || 1
      filterParams = {
        limit,
        offset: (page - 1) * limit,
        keyword: filters.search || '',
        ...readSort(filters.sort),
      }
      tableData.value.limit = limit
      tableData.value.page = page
      counterStart = filterParams.offset
    } else {
      tableData.value.limit = 10
      tableData.value.page = 1
    }

    try {
      const resp = await apiGet(filterParams)
      if (ticket !== seq) return
      tableData.value.items = (resp?.data ?? []).map(
        (item: any, idx: number) => ({
          no: counterStart + idx + 1,
          ...item,
        }),
      )
      tableData.value.totalRecords = resp?.recordsTotal ?? 0
      tableData.value.filteredRecords = resp?.recordsFiltered ?? 0
      orderableColumns.value = resp?.meta_data?.orderable_columns ?? []
      responseFlags.value = {
        allowed_btn_update_site: resp?.allowed_btn_update_site ?? false,
      }
    } finally {
      if (ticket === seq) tableData.value.loading = false
    }
  }

  return {
    tableData,
    tableFilters,
    orderableColumns,
    responseFlags,
    getData,
  }
}
```

**Penjelasan baris demi baris:**
- `export const useBTableData = <TItem>(props: any, apiGet: any)` — Composable generik untuk tabel server-side dengan parameter tipe `TItem`.
- `const tableData = ref<IBTable>({ ... })` — Ref reactive untuk state tabel: `items` (data), `totalRecords`, `filteredRecords`, `limit` (default 10), `page` (default 1), `loading` (default false).
- `const tableFilters = ref<Partial<IBTableMinFilter>>({} as Partial<IBTableMinFilter>)` — Ref untuk menyimpan filter saat ini (limit, page, search, sort).
- `const orderableColumns = ref<string[]>([])` — Ref array untuk menyimpan kolom yang boleh diurutkan (dari response backend).
- `const responseFlags = ref<Record<string, any>>({})` — Ref untuk flags dari response backend (misal: apakah tombol update site diizinkan).
- `let seq = 0` — Counter untuk anti-race condition. Hanya response request terbaru yang akan diterima dan ditampilkan.
- `async function getData(filters: Partial<IBTableMinFilter>)` — Fungsi utama untuk mengambil data dari backend.
- `const ticket = ++seq` — Tandai request ini sebagai yang terbaru (increment counter).
- `tableData.value.loading = true` — Set loading state true saat memulai fetch data.
- `let filterParams = { limit: 10, offset: 0 }` — Parameter default untuk API.
- `let counterStart = 0` — Counter untuk nomor urut (no) di tabel, melanjutkan dari halaman sebelumnya.
- `if (filters && Object.keys(filters).length > 0) { ... }` — Jika ada filter yang dikirim, gunakan nilainya. Jika tidak, gunakan default.
- `tableFilters.value = filters` — Simpan filter saat ini ke state.
- `const limit = filters.limit || 10` — Ambil limit dari filter, default 10.
- `const page = filters.page || 1` — Ambil halaman dari filter, default 1.
- `filterParams = { limit, offset: (page - 1) * limit, keyword: filters.search || '', ...readSort(filters.sort) }` — Bangun parameter API: limit, offset (dihitung dari page), keyword (search), dan sorting.
- `tableData.value.limit = limit`, `tableData.value.page = page` — Update state tabel dengan limit dan page saat ini.
- `counterStart = filterParams.offset` — Set counter awal untuk nomor urut.
- `const resp = await apiGet(filterParams)` — Panggil fungsi API GET dengan parameter yang telah dibangun.
- `if (ticket !== seq) return` — Anti-race condition: jika sudah ada request yang lebih baru (seq berubah), abaikan response ini.
- `tableData.value.items = (resp?.data ?? []).map((item, idx) => ({ no: counterStart + idx + 1, ...item }))` — Masukkan data items ke state, tambahkan nomor urut (`no`) yang berlanjut dari halaman sebelumnya.
- `tableData.value.totalRecords = resp?.recordsTotal ?? 0` — Simpan total jumlah data untuk pagination.
- `tableData.value.filteredRecords = resp?.recordsFiltered ?? 0` — Simpan jumlah data setelah difilter.
- `orderableColumns.value = resp?.meta_data?.orderable_columns ?? []` — Simpan daftar kolom yang boleh diurutkan dari backend.
- `responseFlags.value = { allowed_btn_update_site: resp?.allowed_btn_update_site ?? false }` — Simpan flag dari backend (misal: apakah tombol update site diizinkan).
- `} finally { if (ticket === seq) tableData.value.loading = false }` — Terakhir, matikan loading state hanya jika request ini masih yang terbaru.
- `return { tableData, tableFilters, orderableColumns, responseFlags, getData }` — Mengembalikan semua state dan fungsi untuk digunakan oleh komponen.

---

## 5. Data Flow Lengkap (Alur Data dari Input hingga Output)

Data Flow menelusuri perjalanan sebuah data (input) masuk, diproses, diubah, lalu dikirimkan antar-komponen atau fungsi hingga menjadi hasil akhir (output).

### 5.1 Data Flow READ (Menampilkan Daftar Team)

```
┌─────────────┐     ┌──────────────────┐     ┌─────────────────┐     ┌─────────────────┐     ┌─────────────┐
│   USER      │────►│  team.vue        │────►│  teamStore      │────►│  team.api.ts    │────►│  BACKEND    │
│   (browser) │     │  onMounted()     │     │  readData       │     │  get_team_list  │     │  (FastAPI)  │
└─────────────┘     └──────────────────┘     └─────────────────┘     └─────────────────┘     └─────────────┘
                                                     │                                                  │
                                                     ▼                                                  ▼
                                             ┌─────────────────┐                                 ┌─────────────┐
                                             │  useBTableData  │◄────────────────────────────────│  RESPONSE │
                                             │  getData()      │     (data team + totalRecords)   │  (JSON)   │
                                             └─────────────────┘                                 └─────────────┘
                                                     │
                                                     ▼
                                             ┌─────────────────┐
                                             │  AppTable       │
                                             │  (v-for items)  │
                                             └─────────────────┘
                                                     │
                                                     ▼
                                             ┌─────────────────┐
                                             │   LAYAR         │
                                             │  (tabel team)   │
                                             └─────────────────┘
```

**Trace langkah demi langkah:**
1. User membuka halaman `/admin_planning/team` di browser.
2. `team.vue` dirender, hook `onMounted` dipanggil otomatis oleh Vue.
3. `teamStore.readData.getData({ limit: 10, page: 1, search: '', sort: [] })` dieksekusi.
4. `useBTableData.getData()` membangun parameter API: `limit=10, offset=0, keyword='', order='', order_type=''`.
5. `teamApi.get_team_list(params)` dipanggil → membangun URL: `/v1/team/get_team_list?limit=10&offset=0&keyword=&order=&order_type=`.
6. `apiGetData()` mengirim GET request ke backend FastAPI.
7. Backend memproses dan mengembalikan JSON response: `{ data: [...], recordsTotal: 50, recordsFiltered: 50 }`.
8. `useBTableData` menerima response, memasukkan data ke `tableData.items`, total ke `totalRecords`, filtered ke `filteredRecords`.
9. `AppTable` merender tabel dengan `v-for` pada `items` (setiap baris data team).
10. User melihat daftar team di layar browser.

---

### 5.2 Data Flow CREATE (Menambah Team Baru)

```
┌─────────────┐     ┌──────────────────┐     ┌─────────────────┐     ┌─────────────────┐     ┌─────────────┐
│   USER      │────►│  Form.vue        │────►│  teamStore      │────►│  team.api.ts    │────►│  BACKEND    │
│   (isikan   │     │  @submit.prevent │     │  createData     │     │  create_team    │     │  (FastAPI)  │
│   nama+pilih│     │  onSubmit()      │     │  .submit()      │     │  (POST)         │     └─────────────┘
│   kontraktor│     └──────────────────┘     └─────────────────┘             │                    ▲
└─────────────┘                                                          ▼                    │
                                                   ┌─────────────────┐  ◄──────────────────────┘
                                                   │  useSimpleForm│     RESPONSE (sukses)
                                                   │  submit()     │
                                                   └─────────────────┘
                                                   │
                                                   ▼
                                           ┌───────────────┐
                                           │  refresh()    │────────────────┐
                                           │  getData()    │                │
                                           └───────────────┘                │
                                                   │                        │
                                                   ▼                        │
                                           ┌───────────────┐                │
                                           │  AppTable     │────────────────┘
                                           │  (data baru)  │
                                           └───────────────┘
```

**Trace langkah demi langkah:**
1. User membuka modal form dengan klik tombol "Add Team" di halaman `team.vue`.
2. `teamStore.openCreateModal()` dijalankan:
   - `actionType = 'create'`
   - `createData.formData = { kontraktor_id: 0, name: '' }` (reset form)
   - `showFormModal = true` (modal terbuka)
3. User mengisi nama dan memilih kontraktor di `Form.vue`. `v-model` memperbarui `createData.formData` secara real-time (two-way binding).
4. User klik tombol "Save".
5. `Form.vue` → `onSubmit()`:
   - Validasi: `if (!form.value.name || !form.value.kontraktor_id) return` (jika kosong, henti).
   - Karena `isCreate.value = true`, panggil `teamStore.createData.submit()`.
6. `useSimpleForm.submit()`:
   - `loadingSubmit = true` (tombol submit disabled).
   - Panggil `teamApi.create_team(formData)` → POST `/v1/team/create_team` dengan payload `{ kontraktor_id, name }`.
7. Backend memproses request, menyimpan team baru ke database, mengembalikan response sukses (JSON).
8. `useSimpleForm` menerima response sukses:
   - Panggil `afterSubmit(resp)` → `refresh()` → `readData.getData()` memuat ulang tabel.
   - `showFormModal = false` (modal tertutup).
   - `formData` direset ke nilai awal `{}`.
   - Toast sukses ditampilkan ke user.
9. `AppTable` menampilkan team baru yang baru saja dibuat dalam daftar.

---

### 5.3 Data Flow UPDATE (Mengedit Team)

```
┌─────────────┐     ┌──────────────────┐     ┌─────────────────┐     ┌─────────────────┐     ┌─────────────┐
│   USER      │────►│  Table.vue       │────►│  teamStore      │────►│  team.api.ts    │────►│  BACKEND    │
│   (klik     │     │  @click="open    │     │  openUpdateModal│     │  update_team    │     │  (FastAPI)  │
│   Edit)     │     │   UpdateModal"   │     │  (row)          │     │  (POST)         │     └─────────────┘
└─────────────┘     └──────────────────┘     └─────────────────┘             │                    ▲
                                                              │              ▼                    │
                                                              ▼       ┌─────────────────┐ ◄────────┘
                                                       ┌───────────────┐     RESPONSE (sukses)
                                                       │  Form.vue     │
                                                       │  onSubmit()   │
                                                       └───────────────┘
                                                              │
                                                              ▼
                                                       ┌───────────────┐
                                                       │  refresh()    │────────────────┐
                                                       │  getData()    │                │
                                                       └───────────────┘                │
                                                              │                        │
                                                              ▼                        │
                                                       ┌───────────────┐                │
                                                       │  AppTable     │────────────────┘
                                                       │  (data update)│
                                                       └───────────────┘
```

**Trace langkah demi langkah:**
1. User klik tombol Edit (icon pensil) pada baris team di tabel (`Table.vue`).
2. `@click="teamStore.openUpdateModal(data)"` dieksekusi dengan `data` = objek team dari baris tersebut.
3. `teamStore.openUpdateModal(row)`:
   - `actionType = 'update'`
   - `updateData.formData = { team_id: row.id, kontraktor_id: row.kontraktor_id, name: row.name }` (pre-fill form)
   - `showFormModal = true` (modal terbuka)
4. Modal terbuka dengan judul "Edit Team". Form terisi dengan data team lama (nama, kontraktor).
5. User mengubah nama atau kontraktor, lalu klik "Save".
6. `Form.vue` → `onSubmit()`:
   - Karena `isCreate.value = false`, panggil `teamStore.updateData.submit()`.
7. `useSimpleForm.submit()` → `teamApi.update_team(formData)` → POST `/v1/team/update_team` dengan payload `{ team_id, kontraktor_id, name }`.
8. Backend memperbarui data team di database dan mengembalikan response sukses.
9. `afterSubmit` → `refresh()` → memuat ulang tabel, modal tertutup (`showFormModal = false`), form direset.
10. Tabel menampilkan data team yang telah diperbarui.

---

### 5.4 Data Flow DELETE (Menghapus Team)

```
┌─────────────┐     ┌──────────────────┐     ┌─────────────────┐     ┌─────────────────┐     ┌─────────────┐
│   USER      │────►│  Table.vue       │────►│  teamStore      │────►│  team.api.ts    │────►│  BACKEND    │
│   (klik     │     │  @click="confirm  │     │  confirmDelete  │     │  delete_team    │     │  (FastAPI)  │
│   Delete)   │     │   Delete(row)"   │     │  (row)          │     │  (GET + param)  │     └─────────────┘
└─────────────┘     └──────────────────┘     └─────────────────┘             │                    ▲
                                                              │              ▼                    │
                                                              ▼       ┌─────────────────┐ ◄────────┘
                                                       ┌───────────────┐     RESPONSE (sukses)
                                                       │  AppConfirm   │
                                                       │  Dialog @confirm│
                                                       │  → submit()   │
                                                       └───────────────┘
                                                              │
                                                              ▼
                                                       ┌───────────────┐
                                                       │  refresh()    │────────────────┐
                                                       │  getData()    │                │
                                                       └───────────────┘                │
                                                              │                        │
                                                              ▼                        │
                                                       ┌───────────────┐                │
                                                       │  AppTable     │────────────────┘
                                                       │  (data terbaru)│
                                                       └───────────────┘
```

**Trace langkah demi langkah:**
1. User klik tombol Delete (icon tong sampah) pada baris team di tabel.
2. `Table.vue` → `@click="teamStore.confirmDelete(data)"` dieksekusi.
3. `teamStore.confirmDelete(row)`:
   - `deleteData.formData = { team_id: row.id }` (simpan ID yang akan dihapus)
   - `deleteData.openConfirmDialog()` → `confirmDialog = true` (dialog konfirmasi terbuka)
4. `AppConfirmDialog` muncul dengan pesan "Hapus Team dari daftar?".
5. User klik tombol konfirmasi hapus di dialog.
6. `@confirm="teamStore.deleteData.submit"` dipanggil.
7. `useFormDialog.submit()` → `teamApi.delete_team({ team_id })` → GET `/v1/team/delete_team?team_id=...`.
8. Backend menghapus data team dari database dan mengembalikan response sukses.
9. `afterSubmit` → `refresh()` → memuat ulang tabel, dialog tertutup (`confirmDialog = false`).
10. Toast sukses ditampilkan, team tidak lagi muncul di tabel.

---

## 6. Code Walkthrough / Code Tracing (Baris Demi Baris)

Code Walkthrough adalah proses menelusuri dan menjelaskan baris demi baris kode untuk melihat bagaimana data berpindah dari satu fungsi/file ke fungsi/file lainnya.

Berikut adalah contoh tracing lengkap untuk satu operasi: **CREATE team baru**, mulai dari user klik "Add Team" hingga data muncul di tabel.

### Walkthrough Lengkap: Create Team Baru

| Urutan | File | Fungsi/Baris | Apa yang terjadi | Data yang berpindah |
|--------|------|--------------|------------------|---------------------|
| 1 | `pages/admin_planning/team.vue` | Template `@click="teamStore.openCreateModal()"` | User klik tombol "Add Team" | — |
| 2 | `stores/planning/team.store.ts` | `openCreateModal()` baris 1-3 | Set `actionType='create'`, reset `formData`, buka modal | `actionType`, `formData`, `showFormModal` |
| 3 | `components/Planning/Team/Form.vue` | Template `v-model="form.kontraktor_id"` | User memilih kontraktor di dropdown | `form.kontraktor_id` ← nilai kontraktor |
| 4 | `components/Planning/Team/Form.vue` | Template `v-model="form.name"` | User mengetik nama team | `form.name` ← string nama |
| 5 | `components/Planning/Team/Form.vue` | `@submit.prevent="onSubmit"` | User klik "Save", mencegah reload halaman | — |
| 6 | `components/Planning/Team/Form.vue` | `onSubmit()` baris 1-7 | Validasi input, pilih `createData.submit()` karena `isCreate=true` | `formData` |
| 7 | `stores/planning/team.store.ts` | `createData` (dari `useSimpleForm`) | Memiliki fungsi `submit()` yang siap dieksekusi | `formData` |
| 8 | `composables/useSimpleForm.ts` | `submit()` baris 1-10 | Set `loadingSubmit=true`, panggil `actionWrapper(apiForm(formData))` | `formData` → API |
| 9 | `api/team.api.ts` | `create_team(payload)` | Kirim POST ke `/v1/team/create_team` dengan payload `{kontraktor_id, name}` | Payload → Backend |
| 10 | `composables/useSimpleForm.ts` | `.then(resp)` | Cek response status, jika sukses panggil `afterSubmit(resp)` | Response sukses |
| 11 | `stores/planning/team.store.ts` | `afterSubmit` callback | `refresh()` → `readData.getData()`, `showFormModal=false`, reset form | — |
| 12 | `composables/useBTableData.ts` | `getData(filters)` | Kirim GET ke backend, terima data terbaru, update `tableData.items` | Data terbaru dari backend |
| 13 | `pages/admin_planning/team.vue` | `<b-modal v-model="teamStore.showFormModal">` | Modal tertutup karena `showFormModal=false` | `showFormModal` → false |
| 14 | `components/Planning/Team/Table.vue` | `:datas="teamStore.readData.tableData.items"` | Tabel merender ulang dengan data baru | `items` berisi team baru |
| 15 | Layar browser | — | User melihat team baru dalam tabel | — |

---

## 7. Checklist Latihan Praktis

| No | Task | File yang diedit | Konsep yang dipelajari |
|----|------|------------------|------------------------|
| 1 | Buat halaman Vue dengan SFC | `pages/*.vue` | SFC, template syntax |
| 2 | Buat komponen reusable dengan props | `components/*.vue` | Props, events, emits |
| 3 | Implementasi `v-model` pada input | `Form.vue` | Two-way binding, directives |
| 4 | Buat Pinia store dengan `defineStore` | `stores/*.ts` | State management |
| 5 | Buat API service dengan axios | `api/*.api.ts` | HTTP client, REST |
| 6 | Buat form create dengan validasi | `Form.vue` + `useSimpleForm` | Form handling, event handling |
| 7 | Implementasi tabel server-side | `Table.vue` + `useBTableData` | Pagination, search, sorting |
| 8 | Implementasi update (edit) data | `openUpdateModal`, `Form.vue` | Computed, conditional rendering |
| 9 | Implementasi delete dengan dialog | `confirmDelete`, `AppConfirmDialog` | Dialog, confirmation flow |
| 10 | Buat composable generik reusable | `composables/useCrud.ts` | Composables, DRY principle |
| 11 | Ganti styling ke Tailwind CSS | Semua file `.vue` | Utility-first styling |

---

## 8. Kesimpulan

CRUD Team dari `bht-pms-ai` adalah referensi yang ideal untuk AskVue karena mencakup seluruh pilar teknis roadmap: **Nuxt 4, Composition API, Pinia, Axios, Tailwind CSS, REST API, dan Routing**. Dengan memahami setiap snippet kode di atas dan melakukan Code Walkthrough berurutan, Anda dapat mempercepat mastery Vue dengan mempelajari pola CRUD yang sudah teruji dalam proyek nyata.

Ikuti **Checklist Latihan** di bagian 7 secara berurutan, lalu implementasikan fitur CRUD sendiri di proyek AskVue (entitas bebas: artikel, tutorial, quiz, atau user).

---

*Dokumentasi ini dibuat sebagai materi belajar AskVue berdasarkan implementasi nyata di `bangunindo/bht-pms-ai`. Untuk pertanyaan atau perbaikan, silakan buka issue di repo AskVue.*
