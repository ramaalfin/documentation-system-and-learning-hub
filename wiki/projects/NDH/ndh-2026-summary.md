---
title: NDH 2026 - Network Data Hub Summary
type: source
created: 2026-09-27
updated: 2026-09-27
tags: [ndh, data-governance, telkomsel, bangunindo, project-summary]
sources: [Proposal NDH 2026.pdf, Pra Kom NDH 2026.pdf]
status: active
priority: high
---

# NDH 2026 — Network Data Hub Summary

> **PT Bangunindo Teknusa Jaya** → **Telkomsel**
> *The Strategic Data Intelligence & Activation Hub*

---

## 1. Project Overview

NDH (Network Data Hub) adalah platform **data governance** untuk Telkomsel yang berevolusi dari IT Governance Platform (2025) menjadi **Semantic Data Intelligence Foundation** (2026).

### Evolusi

```
NDH 2025 (Foundation)              NDH 2026 (Intelligence)
─────────────────────              ────────────────────────
Data Catalog & Metadata      →     Automated Lineage
Access Control               →     Semantic Layer
Basic Data Lineage           →     AI-Assisted Intelligence
Governance Foundation        →     Self-Service Exploration
```

### Target Outcomes

| Outcome | Artinya |
|---------|---------|
| **Trusted** | Data akurat, konsisten, dapat diandalkan |
| **Traceable** | Jejak data lengkap dari sumber hingga konsumsi |
| **Understandable** | Konteks data jelas untuk semua role |
| **Actionable** | Data siap digunakan untuk keputusan bisnis |

---

## 2. Problem Statement

### Pain Points

| # | Problem | Dampak |
|---|---------|--------|
| 1 | Lineage masih manual, tidak mengikuti perubahan pipeline | Data out-of-date, susah audit |
| 2 | Informasi teknis dan dokumentasi bisnis terpisah | User non-teknis bingung |
| 3 | Tidak ada mekanisme impact analysis | Baru sadar data rusak setelah komplain |
| 4 | Data silos per divisi | Query berulang, tribal knowledge |
| 5 | Tidak ada self-service exploration | Semua request ke Data Engineer |

### Current vs Target

```
BEFORE (2025)                         AFTER (2026)
─────────────                         ────────────
Lineage manual                    →   Auto lineage via OpenLineage
Tidak tahu kualitas data          →   Data quality scoring otomatis
Dashboard error baru ketahuan     →   Proactive blast radius alerting
Insight terisolasi                →   Cross-department correlation (AI)
User harus paham SQL              →   Self-service drag-and-drop
```

---

## 3. Solution Architecture

### 4 Layer Architecture

```
┌─────────────────────────────────────────────────────────┐
│                    AI LAYER                              │
│  AI Assistant │ AI Processing │ AI Insights              │
│  NL Query     │ Analysis      │ Recommendations          │
├─────────────────────────────────────────────────────────┤
│                    CORE LAYER                            │
│  Frontend │ Backend │ Database │ Semantic Layer           │
│  UI       │ Logic   │ Metadata │ Business Terms          │
├─────────────────────────────────────────────────────────┤
│                 EXTRACTION LAYER                         │
│  Scheduler │ Worker │ Crawler │ Agents                   │
│  Job Mgmt  │ Data   │ Meta   │ Connected to              │
│            │ Proc   │ Disc   │ Data Tools                │
├─────────────────────────────────────────────────────────┤
│                   SOURCES LAYER                          │
│  Databases │ Pipelines │ Legacy Apps │ BI Tools           │
│  Postgres  │ NiFi      │ Quincy      │ Tableau            │
│  ClickHouse│ Kafka     │ Melody      │ Power BI           │
└─────────────────────────────────────────────────────────┘
```

### 4 Capability Pillars

| # | Pillar | Deliverables |
|---|--------|-------------|
| 1 | **Advanced Data Lineage** | Automated mapping, field-level lineage, impact analysis, audit trail |
| 2 | **Governed & Operationalized Lineage** | Health monitoring, SLA tracking, semantic mapping, compliance |
| 3 | **Semantic Layer Enablement** | Business glossary, centralized metrics, AI auto-descriptions |
| 4 | **Exploration & Use Case** | Self-service sandbox, dynamic query, use case management |

