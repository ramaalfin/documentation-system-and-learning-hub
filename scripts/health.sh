#!/bin/bash
# Wiki health check - find orphans, broken links, and stats
# Usage: ./scripts/health.sh

cd "$(dirname "$0")/.." || exit 1

echo "=== Wiki Health Check ==="
echo ""

# Stats
echo "Stats:"
count() { find "$1" -name '*.md' 2>/dev/null | wc -l | tr -d ' '; }
SOURCES=$(count wiki/sources)
ENTITIES=$(count wiki/entities)
CONCEPTS=$(count wiki/concepts)
ANALYSES=$(count wiki/analyses)
LEARNING=$(count wiki/learning)
CAREER=$(count wiki/career)
PROJECTS=$(count wiki/projects)
JOURNAL=$(count wiki/journal)
EXPERIENCES=$(count wiki/experiences)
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

# Orphan pages (no inbound links from OTHER pages)
echo "Orphan pages (no links pointing to them):"
ORPHAN_COUNT=0
while IFS= read -r f; do
    name=$(basename "$f" .md)
    # cari nama di file lain saja (kecuali file itu sendiri)
    if ! find wiki -name '*.md' ! -path "$f" -exec grep -lF "$name" {} + 2>/dev/null | grep -q .; then
        echo "  - ${f##*/}"
        ORPHAN_COUNT=$((ORPHAN_COUNT + 1))
    fi
done < <(find wiki/sources wiki/entities wiki/concepts wiki/analyses wiki/learning \
               wiki/career wiki/projects wiki/journal wiki/experiences \
               -name '*.md' 2>/dev/null)
if [ "$ORPHAN_COUNT" -eq 0 ]; then
    echo "  (none found)"
fi
echo ""

# Broken links: tautan [[...]] di LUAR blok kode & inline code,
# mendukung alias (|x), anchor (#x), dan jalur relatif (../...)
echo "Potentially broken links:"
BROKEN_COUNT=0
while IFS= read -r f; do
    dir=$(dirname "$f")
    # strip fenced code blocks, lalu inline code, lalu ekstrak wikilink
    links=$(awk 'BEGIN{f=0} /^```/{f=!f; next} !f' "$f" \
            | sed -E 's/`[^`]*`//g' \
            | grep -oE '\[\[[^][]+\]\]' | sort -u)
    [ -z "$links" ] && continue
    # lewati scaffold template (placeholder by design) & catatan historis
    case "$f" in
        */template.md|wiki/log.md|wiki/journal/*) continue ;;
    esac
    while IFS= read -r link; do
        # buang dua kurung siku pembuka/penutup, alias, anchor
        target="${link#\[}"
        target="${target#\[}"
        target="${target%\]}"
        target="${target%\]}"
        target="${target%%|*}"
        target="${target%%#*}"
        [ -z "$target" ] && continue
        found=0
        if [[ "$target" == .* ]]; then
            # jalur relatif terhadap lokasi file
            tdir=$(dirname "$target")
            tbase=$(basename "$target")
            tbase="${tbase%.md}"
            if resolved=$(cd "$dir" 2>/dev/null && cd "$tdir" 2>/dev/null && pwd) \
               && [ -f "$resolved/$tbase.md" ]; then
                found=1
            fi
        else
            # coba relatif file dulu, lalu dari akar wiki, lalu path-root (path-link), lalu nama unik
            if [ -f "$dir/$target.md" ] || [ -f "$dir/$target" ]; then
                found=1
            elif [ -f "wiki/$target.md" ] || [ -f "wiki/$target" ]; then
                found=1
            elif [ -f "$target.md" ] || [ -f "$target" ]; then
                found=1
            elif [[ "$target" != */* ]] && find wiki -name "${target}.md" | grep -q .; then
                found=1
            fi
        fi
        if [ "$found" -eq 0 ]; then
            echo "  - [[$target]]  (di $f)"
            BROKEN_COUNT=$((BROKEN_COUNT + 1))
        fi
    done <<< "$links"
done < <(find wiki -name '*.md')
if [ "$BROKEN_COUNT" -eq 0 ]; then
    echo "  (none found)"
fi
echo ""

# Pages without frontmatter
echo "Pages missing frontmatter:"
MISSING_COUNT=0
while IFS= read -r f; do
    if ! head -1 "$f" | grep -q "^---"; then
        echo "  - $f"
        MISSING_COUNT=$((MISSING_COUNT + 1))
    fi
done < <(find wiki -name '*.md')
if [ "$MISSING_COUNT" -eq 0 ]; then
    echo "  (none found)"
fi
echo ""

echo "Health check complete."
