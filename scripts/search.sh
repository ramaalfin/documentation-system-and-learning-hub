#!/bin/bash
# Search across wiki pages
# Usage: ./scripts/search.sh "keyword" [scope]
# Scopes: all (default), sources, entities, concepts, analyses

QUERY="$1"
SCOPE="${2:-all}"
cd "$(dirname "$0")/.."

if [ -z "$QUERY" ]; then
    echo "Usage: $0 <keyword> [scope]"
    echo ""
    echo "Scopes: all, sources, entities, concepts, analyses, learning, career, projects, journal, experiences"
    exit 1
fi

echo "=== Searching wiki for: $QUERY ==="
echo ""

case $SCOPE in
    sources)
        grep -rni "$QUERY" wiki/sources/ --include="*.md" 2>/dev/null || echo "No results."
        ;;
    entities)
        grep -rni "$QUERY" wiki/entities/ --include="*.md" 2>/dev/null || echo "No results."
        ;;
    concepts)
        grep -rni "$QUERY" wiki/concepts/ --include="*.md" 2>/dev/null || echo "No results."
        ;;
    analyses)
        grep -rni "$QUERY" wiki/analyses/ --include="*.md" 2>/dev/null || echo "No results."
        ;;
    learning)
        grep -rni "$QUERY" wiki/learning/ --include="*.md" 2>/dev/null || echo "No results."
        ;;
    career)
        grep -rni "$QUERY" wiki/career/ --include="*.md" 2>/dev/null || echo "No results."
        ;;
    projects)
        grep -rni "$QUERY" wiki/projects/ --include="*.md" 2>/dev/null || echo "No results."
        ;;
    journal)
        grep -rni "$QUERY" wiki/journal/ --include="*.md" 2>/dev/null || echo "No results."
        ;;
    experiences)
        grep -rni "$QUERY" wiki/experiences/ --include="*.md" 2>/dev/null || echo "No results."
        ;;
    all)
        grep -rni "$QUERY" wiki/ --include="*.md" 2>/dev/null | head -30
        echo ""
        echo "Total matches: $(grep -rni "$QUERY" wiki/ --include="*.md" 2>/dev/null | wc -l)"
        ;;
    *)
        echo "Unknown scope: $SCOPE"
        echo "Available: all, sources, entities, concepts, analyses, learning, career, projects, journal, experiences"
        ;;
esac
