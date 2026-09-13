#!/bin/bash
# Create a new source file with template
# Usage: ./scripts/new-source.sh "source-name"

NAME="$1"
DATE=$(date +%Y-%m-%d)
cd "$(dirname "$0")/.."

if [ -z "$NAME" ]; then
    echo "Usage: $0 <source-name>"
    echo ""
    echo "Example: $0 'rag-paper-2024'"
    exit 1
fi

# Slugify name
SLUG=$(echo "$NAME" | tr '[:upper:]' '[:lower:]' | sed 's/ /-/g' | sed 's/[^a-z0-9-]//g')

# Create source file
cat > "raw/${SLUG}.md" << EOF
---
title: "${NAME}"
type: source
created: ${DATE}
tags: []
---

# ${NAME}

_Paste or write source content here._
EOF

echo "Created raw/${SLUG}.md"
echo ""
echo "Next steps:"
echo "  1. Edit raw/${SLUG}.md with the source content"
echo "  2. Ask LLM to ingest it:"
echo "     'Ingest raw/${SLUG}.md into the wiki'"
