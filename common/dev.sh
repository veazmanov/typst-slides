#!/usr/bin/env bash
# Live preview of a deck. Each deck folder has a link to this script.
#   ./dev.sh                 -> main.typ in this deck
#   ./dev.sh other.typ       -> another file in this deck
#   ./dev.sh build [file]    -> just write the PDF
set -euo pipefail
DECK="$(cd "$(dirname "$0")" && pwd)"   # the deck folder, also when run through its link
ROOT="$(dirname "$DECK")"               # the typst-slides folder
cd "$DECK"
export TYPST_FONT_PATHS="$ROOT/common/fonts"   # ETBembo lives here, no system install needed

if [[ "${1:-}" == "build" ]]; then
  typst compile --root "$ROOT" "${2:-main.typ}"
  exit
fi

FILE="${1:-main.typ}"
if command -v tinymist >/dev/null; then
  # Browser tab, one slide at a time: arrow keys to move, live reload on save
  pkill -f "tinymist preview" 2>/dev/null && sleep 0.5   # stop an old preview still holding the port
  exec tinymist preview --preview-mode slide --root "$ROOT" "$FILE"
else
  echo "tinymist not found (brew install tinymist) — falling back to typst watch + PDF viewer"
  exec typst watch --root "$ROOT" --open "$FILE"
fi
