---
title: Wiki Overview
type: overview
created: 2026-09-13
updated: 2026-09-13
tags: [overview, meta]
---

# Documentation System & Learning Hub

A personal knowledge base built and maintained by an LLM, following the [LLM Wiki pattern](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f).

## How It Works

**Three layers:**

1. **Raw sources** (`raw/`) - Your curated collection of documents. Immutable.
2. **The wiki** (`wiki/`) - LLM-generated markdown files. The knowledge base.
3. **The schema** (`AGENTS.md`) - Instructions for how the LLM maintains the wiki.

## Workflows

- **Ingest** - Add a source to `raw/`, ask the LLM to process it. It creates summaries, updates entities, concepts, and cross-references.
- **Query** - Ask questions. The LLM reads the wiki and synthesizes answers with citations.
- **Lint** - Periodic health checks for contradictions, orphans, and missing links.

## Browsing

- Follow markdown links between pages
- Use `scripts/search.sh` to find content
- Run `scripts/health.sh` to check wiki health
- View commit history with `scripts/sync.sh log`

## Stats

| Metric | Count |
|--------|-------|
| Sources | 0 |
| Entities | 0 |
| Concepts | 0 |
| Analyses | 0 |
| Total pages | 4 (this file + index + log + conventions) |
