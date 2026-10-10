---
title: "HeyHao Web Dashboard"
type: source
created: 2026-10-08
updated: 2026-10-08
tags: [source, project-ingest, react, socketio, vite, paid-community]
related:
  - "../projects/heyhao-web.md"
  - "../entities/rama-alfin.md"
  - "../career/frontend-developer.md"
---

## HeyHao Web Dashboard

**File:** `archives/heyhao-web.md`
**Sumber:** repo `github.com/ramaalfin/heyhao-fe`, branch `master`
**Updated:** 2026-10-08

### Summary

Dashboard web untuk platform komunitas berbayar (grup free & VIP): chat real-time Socket.IO, manajemen grup, revenue analytics, payout workflow, console admin terpisah. React 19 + TypeScript strict + Vite 6, 22 Feb 2026 – 06 Apr 2026 (±6 minggu), Frontend Developer.

### Verified Metrics (dari kode)

- ±10.997 baris TS/TSX, 118–121 file, 50 commit (40 `feat`)
- 7 modul fitur (landing, auth, discover, chat, setting, revenue, admin)
- 20 halaman, 17 komponen, 28 file API / 43 fungsi endpoint, 32 custom hooks, 11 Zod schema, 23 route entry
- Socket.IO singleton dengan typed event contract + antrean `pendingRooms` (fix race condition join-before-auth)
- Rotasi token via response header, 2 boundary auth (user/admin), loader guards
- Build gate: `tsc -b` + ESLint 9 flat config

### Unverified / Dilarang di CV (klaim dokumen lama)

- "<50ms message latency", "1000+ concurrent connections"
- "90+ Lighthouse", "<1s initial load", "<100ms page transitions"
- "reducing runtime errors ~40%", "query times ~45%", "form boilerplate ~60%"
- Code splitting `React.lazy` & virtual scrolling — **tidak ada di kode**
- Tidak ada unit test di repo ini

### Tech Stack

React 19 · TypeScript 5.7 strict · Vite 6 · React Router v7 (data router) · TanStack Query 5 · React Hook Form + Zod · Tailwind v4 · Chart.js · Socket.IO Client 4.8 · Axios · react-secure-storage · react-toastify · ESLint 9
