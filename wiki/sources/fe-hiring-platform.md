---
title: "GetJob — Frontend Hiring Platform"
type: source
created: 2026-10-08
updated: 2026-10-08
tags: [source, project-ingest, nextjs, hiring-platform, rbac, kanban]
related:
  - "../projects/getjob-hiring-platform.md"
  - "../entities/rama-alfin.md"
  - "../career/frontend-developer.md"
---

## GetJob — Frontend Hiring Platform

**File:** `archives/fe-hiring-platform.md`
**Sumber:** repo `github.com/ramaalfin/fe-hiring-platform`, inspeksi kode 8 Okt 2026
**Updated:** 2026-10-08

### Summary

Platform rekrutmen multi-peran dengan 3 dashboard terpisah (Admin, Employer, Kandidat). Frontend Next.js 14 App Router + TypeScript, satu-satunya kontributor frontend, Okt 2025 – Mei 2026 (~7 bulan), production di Vercel, v3.0.0.

### Verified Metrics

- ±10.900 LOC TypeScript/TSX, 95 file, 34 commit
- 3 role dashboard dilindungi 1 edge middleware (RBAC via decode JWT)
- 22 komponen UI Shadcn/Radix, 60+ fungsi binding API di `lib/api.ts`
- Target latensi drag-and-drop <100 ms, diukur dengan `performance.mark/measure`
- Audit a11y WCAG 2.1 AA (`ACCESSIBILITY_AUDIT.md`), ≥7 temuan diperbaiki
- 0 `any` di layer API types

### Fitur Utama

- Magic link passwordless + silent token refresh (Axios interceptor, replay request, recursion guard via header `x-skip-refresh`)
- Kanban ATS 6 tahap dengan drag-and-drop + optimistic update & rollback
- Dynamic application form: Zod schema dibangun runtime dari requirement backend (`mandatory/optional/off`)
- Gesture-based photo capture: TensorFlow.js Hand Pose + MediaPipe, client-side
- Search & filter lowongan: debounce 300 ms, React Query cache, `keepPreviousData`

### Unverified / Jangan Dipakai di CV

- Angka pengurangan % (90% render, 70% operasi DOM) berasal dari `FRONTEND_FIXES.md` internal — diformulasikan sebagai "reduced unnecessary re-renders", bukan angka bulat
- Roadmap belum dikerjakan: Vitest/Playwright, Lighthouse >90, i18n, saved jobs, analytics dashboard

### Tech Stack

Next.js 14.2 (App Router, Edge Middleware) · TypeScript · Tailwind + CVA · Shadcn/Radix · TanStack Query v5 · Zustand · React Hook Form + Zod · @hello-pangea/dnd · TensorFlow.js + MediaPipe · Axios · JWT cookie · Cloudinary/MinIO · Vercel
