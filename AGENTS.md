# LLM Wiki Schema

This document instructs the LLM agent on how to maintain the wiki. Based on Andrej Karpathy's [LLM Wiki pattern](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f).

## Architecture

Three layers:

1. **Raw sources** (`raw/`) - Immutable source documents. You read from them but never modify them.
2. **The wiki** (`wiki/`) - LLM-generated markdown files. You create and maintain all of this.
3. **This schema** (`AGENTS.md`) - Instructions for how you operate. Co-evolved with the user.

## Directory Structure

```
.
├── raw/                        # Source documents (user writes, LLM reads only)
│   ├── assets/                 #   Images and attachments
│   └── *.md / *.pdf            #   Source files
├── wiki/                       # LLM-maintained knowledge base
│   ├── index.md                #   Content-oriented catalog
│   ├── log.md                  #   Chronological operation log
│   ├── overview.md             #   High-level wiki overview
│   ├── conventions.md          #   User preferences and conventions
│   ├── sources/                #   Summary pages for each source
│   ├── entities/               #   Entity pages (people, orgs, tools)
│   ├── concepts/               #   Concept pages (theories, methods)
│   └── analyses/               #   Analysis pages (comparisons, synthesis)
├── scripts/                    # Git workflow helper scripts
│   ├── sync.sh                 #   Push/pull/status wrapper
│   ├── search.sh               #   Search across wiki
│   ├── health.sh               #   Lint/health check
│   └── new-source.sh           #   Template for new sources
└── AGENTS.md                   # This file
```

## Workflows

### Ingest

When the user asks to ingest a source:

1. Read the source file(s) from `raw/`
2. Discuss key takeaways with the user
3. Create a summary page in `wiki/sources/`
4. Create or update relevant entity pages in `wiki/entities/`
5. Create or update relevant concept pages in `wiki/concepts/`
6. Update `wiki/index.md` with the new entry
7. Append to `wiki/log.md` with timestamp

A single source may touch 10-15 wiki pages.

### Query

When the user asks a question:

1. Read `wiki/index.md` to find relevant pages
2. Read the relevant wiki pages
3. Synthesize an answer with citations
4. Suggest filing valuable answers back as new wiki pages

### Lint

When the user asks to health-check the wiki:

1. Check for contradictions between pages
2. Check for stale claims superseded by newer sources
3. Check for orphan pages with no inbound links
4. Check for important concepts lacking their own page
5. Check for missing cross-references
6. Report findings and suggest fixes

## Wiki Page Conventions

### Frontmatter

All wiki pages should include YAML frontmatter:

```yaml
---
title: Page Title
type: source | entity | concept | analysis
created: YYYY-MM-DD
updated: YYYY-MM-DD
tags: [tag1, tag2]
sources: [source-filename.md]
related: [other-page.md]
---
```

### Linking

Use standard markdown links: `[Page Name](../type/page-name.md)` or `[Display Text](relative-path.md)`

### Naming

- Source pages: match the source filename (e.g., `article-title.md`)
- Entity pages: use the entity's common name (e.g., `Andrej Karpathy.md`)
- Concept pages: use lowercase-kebab-case (e.g., `retrieval-augmented-generation.md`)
- Analysis pages: use descriptive titles (e.g., `rag-vs-wiki-comparison.md`)

## Index Format

`wiki/index.md` is content-oriented. Each entry:

```markdown
## Sources
- [[source-name]] - One-line summary (YYYY-MM-DD)

## Entities
- [[entity-name]] - Role or description

## Concepts
- [[concept-name]] - Brief definition

## Analyses
- [[analysis-name]] - What it compares or explores
```

## Log Format

`wiki/log.md` is chronological. Each entry starts with a consistent prefix:

```markdown
## [YYYY-MM-DD] ingest | Source Title
Processed raw/filename.md. Created summary, updated 5 entity pages, 3 concept pages.

## [YYYY-MM-DD] query | Question asked
Synthesized answer from 4 wiki pages. Filed as analyses/new-analysis.md.

## [YYYY-MM-DD] lint | Health check
Found 2 orphan pages, 1 contradiction, 3 missing cross-references.
```

The prefix format makes the log parseable with unix tools: `grep "^## \[" wiki/log.md`

## Tips

- The wiki is a git repo of markdown files. Version history is free.
- Use `scripts/health.sh` to check wiki health (orphans, broken links).
- Good answers can be filed back into the wiki as new pages.
- The wiki compounds: every source and every question makes it richer.
- Sync with `scripts/sync.sh push` and `scripts/sync.sh pull`.
