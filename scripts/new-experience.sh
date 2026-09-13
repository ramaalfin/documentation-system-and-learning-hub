#!/bin/bash
# Create a new experience with template
# Usage: ./scripts/new-experience.sh "experience-name"

NAME="$1"
DATE=$(date +%Y-%m-%d)
cd "$(dirname "$0")/.."

if [ -z "$NAME" ]; then
    echo "Usage: $0 <experience-name>"
    echo ""
    echo "Example: $0 'first-job'"
    exit 1
fi

# Slugify name
SLUG=$(echo "$NAME" | tr '[:upper:]' '[:lower:]' | sed 's/ /-/g' | sed 's/[^a-z0-9-]//g')

# Check if experience already exists
if [ -f "wiki/experiences/${SLUG}.md" ]; then
    echo "Experience ${SLUG} already exists."
    echo "Edit it directly: wiki/experiences/${SLUG}.md"
    exit 1
fi

# Create experience
cat > "wiki/experiences/${SLUG}.md" << EOF
---
title: "${NAME}"
type: experience
created: ${DATE}
updated: ${DATE}
tags: []
status: completed
priority: medium
related: []
---

# ${NAME}

## Overview

Brief description of the experience...

## Timeline

- Start Date: YYYY-MM-DD
- End Date: YYYY-MM-DD
- Duration: X weeks/months/years

## Context

- Where: Location/Setting
- Who: People involved
- What: Main activities

## Key Events

### Event 1 (Date)
- Description: ...
- Impact: ...

### Event 2 (Date)
- Description: ...
- Impact: ...

## Lessons Learned

1. Lesson 1
2. Lesson 2
3. Lesson 3

## Skills Developed

- Skill 1
- Skill 2
- Skill 3

## Impact

- Personal Growth: ...
- Career Impact: ...
- Relationships: ...

## Related

- [[learning-path-1]]
- [[career-goal-1]]
- [[project-1]]
- [[journal-entry-1]]
EOF

echo "Created wiki/experiences/${SLUG}.md"
echo ""
echo "Next steps:"
echo "  1. Edit wiki/experiences/${SLUG}.md with your experience details"
echo "  2. Ask LLM to help you reflect:"
echo "     'Help me reflect on my ${NAME} experience'"