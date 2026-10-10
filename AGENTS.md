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
│   ├── analyses/               #   Analysis pages (comparisons, synthesis)
│   ├── learning/               #   Learning paths and skill development
│   ├── career/                 #   Career goals, skills, portfolio
│   ├── projects/               #   Active and past projects
│   ├── journal/                #   Daily journal and reflections
│   └── experiences/            #   Life experiences and timeline
├── scripts/                    # Git workflow helper scripts
│   ├── sync.sh                 #   Push/pull/status wrapper
│   ├── search.sh               #   Search across wiki
│   ├── health.sh               #   Lint/health check
│   └── new-source.sh           #   Template for new sources
└── AGENTS.md                   # This file
```

## Linked Repositories

External code repos this wiki tracks. Read them for ingest/status; never commit
to them from here — code changes happen in the repo, wiki only records state.

| Project | Path | Wiki page |
|---|---|---|
| AskVue (Nuxt 4, kendaraan belajar Vue) | `/Users/apple/Documents/work/my_project/askvue` | `wiki/projects/askvue.md` |
| my-portfolio (portfolio web) | `/Users/apple/Documents/work/my_project/my-portfolio` | (dicatat di log) |

Other projects live under `/Users/apple/Documents/work/my_project/`
(`AR-Interior-AI`, `be-hiring-platform`, `fe-hiring-platform`, `bwa`, `nuxt-docs`,
`silabus`, `vue`, …) — add a row + wiki page when one becomes relevant.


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
8. Move the processed raw documents to '/archives' folder.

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

### Learning

When the user wants to track learning progress:

1. Create or update learning path pages in `wiki/learning/`
2. Link to relevant concepts and sources
3. Track skill development and milestones
4. Update career goals and portfolio

### Career

When the user wants to manage career development:

1. Create or update career goal pages in `wiki/career/`
2. Track skills, achievements, and portfolio items
3. Link to relevant projects and experiences
4. Update learning paths based on career needs

### Projects

When the user wants to manage projects:

1. Create or update project pages in `wiki/projects/`
2. Track project status, goals, and outcomes
3. Link to relevant sources, concepts, and experiences
4. Archive completed projects

### Journal

When the user wants to journal or reflect:

1. Create daily/weekly journal entries in `wiki/journal/`
2. Capture thoughts, ideas, and reflections
3. Link to relevant experiences and learning
4. Track personal growth and insights

### Experiences

When the user wants to record life experiences:

1. Create experience pages in `wiki/experiences/`
2. Document timeline of events and milestones
3. Link to relevant learning, career, and project pages
4. Capture lessons learned and personal growth

## Wiki Page Conventions

### Frontmatter

All wiki pages should include YAML frontmatter:

```yaml
---
title: Page Title
type: source | entity | concept | analysis | learning | career | project | journal | experience
created: YYYY-MM-DD
updated: YYYY-MM-DD
tags: [tag1, tag2]
sources: [source-filename.md]
related: [other-page.md]
status: active | completed | archived
priority: high | medium | low
---
```

### Linking

Use standard markdown links: `[Page Name](../type/page-name.md)` or `[Display Text](relative-path.md)`

### Naming

- Source pages: match the source filename (e.g., `article-title.md`)
- Entity pages: use the entity's common name (e.g., `Andrej Karpathy.md`)
- Concept pages: use lowercase-kebab-case (e.g., `retrieval-augmented-generation.md`)
- Analysis pages: use descriptive titles (e.g., `rag-vs-wiki-comparison.md`)
- Learning pages: use skill/topic name (e.g., `vuejs-fundamentals.md`)
- Career pages: use goal/milestone name (e.g., `frontend-developer.md`)
- Project pages: use project name (e.g., `personal-portfolio.md`)
- Journal pages: use date format (e.g., `2026-09-13.md`)
- Experience pages: use event/milestone name (e.g., `first-job.md`)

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

## Learning
- [[learning-path-name]] - Skill or topic being learned

## Career
- [[career-goal-name]] - Career objective or milestone

## Projects
- [[project-name]] - Project status and description

## Journal
- [[journal-entry-date]] - Daily/weekly reflection

## Experiences
- [[experience-name]] - Life event or milestone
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

## [YYYY-MM-DD] learning | Skill/Topic
Updated learning path for [skill/topic]. Added 2 new concepts, linked to 3 sources.

## [YYYY-MM-DD] career | Goal/Milestone
Updated career goal for [goal]. Added 2 new skills, linked to 1 project.

## [YYYY-MM-DD] projects | Project Name
Updated project status for [project]. Added 2 new milestones, linked to 3 sources.

## [YYYY-MM-DD] journal | Date
Created daily journal entry. Captured 3 key insights, linked to 2 experiences.

## [YYYY-MM-DD] experiences | Event/Milestone
Recorded experience: [event]. Linked to 2 learning paths, 1 career goal.
```

The prefix format makes the log parseable with unix tools: `grep "^## \[" wiki/log.md`

## Tips

- The wiki is a git repo of markdown files. Version history is free.
- Use `scripts/health.sh` to check wiki health (orphans, broken links).
- Good answers can be filed back into the wiki as new pages.
- The wiki compounds: every source and every question makes it richer.
- Sync with `scripts/sync.sh push` and `scripts/sync.sh pull`.
