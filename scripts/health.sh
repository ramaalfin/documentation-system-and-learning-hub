#!/bin/bash
# Wiki health check - find orphans, broken links, and stats
# Usage: ./scripts/health.sh

cd "$(dirname "$0")/.."

echo "=== Wiki Health Check ==="
echo ""

# Stats
echo "Stats:"
SOURCES=$(find wiki/sources -name '*.md' 2>/dev/null | wc -l | tr -d ' ')
ENTITIES=$(find wiki/entities -name '*.md' 2>/dev/null | wc -l | tr -d ' ')
CONCEPTS=$(find wiki/concepts -name '*.md' 2>/dev/null | wc -l | tr -d ' ')
ANALYSES=$(find wiki/analyses -name '*.md' 2>/dev/null | wc -l | tr -d ' ')
LEARNING=$(find wiki/learning -name '*.md' 2>/dev/null | wc -l | tr -d ' ')
CAREER=$(find wiki/career -name '*.md' 2>/dev/null | wc -l | tr -d ' ')
PROJECTS=$(find wiki/projects -name '*.md' 2>/dev/null | wc -l | tr -d ' ')
JOURNAL=$(find wiki/journal -name '*.md' 2>/dev/null | wc -l | tr -d ' ')
EXPERIENCES=$(find wiki/experiences -name '*.md' 2>/dev/null | wc -l | tr -d ' ')
TOTAL=$(find wiki/ -name '*.md' | wc -l | tr -d ' ')

echo "  Sources:      $SOURCES"
echo "  Entities:     $ENTITIES"
echo "  Concepts:     $CONCEPTS"
echo "  Analyses:     $ANALYSES"
echo "  Learning:     $LEARNING"
echo "  Career:       $CAREER"
echo "  Projects:     $PROJECTS"
echo "  Journal:      $JOURNAL"
echo "  Experiences:  $EXPERIENCES"
echo "  Total:        $TOTAL"
echo ""

# Orphan pages (no inbound links)
echo "Orphan pages (no links pointing to them):"
ORPHAN_COUNT=0
for dir in wiki/sources wiki/entities wiki/concepts wiki/analyses wiki/learning wiki/career wiki/projects wiki/journal wiki/experiences; do
    [ -d "$dir" ] || continue
    for f in "$dir"/*.md; do
        [ -f "$f" ] || continue
        basename="${f##*/}"
        name="${basename%.md}"
        if ! grep -rq "$name" wiki/ --include="*.md" 2>/dev/null; then
            echo "  - $basename"
            ORPHAN_COUNT=$((ORPHAN_COUNT + 1))
        fi
    done
done
if [ "$ORPHAN_COUNT" -eq 0 ]; then
    echo "  (none found)"
fi
echo ""

# Potentially broken links
echo "Potentially broken links:"
BROKEN_COUNT=0
grep -roh '\[\[.*\]\]' wiki/ --include="*.md" 2>/dev/null | sort -u | while read -r link; do
    target="${link#\[}["
    target="${target%\]}"
    target="${target%%|*}"
    if [ ! -f "wiki/sources/${target}.md" ] && \
       [ ! -f "wiki/entities/${target}.md" ] && \
       [ ! -f "wiki/concepts/${target}.md" ] && \
       [ ! -f "wiki/analyses/${target}.md" ] && \
       [ ! -f "wiki/${target}.md" ]; then
        echo "  - $link"
        BROKEN_COUNT=$((BROKEN_COUNT + 1))
    fi
done
if [ "$BROKEN_COUNT" -eq 0 ]; then
    echo "  (none found)"
fi
echo ""

# Pages without frontmatter
echo "Pages missing frontmatter:"
for f in wiki/**/*.md; do
    [ -f "$f" ] || continue
    if ! head -1 "$f" | grep -q "^---"; then
        echo "  - $f"
    fi
done
echo ""

echo "Health check complete."