---

## 4. Scope of Work

### Phase 1: Foundation (Bulan 1-3)

| # | Scope | Detail |
|---|-------|--------|
| 01 | **Automated Mapping** | Legacy Bridge, API & Webhook connector, Data Contract Policy, Metadata Scanner & Crawler |
| 02 | **Field-Level Lineage** | SQL Parser (Postgres & ClickHouse), Manual Stitching, Metadata Completeness Tagging |
| 03 | **Impact Analysis & Alerting** | Monitoring & Audit Trail, Alerting Flow (Email/Telegram), Simulation Engine (Initial) |

### Phase 2: Action & Insight (Bulan 4-6)

| # | Scope | Detail |
|---|-------|--------|
| 04 | **Transformation Docs** | Centralized Registry, Business Rules Integration |
| 05 | **High-Perf Rendering** | SVG/HTML5 Canvas, Lazy Loading, max 9 lapisan |
| 06 | **Data Exploration** | Multi-DB Framework, Dynamic Query Interface, Use Case Categorization |

### Phase 3: Intelligence & Governance (Bulan 7-9)

| # | Scope | Detail |
|---|-------|--------|
| 07 | **Governed Lineage** | Health Monitoring, Semantic Lineage, Business Lineage |
| 08 | **Semantic Layer** | AI Auto Deskripsi, Centralized Metrics, Virtual Business Data Model, IBM Security Verify |
| 09 | **Application Adoption** | Documentation, Socialisasi, Sharing Session, Knowledge Transfer |

---

## 5. MVP Breakdown

### MVP 1 — TRUST
> *"Data dapat dipercaya karena kualitas dan ownership-nya jelas"*

- AI Metadata Description (auto-generate + human-in-the-loop)
- Audit Trail & Riwayat Perubahan
- Metadata Scanner & Data Contract Policy
- **Outcome**: Metadata lebih kaya, risiko perubahan terdeteksi lebih dini

### MVP 2 — TRACE
> *"Lineage otomatis, real-time, dan presisi hingga level kolom"*

- Granular Field-Level Lineage & SQL Parser
- AI Column Correlation
- High-Performance Lineage Rendering (SVG/HTML5 Canvas)
- Basic AI Impact Analysis
- **Outcome**: Lineage akurat, early insight terhadap perubahan data

### MVP 3 — EXPLORE
> *"Self-service exploration tanpa menunggu Data Engineer"*

- Multi-Database Unified Framework & Sandbox
- Dynamic Query Interface (SQL + GUI)
- AI Query Assistant & Optimizer
- Exploration Workspace & Save Engine
- **Outcome**: Eksplorasi data lebih cepat, efisien, dan terdokumentasi

### MVP 4 — ACT
> *"Deteksi dini, pahami dampak, bertindak dengan percaya diri"*

- Operational Lineage Health Monitoring
- Visual Blast Radius & Impact Analysis
- Smart Risk Prioritization Scoring (AI)
- Smart Proactive Alerting (Email & Telegram Bot)
- **Outcome**: Response lebih cepat, risiko lebih terkontrol

### MVP 5 — INTELLIGENCE
> *"Insight strategis yang saling terhubung lintas domain"*

- AI Data Correlation Engine
- Drag-and-Drop Virtual Data Modeler
- High-Speed Retrieval & Data Caching
- Semantic Consumption Bridge (API plug-and-play)
- **Outcome**: Insight strategis lintas domain, self-service tanpa SQL

### AI Capabilities Summary

| MVP | AI Feature | Outcome |
|-----|-----------|---------|
| 1 | AI Metadata Description | Metadata kaya dengan human-in-the-loop |
| 2 | Anomaly Detection + Column Correlation | Lineage akurat + early insight |
| 3 | AI Query Optimization | Eksplorasi mudah dan efisien |
| 4 | Smart Impact Analysis + Blast Radius | Response cepat, risiko terkontrol |
| 5 | Correlation Engine + RAG | Insight strategis lintas domain |

---

## 6. Technical Deep Dive

### Graph DAG Schema

Evolusi dari legacy relational ke **Directed Acyclic Graph**:

