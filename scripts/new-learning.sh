#!/bin/bash
# Create a new learning path with template
# Usage: ./scripts/new-learning.sh "learning-path-name"

NAME="$1"
DATE=$(date +%Y-%m-%d)
cd "$(dirname "$0")/.."

if [ -z "$NAME" ]; then
    echo "Usage: $0 <learning-path-name>"
    echo ""
    echo "Example: $0 'vuejs-fundamentals'"
    exit 1
fi

# Slugify name
SLUG=$(echo "$NAME" | tr '[:upper:]' '[:lower:]' | sed 's/ /-/g' | sed 's/[^a-z0-9-]//g')

# Check if learning path already exists
if [ -f "wiki/learning/${SLUG}.md" ]; then
    echo "Learning path ${SLUG} already exists."
    echo "Edit it directly: wiki/learning/${SLUG}.md"
    exit 1
fi

# Create learning path
cat > "wiki/learning/${SLUG}.md" << EOF
---
title: "${NAME}"
type: learning
created: ${DATE}
updated: ${DATE}
tags: []
status: active
priority: medium
related: []
---

# ${NAME}

## Goals

- [ ] Goal 1
- [ ] Goal 2
- [ ] Goal 3

## Skills

### Skill 1
- Level: Beginner/Intermediate/Advanced
- Progress: 0%
- Resources: []
- Notes: ""

### Skill 2
- Level: Beginner/Intermediate/Advanced
- Progress: 0%
- Resources: []
- Notes: ""

## Milestones

- [ ] Milestone 1 (Date)
- [ ] Milestone 2 (Date)
- [ ] Milestone 3 (Date)

## Resources

- [Resource 1](link)
- [Resource 2](link)

## Notes

Additional notes and reflections...

## Related

- [[career-goal-name]]
- [[project-name]]
- [[concept-name]]
EOF

echo "Created wiki/learning/${SLUG}.md"
echo ""
echo "Next steps:"
echo "  1. Edit wiki/learning/${SLUG}.md with your learning goals"
echo "  2. Ask LLM to help you plan:"
echo "     'Help me plan my learning path for ${NAME}'"