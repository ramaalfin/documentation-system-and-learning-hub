#!/usr/bin/env bash
# Build CV PDF from wiki/career/CV_FE_Rama_Alfin.md
# Requires: pandoc, pdftotext (poppler), Google Chrome
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$ROOT/wiki/career/CV_FE_Rama_Alfin.md"
OUT="${1:-$HOME/Documents/me/CV_FE_Rama_Alfin.pdf}"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

# 1. Extract body (skip YAML frontmatter handled below; cut at accuracy notes)
awk '/^## Rama Alfin Baehaqi/{f=1} /^## Catatan Akurasi/{f=0} f && $0 !~ /^---$/' "$SRC" > "$WORK/cv-body.md"

# 2. Print CSS (A4, single column, ▸ list markers)
cat > "$WORK/cv.css" << 'EOF'
@page { size: A4; margin: 11mm 13mm; }
* { box-sizing: border-box; }
body { font-family: "Helvetica Neue", Helvetica, Arial, sans-serif; font-size: 10pt; line-height: 1.3; color: #111; margin: 0; }
h2 { text-align: center; font-size: 21pt; font-weight: 700; margin: 0 0 1px; letter-spacing: .02em; }
h2 + p { text-align: center; font-size: 12pt; color: #222; margin: 0 0 2px; }
h2 + p + p { text-align: center; font-size: 9pt; color: #444; margin: 0 0 10px; }
h3 { font-size: 10.2pt; text-transform: uppercase; letter-spacing: .1em; font-weight: 700;
     border-bottom: 1.4px solid #111; padding-bottom: 2px; margin: 12px 0 6px; break-after: avoid; }
p { margin: 4px 0; }
ul { list-style: none; margin: 5px 0; padding-left: 15px; }
li { margin: 3px 0; break-inside: avoid; position: relative; }
li::before { content: "▸ "; position: absolute; left: -14px; color: #111; }
strong { font-weight: 650; }
a { color: #111; text-decoration: none; }
code { font-family: Menlo, monospace; font-size: 8.8pt; background: #f2f2f2; padding: 0 2px; border-radius: 2px; }
table { width: 100%; border-collapse: collapse; margin: 6px 0; font-size: 9.6pt; }
thead { display: none; }
td { padding: 3px 6px; vertical-align: top; border: none; }
tr { border-bottom: .5px solid #e2e2e2; }
td:first-child { width: 132px; font-weight: 650; white-space: nowrap; }
EOF

# 3. Markdown -> HTML (drop pandoc title block)
pandoc "$WORK/cv-body.md" -f markdown -t html5 -s \
  --metadata title="Rama Alfin Baehaqi" -c "$WORK/cv.css" -o "$WORK/cv.html"
python3 - "$WORK/cv.html" << 'PYEOF'
import re, sys
p = sys.argv[1]
s = open(p).read()
s = re.sub(r'<header id="title-block-header">.*?</header>', '', s, flags=re.S)
open(p, 'w').write(s)
PYEOF

# 4. HTML -> PDF
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  --headless=new --disable-gpu --no-sandbox \
  --user-data-dir="$WORK/chrome-profile" \
  --no-pdf-header-footer \
  --print-to-pdf="$WORK/cv.pdf" "file://$WORK/cv.html" 2>/dev/null

# 5. Backup existing + install
if [ -f "$OUT" ]; then
  cp "$OUT" "${OUT%.pdf}_prev-$(date +%Y-%m-%d).pdf"
fi
cp "$WORK/cv.pdf" "$OUT"
echo "Built: $OUT ($(pdfinfo "$OUT" | awk '/^Pages/{print $2}') pages)"
