---
title: "Second Brain Workflow Guide"
type: analysis
created: 2026-09-13
updated: 2026-09-13
tags: [workflow, guide, second-brain, productivity]
related:
  - "../conventions.md"
  - "../overview.md"
status: active
priority: high
---

# Second Brain Workflow Guide

Panduan lengkap menggunakan Second Brain secara efektif, efisien dan terstruktur.

## Alur Kerja Harian

### Pagi (5 menit)
- Buka jurnal hari ini: `./scripts/new-journal.sh`
- Tulis 3 tujuan utama hari ini
- Review jurnal kemarin

### Saat belajar
- Simpan sumber ke `raw/`
- Minta LLM: "Ingest sumber ini"
- Hubungkan dengan konsep yang sudah ada

### Malam (5 menit)
- Update jurnal: pencapaian, tantangan, ide
- Refleksi: apa yang dipelajari hari ini?

## Struktur Belajar Terstruktur

```
Sumber → Konsep → Jalur Belajar → Proyek
   ↓         ↓          ↓           ↓
 raw/    concepts/   learning/   projects/
```

**Contoh dengan Vue Templates:**
- Source: `raw/Vue Templates.md` ✓ sudah ada
- Concepts: ✓ sudah ada 3 konsep
- Learning: Buat `wiki/learning/askvue-vue-roadmap.md`
- Project: Hubungkan dengan proyek yang menggunakan Vue

## Checklist Efisiensi

### Sebelum ingest sumber
- [ ] Apakah sumber ini relevan dengan tujuan belajar?
- [ ] Sudah ada konsep serupa di wiki?
- [ ] Ke mana sumber ini akan dihubungkan?

### Setelah ingest
- [ ] Update jalur belajar yang relevan
- [ ] Hubungkan dengan proyek aktif
- [ ] Catat di jurnal hari ini

## Template yang Tersedia

| Script | Fungsi | Contoh |
|--------|--------|--------|
| `new-journal.sh` | Jurnal harian | `./scripts/new-journal.sh` |
| `new-learning.sh` | Jalur belajar | `./scripts/new-learning.sh "vuejs"` |
| `new-project.sh` | Proyek baru | `./scripts/new-project.sh "portfolio"` |
| `new-career.sh` | Tujuan karir | `./scripts/new-career.sh "frontend-dev"` |
| `new-experience.sh` | Pengalaman | `./scripts/new-experience.sh "bootcamp"` |

## Multiplier Effect

### Koneksi antar elemen

```
Vue Templates (source)
    ↓
vue-template-fundamentals (concept)
    ↓
askvue-vue-roadmap (learning)
    ↓
personal-portfolio (project)
    ↓
frontend-developer (career)
```

### Setiap sumber baru harus
1. Diringkas di `sources/`
2. Diekstrak konsepnya di `concepts/`
3. Dihubungkan ke jalur belajar
4. Digunakan di proyek
5. Dicatat di jurnal

## Quick Start untuk Vue

```bash
# 1. Buat jalur belajar Vue
./scripts/new-learning.sh "askvue-vue-roadmap"

# 2. Buat proyek yang menggunakan Vue
./scripts/new-project.sh "vue-portfolio"

# 3. Buat jurnal hari ini
./scripts/new-journal.sh

# 4. Cek kesehatan wiki
./scripts/health.sh
```

## Best Practices

- **Satu sumber, banyak koneksi**: Setiap ingest minimal harus menyentuh 3+ halaman
- **Prioritas tinggi**: Fokus pada yang mendekati tujuan karir
- **Update berkala**: Review mingguan untuk hapus yang tidak relevan
- **Citations selalu**: Cantumkan sumber di setiap halaman

## Pola Pikir Second Brain

```
Input → Proses → Output → Refleksi
  ↓        ↓        ↓         ↓
 raw/   wiki/    projects/  journal/
```

Jangan hanya menyimpan, tapi **menghubungkan** dan **menggunakan** informasi untuk mencapai tujuan.

## Related

- [[conventions]] - Preferensi dan konvensi wiki
- [[overview]] - Ikhtisar wiki dan cara kerja