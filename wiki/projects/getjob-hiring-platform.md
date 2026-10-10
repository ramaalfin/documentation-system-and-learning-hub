---
title: "GetJob — Hiring Platform"
type: project
created: 2026-10-08
updated: 2026-10-08
tags: [project, nextjs, typescript, hiring, rbac, kanban, computer-vision]
status: completed
priority: high
related:
  - "../sources/fe-hiring-platform.md"
  - "../entities/rama-alfin.md"
  - "../career/frontend-developer.md"
---

# GetJob — Frontend Hiring Platform

> Nama baru di CV: menggantikan judul lama "Hiring Management System".

## Overview

Platform rekrutmen multi-peran (job marketplace) dengan 3 dashboard terpisah — Admin, Employer, Kandidat. Satu-satunya frontend engineer, membangun end-to-end dari arsitektur sampai aksesibilitas.

## Timeline

- Start Date: 2025-10
- End Date: 2026-05
- Durasi: ±7 bulan
- Status: Completed (production di Vercel, v3.0.0)
- Role: Frontend Engineer (sole FE contributor)

## Tech Stack

Next.js 14.2 (App Router, Edge Middleware) · TypeScript (strict) · Tailwind + CVA · Shadcn/UI + Radix (22 komponen) · TanStack Query v5 · Zustand · React Hook Form + Zod · @hello-pangea/dnd · TensorFlow.js + MediaPipe · Axios · JWT cookie · Cloudinary/MinIO · Vercel

## Highlights

- **RBAC di Edge Middleware** — decode JWT, 3 guard route (candidate/admin/employer), redirect berbasis role
- **Kanban ATS 6 tahap** — drag-and-drop, optimistic update + rollback otomatis + toast, latensi UI diukur `performance.mark` (target <100 ms)
- **Magic link passwordless** + silent token refresh via Axios interceptor (replay request, recursion guard `x-skip-refresh`)
- **Schema-driven dynamic form** — Zod schema dibangun runtime dari requirement backend (`mandatory/optional/off`)
- **Gesture photo capture** — TensorFlow.js Hand Pose + MediaPipe, 3 jari → countdown → foto, sepenuhnya client-side
- **Search & filter** — debounce 300 ms, cache per kombinasi filter, `keepPreviousData` anti-flicker
- **Audit a11y WCAG 2.1 AA** — ≥7 temuan diperbaiki (ARIA, focus trap, keyboard instructions)

## Metrics

| Metrik | Nilai |
|---|---|
| Kode | ±10.900 LOC TS/TSX, 95 file |
| Commit | 34 (conventional commits) |
| Komponen UI | 22 (Shadcn/Radix) |
| Fungsi API binding | 60+ di `lib/api.ts` |
| A11y findings fixed | ≥7 |

## Bukti

- Repo: https://github.com/ramaalfin/fe-hiring-platform
- `ACCESSIBILITY_AUDIT.md`, `FRONTEND_FIXES.md`, `README.md` (changelog v1→v3)
- `middleware.ts` (RBAC), `lib/api.ts`, `lib/axios-client.ts`

## Unverified Claims

- % pengurangan render/DOM dari `FRONTEND_FIXES.md` internal → jangan dipakai sebagai angka bulat di CV
- Lighthouse >90, Vitest/Playwright → roadmap, belum dikerjakan

## Related

- [[fe-hiring-platform]] — sumber ingest
- [[rama-alfin]] — entitas pemilik CV
- [[fiberzone]], [[heyhao-web]], [[heyhao-app]] — proyek lain