```sql
-- Unified Entity Node Registry
lineage_node {
    node_id        BIGINT PK
    node_type      ENUM (CATALOG_TABLE, CATALOG_COLUMN, DATASOURCE, PIPELINE)
    entity_type    VARCHAR(50)  -- catalog, datasource, nifi, dbt
    entity_id      VARCHAR(255)
    metadata       JSONB
}

-- Unified Directed Relationship Store
lineage_edge {
    id              BIGINT PK
    granularity     ENUM (TABLE_LEVEL, COLUMN_LEVEL)
    source_node_id  FK → lineage_node
    target_node_id  FK → lineage_node
}
```

**Key Design Decisions:**
- Bidirectional traversal (upstream & downstream)
- Dual-granularity (table + column) dalam satu edge table
- Decoupled entities — node bisa exist tanpa edge
- OpenLineage standard untuk integrasi Airflow, dbt, Spark

### OpenLineage Integration

```
Producer (Airflow/dbt/Spark)
        │
        ▼
POST /api/v1/lineage-events
        │
        ▼
NDH Processing:
1. Filter: RUNNING/OTHER → ignore
2. Upsert lineage_node (job + datasets)
3. Upsert lineage_run (by run_id)
4. Insert lineage_run_dataset (INPUT/OUTPUT)
5. Upsert lineage_edge (dataset→job→dataset)
```

### NiFi Crawling Algorithm

```
Stage 1: Hierarchical Discovery (DFS)
    └── Scan seluruh node di berbagai level Process Group

Stage 2: Port Stitching
    └── Petaan seluruh node dalam satu level, hapus kompleksitas multilevel

Stage 3: Pipeline Isolation (WCC)
    └── Weakly Connected Components untuk isolasi pipeline

Stage 4: Extraction & Classification
    └── IsSource, IsTarget, IsProcess berdasarkan rumus topologi
```

### Semantic Layer

```
Technical Data                    Semantic Layer                 Business Consumption
─────────────                    ──────────────                 ────────────────────
Tables/Column           →   AI Auto Deskripsi           →   BI Dashboard
Pipelines               →   Virtual Business Data Model  →   Application
Lineage                 →   Centralized Metrics          →   Self-Service Analytics
Data Assets             →   Consumption Bridge           →   AI Model
```

**FAQ:**
- *Mengapa butuh Semantic Layer kalau sudah ada Data Catalog?* → Data Catalog bersifat pasif (deskripsi), Semantic Layer aktif (rumus tertanam dalam sistem)
- *Apakah menambah beban kerja?* → Justru memangkas biaya maintenance dashboard karena logika bisnis terpusat

---

## 7. Infrastructure

### Server Specification

```
Existing:
├── Mesin 1: pv-ndmstbs1-snd60-22 (10.37.159.33)
│   └── 60 Core, 252GB RAM, 1TB SSD
└── Mesin 2: pv-ndmstbs1-snd60-23 (10.37.159.34)
    └── 60 Core, 252GB RAM, 1TB SSD

Proposed (Baru):
├── Mesin 3: 30 Core, 128GB RAM, 500GB SSD — Crawler Agent
└── Mesin 4: 30 Core, 128GB RAM, 500GB SSD — Crawler Agent

Staging:
└── 8 Core, 32GB RAM, 100GB — NDH Staging Environment
```

### Deployment Architecture

```
Mesin 1 & 2 (Existing)          Mesin 3 & 4 (Baru)
─────────────────────          ──────────────────
Frontend                       Crawler Agent 1
Backend (API & Worker)         Crawler Agent 2
Database
```

---

## 8. Risk & Mitigation

| # | Risk | Mitigation |
|---|------|-----------|
| 1 | **Legacy Integration** — Bergantung pada cooperation external | Frequent follow-up dengan stakeholder |
| 2 | **Infrastructure Capacity** — NiFi mencapai resource limit | Priority batch crawling, distribusi load |
| 3 | **Outdated Database** — ClickHouse belum support field-level lineage | Integration via API/Webhook |
| 4 | **Inaccurate AI** — Deskripsi AI mungkin tidak akurat | Sprint review dengan domain expert |

---

## 9. Project Support Needs dari Telkomsel

