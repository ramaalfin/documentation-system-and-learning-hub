#!/bin/bash
# Create a new journal entry with template
# Usage: ./scripts/new-journal.sh [date]
# If no date provided, uses today's date

DATE="${1:-$(date +%Y-%m-%d)}"
cd "$(dirname "$0")/.."

# Check if journal entry already exists
if [ -f "wiki/journal/${DATE}.md" ]; then
    echo "Journal entry for ${DATE} already exists."
    echo "Edit it directly: wiki/journal/${DATE}.md"
    exit 1
fi

# Create journal entry
cat > "wiki/journal/${DATE}.md" << EOF
---
title: "Journal Entry - ${DATE}"
type: journal
created: ${DATE}
updated: ${DATE}
tags: []
status: completed
priority: low
related: []
---

# Journal Entry - ${DATE}

## Mood

- Overall: 😊/😐/😞
- Energy: High/Medium/Low
- Focus: High/Medium/Low

## Accomplishments

- [ ] Accomplishment 1
- [ ] Accomplishment 2
- [ ] Accomplishment 3

## Challenges

- Challenge 1
- Challenge 2

## Insights

1. Insight 1
2. Insight 2
3. Insight 3

## Ideas

- Idea 1
- Idea 2
- Idea 3

## Learning

- What I learned today: ...
- What I want to learn tomorrow: ...

## Gratitude

- Thankful for 1: ...
- Thankful for 2: ...
- Thankful for 3: ...

## Tomorrow's Plan

- [ ] Plan 1
- [ ] Plan 2
- [ ] Plan 3

## Related

- [[experience-1]]
- [[learning-path-1]]
- [[project-1]]
EOF

echo "Created wiki/journal/${DATE}.md"
echo ""
echo "Next steps:"
echo "  1. Edit wiki/journal/${DATE}.md with your thoughts"
echo "  2. Ask LLM to help you reflect:"
echo "     'Help me reflect on today's journal entry'"