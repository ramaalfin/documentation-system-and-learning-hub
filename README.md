# Documentation System & Learning Hub

A personal knowledge base built using the [LLM Wiki pattern](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f) by Andrej Karpathy. Enhanced as a "Second Brain" for learning, career development, and life management. Git-based, no vendor lock-in.

## Quick Start

1. **Clone this repo** to your device
2. **Add sources** to `raw/` (articles, papers, notes)
3. **Ask the LLM** to ingest them - it builds and maintains the wiki automatically
4. **Sync with GitHub** - access from any device via GitHub Mobile

## Structure

```
.
├── raw/                    # Your source documents (immutable)
│   └── assets/             #   Images and attachments
├── wiki/                   # LLM-maintained knowledge base
│   ├── index.md            #   Content catalog
│   ├── log.md              #   Operation history
│   ├── overview.md         #   Wiki overview
│   ├── conventions.md      #   Your preferences
│   ├── sources/            #   Source summaries
│   ├── entities/           #   People, orgs, tools
│   ├── concepts/           #   Theories, methods
│   ├── analyses/           #   Comparisons, synthesis
│   ├── learning/           #   Learning paths and skill development
│   ├── career/             #   Career goals, skills, portfolio
│   ├── projects/           #   Active and past projects
│   ├── journal/            #   Daily journal and reflections
│   └── experiences/        #   Life experiences and timeline
├── scripts/                # Helper scripts
│   ├── sync.sh             #   Push/pull/status
│   ├── search.sh           #   Search wiki
│   ├── health.sh           #   Health check
│   ├── new-source.sh       #   New source template
│   ├── new-journal.sh      #   New journal entry template
│   ├── new-learning.sh     #   New learning path template
│   ├── new-project.sh      #   New project template
│   ├── new-experience.sh   #   New experience template
│   └── new-career.sh       #   New career goal template
└── AGENTS.md               # LLM instructions (the schema)
```

## How It Works

The wiki has three layers:

1. **Raw sources** - Documents you add. Never modified by the LLM.
2. **The wiki** - Markdown files created and maintained by the LLM.
3. **The schema** (`AGENTS.md`) - Instructions that tell the LLM how to operate.

## Commands

### LLM Commands (just talk naturally)
- "Ingest this article" → processes source, creates wiki pages
- "What do I know about X?" → queries wiki, synthesizes answer
- "Health check the wiki" → finds orphans, contradictions, gaps
- "Create a journal entry for today" → creates daily journal
- "Help me plan my learning path for X" → creates learning goal
- "Start a new project for X" → creates project plan
- "Record my experience with X" → creates experience page
- "Set a career goal for X" → creates career objective

### Git Commands (via scripts)
```bash
# Save changes to GitHub
./scripts/sync.sh push

# Get latest changes
./scripts/sync.sh pull

# Check status
./scripts/sync.sh status

# Search the wiki
./scripts/search.sh "keyword"

# Health check
./scripts/health.sh

# Create new source template
./scripts/new-source.sh "source-name"

# Create new journal entry
./scripts/new-journal.sh [date]

# Create new learning path
./scripts/new-learning.sh "learning-path-name"

# Create new project
./scripts/new-project.sh "project-name"

# Create new experience
./scripts/new-experience.sh "experience-name"

# Create new career goal
./scripts/new-career.sh "career-goal-name"
```

## Sync Across Devices

### Mac/Linux
```bash
git clone <your-repo-url>
cd "Documentation System & Learning Hub"
./scripts/sync.sh pull
```

### Android (GitHub Mobile)
1. Install [GitHub Mobile](https://play.google.com/store/apps/details?id=com.github.android)
2. Sign in with your GitHub account
3. Browse your wiki files directly

### Other Devices
- **iOS**: Use Working Copy (Git client) or GitHub Mobile
- **Web**: Visit your GitHub repo directly

## Learn More

- [LLM Wiki Pattern](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f)
- [GitHub Mobile](https://github.com/mobile) - Access from Android/iOS
- [Awesome LLM Wiki](https://github.com/gavischneider/awesome-llm-wiki) - Community implementations
