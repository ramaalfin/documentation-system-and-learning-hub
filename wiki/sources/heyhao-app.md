---
title: "HeyHao Mobile App"
type: source
created: 2026-10-08
updated: 2026-10-08
tags: [source, project-ingest, react-native, mobile, socketio, redux]
related:
  - "../projects/heyhao-app.md"
  - "../entities/rama-alfin.md"
  - "../career/frontend-developer.md"
---

## HeyHao Mobile App

**File:** `archives/heyhao-app.md`
**Sumber:** repo `github.com/ramaalfin/heyhao-app`, branch `master`, 14 commit, v3.0.1
**Updated:** 2026-10-08

### Summary

Aplikasi mobile lintas platform (iOS/Android) untuk komunitas/grup: chat real-time, grup gratis & berbayar, pembayaran WebView, dashboard revenue. React Native 0.78 + React 19 + TypeScript strict. Sole mobile developer, full ownership dari auth s.d. payment.

### Verified Metrics (dari kode)

- **21 file layar** (28 registrasi navigator), 9.169 LOC TypeScript, 87 file `src/`
- 9 modul fitur · 7 komponen UI reusable · 22 endpoint API (4 domain) · 7 animasi Lottie · 560 pemakaian className NativeWind
- **Test: 1.867 LOC, 5 file, ±99 test case** (Jest 30 + axios-mock-adapter) — token refresh, error handler, Redux slice, persist
- API layer: singleton ApiClient per domain, interceptor 401 dengan auto refresh + request queueing/replay
- Redux Toolkit + redux-persist (nested per-slice config), auth-gated navigation
- Socket.IO: subscription per room + dedupe by id

### Koreksi Klaim Lama (CV_EXPERIENCE.md melebih-lebihkan)

| Klaim lama | Kenyataan |
|---|---|
| React Query / TanStack Query | Tidak ada; `useState` + `useEffect`/`useFocusEffect` |
| React Hook Form + Zod | Tidak ada; validator hand-written `authValidators.ts` |
| Typing indicator, presence, delivery, latency <50ms | Socket hanya `message:new` |
| react-native-keychain + biometric | Tidak ada; token di AsyncStorage via redux-persist |
| "50+ screens" | **21 file layar** |
| Optimistic update, infinite scroll, deep linking | Belum ada |

### Roadmap Jujur (next steps)

Pagination/infinite scroll · push notification · withdrawal API (layar masih UI + saldo hard-coded) · enkripsi token storage · deep linking & E2E (Detox devDependency, belum dikonfigurasi) · i18n

### Tech Stack

React Native 0.78 · React 19 · TypeScript 5.8 strict · Redux Toolkit 2 + redux-persist · Axios · Socket.IO 4.8 · React Navigation 6 · NativeWind 2 · react-native-gifted-charts · Lottie · Jest 30 · ESLint (airbnb)
