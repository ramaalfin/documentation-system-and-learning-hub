---
title: "HeyHao Web Dashboard"
type: project
created: 2026-10-08
updated: 2026-10-08
tags: [project, react, socketio, vite, paid-community, tanstack-query]
status: completed
priority: high
related:
  - "../sources/heyhao-web.md"
  - "../projects/heyhao-app.md"
  - "../entities/rama-alfin.md"
---

# HeyHao Web Dashboard

## Overview

Dashboard web untuk platform komunitas berbayar: grup free & VIP, chat real-time, monetisasi, payout, dan console admin terpisah. Arsitektur feature-based dengan API layer type-safe.

## Timeline

- Start Date: 2026-02-22
- End Date: 2026-04-06
- Durasi: ±6 minggu
- Status: Completed
- Role: Frontend Developer

## Tech Stack

React 19 · TypeScript 5.7 (strict) · Vite 6 · React Router v7 (data router + loader) · TanStack Query 5 · React Hook Form + Zod · Tailwind CSS v4 · Chart.js · Socket.IO Client 4.8 · Axios · react-secure-storage · ESLint 9 flat config

## Highlights

- **Feature-based architecture** — 7 modul fitur dengan pola konsisten `api → hooks → pages`
- **Chat real-time Socket.IO** — singleton `SocketClient` dengan typed event contract, antrean `pendingRooms` (fix race condition join-before-auth), dedup pesan, typing indicator, presence
- **Sesi tanpa putus** — rotasi access/refresh token via response header Axios, 2 boundary auth (user/admin) dengan loader guards
- **Monetisasi** — discover → checkout → success, dashboard revenue (Chart.js), withdraw, approval payout admin dengan upload bukti transfer
- **Type-safe API layer** — 43 fungsi endpoint, validasi response Zod, 3 axios instance terpisah

## Metrics

| Metrik | Nilai |
|---|---|
| Kode | ±10.997 baris TS/TSX, 118+ file |
| Commit | 50 (40 feat) |
| Halaman / route | 20 halaman, 23 route entry |
| API | 28 file, 43 fungsi endpoint |
| Hooks / Zod schema | 32 custom hooks / 11 file |
| Test | Tidak ada unit test (gate: `tsc -b` + lint) |

## Bukti

- Repo: https://github.com/ramaalfin/heyhao-fe
- File terbesar: `LandingPage.tsx` (916), `EditGroupPage.tsx` (597), `ChatPage.tsx` (490)

## Unverified Claims

Klaim dokumen lama yang **belum terverifikasi — jangan dipakai di CV**: latency <50 ms, 1000+ koneksi, Lighthouse 90+, error turun 40%, query turun 45%, code splitting React.lazy, virtual scrolling.

## Related

- [[heyhao-web]] — sumber ingest
- [[heyhao-app]] — client mobile pendamping
- [[rama-alfin]] — entitas
