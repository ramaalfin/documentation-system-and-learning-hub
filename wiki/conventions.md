---
title: Conventions
type: conventions
created: 2026-09-13
updated: 2026-09-13
tags: [conventions, preferences]
---

# Conventions

Your operating preferences and conventions for the wiki. Edit this file to tell the LLM how you want it to work.

## Source Processing

- **Ingest pace**: One source at a time (recommended) or batch
- **Discussion**: Discuss key takeaways before writing
- **Depth**: Brief summaries vs. detailed analysis

## Output Preferences

- **Citations**: Always cite sources when answering queries
- **Format**: Markdown pages, comparison tables, or other formats
- **Language**: Default language for wiki pages

## Naming

- **Entities**: Full name (e.g., "Andrej Karpathy") or handle (e.g., "@karpathy")
- **Concepts**: Descriptive names (e.g., "retrieval-augmented-generation")
- **Tags**: Your preferred tag taxonomy

## Workflow

- **Sync**: Use `scripts/sync.sh push` to save changes, `scripts/sync.sh pull` to get updates
- **Search**: Use `scripts/search.sh "keyword"` to find content
- **Health**: Use `scripts/health.sh` to check for orphans and broken links
- **New source**: Use `scripts/new-source.sh "name"` to create template

---

_Update this file as you develop your preferences._