| Need | Detail |
|------|--------|
| **VM Provisioning** | 2 VM baru untuk crawler agents |
| **Staging Upgrade** | Update spesifikasi staging NDH |
| **AI Toolset** | Akses Gen AI & LLM platforms Telkomsel |
| **Legacy Bridge** | Sample data dari sistem Quincy & Melody |
| **Data Support** | Data untuk integration testing |

---

## 10. [FE] Analysis: Registration Data Contract Policy

### Context

Registration Data Contract Policy adalah bagian dari **Phase 1 — Automated Mapping**. Ini adalah flow di mana pipeline/ETL/tools didaftarkan ke NDH melalui mekanisme kontrak data.

### Contract Data Ingestion Flow

```
START
  │
  ├── Input Informasi Pipeline, ETL, atau tools lainnya
  │
  ├── Agent melakukan Crawling Akses ke Tools tsb.
  │
  ├───[Agent Gagal]──► Menawarkan implementasi API atau Webhook
  │                        │
  │                        ├── Penyerahan template API
  │                        ├── Pemberian akses Webhook
  │                        └── Webhook
  │
  └───[Agent Berhasil]──► Penjaminan komitmen implementasi
                              │
                              ├── Final Check: Kepatuhan TnC
                              └── Kontrak Data Ingestion
                                    │
                                    └── END
```

### FE Implementation Analysis

**Apa yang harus dibangun di Frontend?**

| Component | Fungsi | Tech Consideration |
|-----------|--------|-------------------|
| **Registration Form** | Input informasi pipeline/ETL/tools | Multi-step form, validation |
| **Agent Status Dashboard** | Monitor status crawling (berhasil/gagal) | Real-time status, WebSocket |
| **API/Webhook Template Page** | Tampilkan template API & Webhook config | Copy-to-clipboard, code highlight |
| **Contract Status Tracker** | Track status kontrak dari input → end | Progress indicator, timeline |
| **Policy Configuration UI** | Konfigurasi aturan Data Contract Policy | Toggle, rule builder |

### UX Flow

```
User (Data Engineer)
    │
    ├── 1. Buka Registration Page
    │
    ├── 2. Input Info Pipeline
    │   ├── Nama Pipeline
    │   ├── Tipe (NiFi/Airflow/dbt/Custom)
    │   ├── Connection String
    │   └── Credential (encrypted)
    │
    ├── 3. Agent Crawling
    │   ├── Status: "Menghubungkan ke tools..."
    │   ├── Status: "Crawling metadata..."
    │   └── Status: "Selesai" / "Gagal"
    │
    ├── 4a. [Berhasil] → Tampilkan contract summary
    │   └── User review & sign kontrak
    │
    └── 4b. [Gagal] → Tawarkan alternatif
        ├── Manual API Registration
        └── Webhook Setup
```

### FE Challenges

| Challenge | Solusi |
|-----------|--------|
| **Multi-step form yang kompleks** | Wizard pattern dengan progress indicator |
| **Real-time status crawling** | WebSocket/SSE untuk live update |
| **Error handling Agent gagal** | Fallback UI ke manual registration |
| **Security credential** | Jangan store plaintext, gunakan vault/encryption |
| **Contract state management** | State machine (draft → pending → active → expired) |

### Component Architecture

```
pages/
├── registration/
│   ├── index.vue              # Registration form
│   ├── [id]/
│   │   ├── status.vue         # Agent status dashboard
│   │   ├── contract.vue       # Contract summary & review
│   │   └── webhook.vue        # Webhook configuration
│   └── components/
│       ├── PipelineForm.vue   # Multi-step form
│       ├── AgentStatus.vue    # Real-time status
│       ├── ContractCard.vue   # Contract display
│       └── PolicyConfig.vue   # Policy rules UI
```

---

## 11. [FE] Analysis: Basic Simulation Engine (SOW 3)

### Context

Basic Simulation Engine adalah bagian dari **Phase 1 — Impact Analysis & Operational Alerting**. Ini adalah fitur untuk mensimulasikan dampak risiko sebelum perubahan data dilakukan.

### Impact Analysis Flow

