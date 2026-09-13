#!/bin/bash
# Create a new career goal with template
# Usage: ./scripts/new-career.sh "career-goal-name"

NAME="$1"
DATE=$(date +%Y-%m-%d)
cd "$(dirname "$0")/.."

if [ -z "$NAME" ]; then
    echo "Usage: $0 <career-goal-name>"
    echo ""
    echo "Example: $0 'frontend-developer'"
    exit 1
fi

# Slugify name
SLUG=$(echo "$NAME" | tr '[:upper:]' '[:lower:]' | sed 's/ /-/g' | sed 's/[^a-z0-9-]//g')

# Check if career goal already exists
if [ -f "wiki/career/${SLUG}.md" ]; then
    echo "Career goal ${SLUG} already exists."
    echo "Edit it directly: wiki/career/${SLUG}.md"
    exit 1
fi

# Create career goal
cat > "wiki/career/${SLUG}.md" << EOF
---
title: "${NAME}"
type: career
created: ${DATE}
updated: ${DATE}
tags: []
status: active
priority: medium
related: []
---

# ${NAME}

## Objective

Brief description of career goal...

## Timeline

- Start Date: ${DATE}
- Target Date: YYYY-MM-DD
- Status: On Track/Behind/Ahead

## Skills Required

### Technical Skills
- [ ] Skill 1
- [ ] Skill 2
- [ ] Skill 3

### Soft Skills
- [ ] Skill 1
- [ ] Skill 2
- [ ] Skill 3

## Action Plan

### Short-term (0-3 months)
- [ ] Action 1
- [ ] Action 2

### Medium-term (3-12 months)
- [ ] Action 1
- [ ] Action 2

### Long-term (1+ years)
- [ ] Action 1
- [ ] Action 2

## Portfolio Items

- [[project-name-1]]
- [[project-name-2]]

## Learning Paths

- [[learning-path-1]]
- [[learning-path-2]]

## Experiences

- [[experience-1]]
- [[experience-2]]

## Notes

Additional notes and reflections...
EOF

echo "Created wiki/career/${SLUG}.md"
echo ""
echo "Next steps:"
echo "  1. Edit wiki/career/${SLUG}.md with your career goals"
echo "  2. Ask LLM to help you plan:"
echo "     'Help me plan my career path for ${NAME}'"