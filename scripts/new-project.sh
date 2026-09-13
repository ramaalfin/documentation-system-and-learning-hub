#!/bin/bash
# Create a new project with template
# Usage: ./scripts/new-project.sh "project-name"

NAME="$1"
DATE=$(date +%Y-%m-%d)
cd "$(dirname "$0")/.."

if [ -z "$NAME" ]; then
    echo "Usage: $0 <project-name>"
    echo ""
    echo "Example: $0 'personal-portfolio'"
    exit 1
fi

# Slugify name
SLUG=$(echo "$NAME" | tr '[:upper:]' '[:lower:]' | sed 's/ /-/g' | sed 's/[^a-z0-9-]//g')

# Check if project already exists
if [ -f "wiki/projects/${SLUG}.md" ]; then
    echo "Project ${SLUG} already exists."
    echo "Edit it directly: wiki/projects/${SLUG}.md"
    exit 1
fi

# Create project
cat > "wiki/projects/${SLUG}.md" << EOF
---
title: "${NAME}"
type: project
created: ${DATE}
updated: ${DATE}
tags: []
status: planning
priority: medium
related: []
---

# ${NAME}

## Overview

Brief description of the project...

## Goals

- [ ] Goal 1
- [ ] Goal 2
- [ ] Goal 3

## Timeline

- Start Date: ${DATE}
- End Date: YYYY-MM-DD
- Status: Planning/In Progress/Completed/On Hold

## Milestones

### Milestone 1 (Date)
- [ ] Task 1
- [ ] Task 2
- Status: Not Started/In Progress/Completed

### Milestone 2 (Date)
- [ ] Task 1
- [ ] Task 2
- Status: Not Started/In Progress/Completed

## Resources

- [Resource 1](link)
- [Resource 2](link)

## Technologies

- Tech 1
- Tech 2
- Tech 3

## Lessons Learned

1. Lesson 1
2. Lesson 2
3. Lesson 3

## Related

- [[source-1]]
- [[concept-1]]
- [[learning-path-1]]
- [[experience-1]]
EOF

echo "Created wiki/projects/${SLUG}.md"
echo ""
echo "Next steps:"
echo "  1. Edit wiki/projects/${SLUG}.md with your project details"
echo "  2. Ask LLM to help you plan:"
echo "     'Help me plan my project ${NAME}'"