```
Monitoring & Audit Trail
    │
    ├── Detect Change
    │   └── Schema change, data anomaly, pipeline failure
    │
    ├── Log Activities
    │   └── Catat semua perubahan secara historis
    │
    ├── Track Lineage
    │   └── Telusuri dependency upstream & downstream
    │
    ├── Alerting Flow
    │   ├── Rule-based Trigger
    │   ├── Notification Workflow
    │   └── Integration (Email / Telegram Bot)
    │
    └── Impact Simulation (Initial)
        ├── Analyze Impact
        ├── Identify Affected Assets
        └── Simulate Risk
```

### FE Implementation Analysis

**Apa yang harus dibangun di Frontend?**

| Component | Fungsi | Tech Consideration |
|-----------|--------|-------------------|
| **Simulation Dashboard** | Visualisasi blast radius & impact | Canvas/Graph visualization |
| **What-If Scenario Builder** | Input simulasi perubahan | Form + parameter configuration |
| **Impact Result Viewer** | Tampilkan hasil simulasi | Table + graph + severity indicator |
| **Affected Assets List** | Daftar aset yang terdampak | Sortable table, filter, export |
| **Risk Score Display** | Tampilkan skor risiko (Critical/High/Low) | Color-coded badges, progress bar |

### UX Flow

```
User (Data Engineer / Steward)
    │
    ├── 1. Buka Simulation Page
    │
    ├── 2. Pilih Skenario
    │   ├── "Apa yang terjadi jika tabel X dihapus?"
    │   ├── "Apa yang terjadi jika kolom Y berubah tipe?"
    │   └── "Apa yang terjadi jika pipeline Z di-stop?"
    │
    ├── 3. Konfigurasi Parameter
    │   ├── Target: Tabel/Kolom/Pipeline
    │   ├── Action: Drop/Modify/Stop
    │   └── Scope: Immediate / All downstream
    │
    ├── 4. Run Simulation
    │   └── Loading: "Menganalisis dampak..."
    │
    └── 5. Lihat Hasil
        ├── Blast Radius Map (visual graph)
        ├── Affected Assets Table
        ├── Risk Score (Critical/95, High/70, Low/20)
        └── Recommendation ("Adjust null constraints...")
```

### FE Challenges

| Challenge | Solusi |
|-----------|--------|
| **Graph visualization kompleks** | D3.js / vis.js / sigma.js untuk blast radius |
| **Real-time simulation** | Async processing dengan loading state |
| **Large dependency graph** | Lazy loading, pagination, virtual scroll |
| **What-if scenario modeling** | State machine untuk simulasi |
| **Risk scoring UI** | Color-coded components, accessible |

### Component Architecture

```
pages/
├── simulation/
│   ├── index.vue                 # Simulation dashboard
│   ├── [scenario]/
│   │   ├── configure.vue         # Scenario configuration
│   │   ├── results.vue           # Simulation results
│   │   └── blast-radius.vue      # Visual blast radius
│   └── components/
│       ├── BlastRadiusGraph.vue  # D3.js/vis.js graph
│       ├── WhatIfBuilder.vue     # Scenario builder form
│       ├── ImpactTable.vue       # Affected assets table
│       ├── RiskScoreCard.vue     # Risk score display
│       └── SimulationTimeline.vue # Timeline perubahan
```

### Tech Stack for Simulation

```
Graph Visualization:
├── D3.js — Flexible, manual control
├── vis.js — Network graph, easier API
├── sigma.js — Performance untuk large graph
└── Apache ECharts — Rich charts + graph

State Management:
├── Pinia — Vue 3 state management
└── State machine pattern untuk simulasi flow

Real-time:
├── WebSocket — Live status updates
└── Server-Sent Events (SSE) — Simpler alternative
```

---

## Summary

NDH 2026 adalah proyek **enterprise-scale data governance** untuk Telkomsel dengan scope yang sangat luas. Dari perspektif Frontend Engineer, tantangan utamanya adalah:

1. **Registration Data Contract Policy** — Multi-step wizard, real-time agent status, contract state management
2. **Simulation Engine** — Complex graph visualization, what-if scenario modeling, risk scoring UI

Kedua fitur ini membutuhkan kombinasi **form handling**, **real-time updates**, dan **advanced visualization** — technically challenging tapi very interesting untuk di-build.

---

*Last updated: 2026-09-27*
*Sources: Proposal NDH 2026, Pra Kom NDH 2026*
