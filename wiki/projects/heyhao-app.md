---
title: "HeyHao Mobile App"
type: project
created: 2026-10-08
updated: 2026-10-08
tags: [project, react-native, mobile, redux, socketio, jest]
status: completed
priority: high
related:
  - "../sources/heyhao-app.md"
  - "../projects/heyhao-web.md"
  - "../entities/rama-alfin.md"
---

# HeyHao Mobile App

## Overview

Aplikasi mobile lintas platform (iOS & Android) untuk komunitas/grup: chat real-time, grup gratis & berbayar, pembayaran via WebView, dashboard revenue. Sole mobile developer, full ownership dari auth sampai payment.

## Timeline

- Start Date: (lihat repo heyhao-app, v3.0.1)
- Status: Completed
- Role: Sole Mobile Developer (14 commit)

## Tech Stack

React Native 0.78 · React 19 · TypeScript 5.8 (strict) · Redux Toolkit 2 + redux-persist · Axios (singleton + interceptor) · Socket.IO Client 4.8 · React Navigation 6 · NativeWind 2 (Tailwind) · react-native-gifted-charts · Lottie · Jest 30 · ESLint (airbnb)

## Highlights

- **Feature-based RN app** — 9 modul fitur, 21 layar, 9.169 LOC TypeScript
- **Axios API layer tangguh** — singleton per domain, interceptor 401: auto refresh + antrean replay request (cegah thundering herd), refresh via raw axios untuk hindari rekursi interceptor
- **Chat real-time** — Socket.IO subscription per room, dedupe by id, kirim lampiran multipart via HTTP
- **Payment flow** — transaksi → WebView gateway → deteksi redirect sukses/gagal → struk presentatif
- **Revenue dashboard** — bar chart bulanan, statistik VIP, riwayat payout dengan masking nomor rekening
- **State & persistence** — Redux Toolkit nested persist, session check saat app start, auth-gated navigation
- **Quality** — ±99 test case Jest (token refresh dengan axios-mock-adapter, error handler, slice, persist), path alias disinkronkan Babel/TS/Jest

## Metrics

| Metrik | Nilai |
|---|---|
| Layar | 21 file (28 registrasi navigator) |
| Kode | 9.169 LOC TypeScript, 87 file |
| Modul fitur | 9 · komponen UI 7 |
| Endpoint | 22 (auth, group, transaction, chat) |
| Animasi Lottie | 7 |
| Test | 1.867 LOC, ±99 test case |

## Corrections vs Old Claims

React Query, React Hook Form/Zod, typing indicator, presence, latency <50 ms, keychain/biometric, deep linking, optimistic update, infinite scroll → **tidak ada di kode**. "50+ screens" → sebenarnya 21 layar.

## Related

- [[heyhao-app]] — sumber ingest
- [[heyhao-web]] — dashboard web pendamping
- [[rama-alfin]] — entitas
