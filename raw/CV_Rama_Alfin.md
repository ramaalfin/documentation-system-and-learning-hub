# Rama Alfin Baehaqi

Bogor, Indonesia · ramaalfin7@gmail.com · linkedin.com/in/rama-alfin-baehaqi · 085246873358 (WA) [URL 🔗](https://linkedin.com/in/rama-alfin-baehaqi)

## Frontend Engineer

## PROFESSIONAL SUMMARY

Frontend Engineer with 2+ years of experience delivering production-grade web and mobile applications at scale. Specialized in React.js, Next.js, and TypeScript, with a strong focus on rendering strategies (SSR/SSG/CSR), Core Web Vitals optimization, and scalable component architecture. Proven ability to improve Lighthouse scores to 95+, reduce load times by ~35%, and ship end-to-end features including real-time systems and fullstack integrations. Experienced in building multi-role systems, real-time API and WebSocket integrations, and cross-platform React Native apps. Passionate about clean architecture, developer experience, and frontend performance engineering.

## PROFESSIONAL EXPERIENCE

Jakarta, Indonesia

- Engineered responsive web applications using React.js and Next.js with a hybrid SSR/CSR rendering strategy, achieving Lighthouse performance scores of 95+ (up from 72) via targeted Core Web Vitals optimization.

- Architected feature-based folder structures and reusable component systems, reducing cross-team development time and improving code maintainability across 3+ concurrent projects.

- Integrated third-party payment gateway (IForte Pay) and optimized REST API consumption with centralized error handling, retry logic, and request deduplication.

- Implemented 3D product visualizations using Three.js and GSAP-driven scroll animations, enhancing user engagement on marketing pages.

- Enforced security best practices including XSS/CSRF/CSP hardening, JWT-based auth flows, and input sanitization across all client-facing surfaces.

- Delivered internationalization (i18n) support using a JSON + Redux state pattern, enabling multi-language product rollout with zero regression.

- Ensured mobile-first responsive design across all delivered features.

- Added 50+ unit tests using Vitest and React Testing Library, increasing test coverage from 35% to 85%.

Jakarta, Indonesia | Feb 2024 – Aug 2025

Jakarta, Indonesia

- Built and maintained production web & mobile features across multiple client projects using React.js, Next.js, and React Native, deployed 3 applications from prototype to production.

- Built Educational Mobile App (React Native, Expo) with geolocation-based attendance, camera & file upload, and AsyncStorage token persistence; delivered production-ready APK via Expo EAS.

- Integrated REST APIs across all projects with centralized Axios interceptor pattern for token refresh, error normalization, and request deduplication, reducing API-related bug reports by standardizing error-handling behaviour.

- Produced technical documentation (component API reference, data-flow diagrams) for two ongoing projects, improving onboarding time for new team members.

## Frontend Developer · PT Varnion Teknologi Semesta

Jakarta, Indonesia | Jun 2025 – Mei 2026

## Frontend Developer · PT Mahardika Caraka Indonesia

## TECHNICAL SKILLS

Languages: TypeScript, JavaScript, HTML5, CSS3

Frameworks: React.js, React 18, Next.js 14 (App & Pages Router), React Native, Expo

Styling: Tailwind CSS, NativeWind, CSS Modules, Responsive & Mobile-First Design

State & Data: Zustand, Redux Toolkit, TanStack Query (React Query), Context API

Real-time: Socket.IO Client, WebSocket management, presence tracking, optimistic updates

Performance: Core Web Vitals (LCP, CLS, FID), Lighthouse, SSR/SSG/CSR, lazy loading, code splitting

3D / Motion: Three.js, GSAP

AI / ML: TensorFlow.js, MediaPipe (Hand Pose detection)

Backend: Node.js, Express.js, PostgreSQL, MySQL, MongoDB, JWT, REST API

Tooling: Git, GitHub, Expo EAS, Vite, Cloudinary, Postman, Figma, Vercel

Security: XSS / CSRF / CSP mitigation, Helmet.js, authentication flows, RBAC

Testing: Vitest, React Testing Library

## PROJECT EXPERIENCE

### HeyHao — Community & Group Management Platform

Stack: React 18, TypeScript, Vite, TailwindCSS, TanStack Query, Socket.IO Client, Chart.js, React Hook Form, Zod

- Built and architected a full-stack community platform end-to-end — a high-performance React 18 dashboard and a robust Node.js/Express.js REST API — supporting complex group management, user interactions, and real-time data synchronization.

- Engineered a real-time messaging system using Socket.IO with WebSocket connection management, room-based messaging, typing indicators, and online/offline presence tracking.

- Developed a comprehensive revenue analytics engine integrated with Chart.js, visualizing monthly revenue trends, VIP group statistics, and transaction history, powered by a custom payment processing backend with transaction rollback mechanisms.

- Implemented a full-stack authentication system with JWT access and refresh tokens, token rotation, and middleware-based route protection, securing all API surfaces and ensuring seamless user session continuity.

- Optimized system-wide performance by implementing TanStack Query caching and code splitting on the frontend, alongside strategic database indexing and connection pooling with Prisma ORM, reducing query times by ~45% and achieving 90+ Lighthouse scores.

- Developed a responsive UI component library with TailwindCSS and React Hook Form, implementing mobile-first design patterns, loading states, and error boundaries for a consistent cross-device experience.

### HeyHao Mobile App — Cross-Platform Community App

Stack: React Native, TypeScript, Redux Toolkit, TanStack Query, Socket.IO Client, NativeWind, react-native-gifted-charts, React Hook Form, Zod

- Architected a cross-platform mobile application for iOS and Android with 50+ screens and components, implementing feature-based folder structure with clear separation of concerns to support a scalable community and group management platform.

- Integrated real-time chat with Socket.IO client, implementing WebSocket connection management, typing indicators, online/offline presence tracking, and message delivery confirmation — reducing message latency to <50ms.

- Built a comprehensive revenue analytics dashboard with react-native-gifted-charts, displaying monthly revenue trends with interactive bar charts, VIP group statistics, and latest member transactions for data-driven group owner decisions.

- Implemented efficient state management combining Redux Toolkit for global state (auth, app settings) and TanStack Query for server state with automatic caching and background refetching, reducing unnecessary API calls by ~60%.

- Engineered a type-safe API integration layer with 100% TypeScript coverage and custom hooks (useAuth, useGroup, useChat, useTransaction) for data fetching, automatic JWT token refresh, and request/response interceptors — reducing runtime errors by ~40%.

- Designed custom React hooks for WebSocket events (useSocket, useMessages, useTypingIndicator) with automatic cleanup and reconnection logic, and implemented image caching for optimal performance with large media content.

### Fiberzone — Live: fiberzone.id

Stack: Next.js (Pages Router), TypeScript, Tailwind CSS, Zustand, REST API, SSR, IForte Pay

- Lifted Lighthouse performance score to 95+ and cut initial page load time by ~35% through SSR, image optimisation, and critical-path CSS inlining.

- Engineered a BOGO promotional pricing engine with configurable validation rules, handling edge-case discount stacking, expiry logic and implemented dynamic pricing calculation with real-time feedback.

- Built full authentication flows (login, forgot password, reset password) with JWT token handling and middleware-based route protection.

- Structured the codebase with feature-based architecture and global state separation.

- Integrated structured data and Open Graph metadata for SEO, improving page indexability for target service-area keywords.

### Hiring Management System — Multi-Role Recruitment Platform

Live: squeezy-hiring.netlify.app

Stack: Next.js, TypeScript, Zustand, PostgreSQL, Prisma ORM, JWT, Resend, Cloudinary, TensorFlow.js, MediaPipe

- Architected dynamic form builder rendering complex application forms from backend-driven JSON schema, eliminating hardcoded field definitions and enabling rapid customization.

- Implemented JWT authentication with refresh token cycle and Axios interceptor pattern, plus magic link passwordless authentication with one-time verification codes and 30-minute expiry.

- Designed normalized PostgreSQL schema with Prisma ORM for multi-role access (Admin/Candidate), implementing middleware-enforced RBAC, IDOR protection, and email verification requirements.

- Optimized database performance with strategic indexing, achieving 10x faster queries (500ms → 50ms average response time).

- Built gesture-based photo capture using TensorFlow.js Hand Pose + MediaPipe for touchless document scanning, improving accessibility.

## EDUCATION

Bachelor of Information Technology · Universitas Bina Sarana Informatika · GPA: 4.00 / 4.00 · 2020 – 2024

## LANGUAGES

Indonesian — Native · English — Professional Working Proficiency
