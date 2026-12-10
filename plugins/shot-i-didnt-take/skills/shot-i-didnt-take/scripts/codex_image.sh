#!/usr/bin/env bash
# Generate one image with OpenAI's image model through the Codex CLI's built-in image tool.
#
# Usage: codex_image.sh PROMPT_FILE OUT_BASENAME [ASPECT]
#   OUT_BASENAME is a path without extension, e.g. ~/shot-i-didnt-take/2026-12-07-grandpa/v2
#   ASPECT is 3:2 (default), 2:3 or 1:1
#
# Needs the Codex CLI signed in with a ChatGPT plan (image generation counts against
# that plan's limits; no API key needed).
# Prints the saved image path on success.
# Exit codes: 0 saved, 2 codex missing, 3 codex failed, 4 no image (BLOCKED or other).
set -uo pipefail

PROMPT_FILE="$1"
OUT="$2"
ASPECT="${3:-3:2}"
case "$ASPECT" in
  3:2) SIZE="1536x1024"; SHAPE="landscape" ;;
  2:3) SIZE="1024x1536"; SHAPE="portrait" ;;
  1:1) SIZE="1024x1024"; SHAPE="square" ;;
  *) echo "BAD_ASPECT: use 3:2, 2:3 or 1:1" >&2; exit 3 ;;
esac
OUT_DIR="$(cd "$(dirname "$OUT")" && pwd)"
CODEX_HOME_DIR="${CODEX_HOME:-$HOME/.codex}"
GEN_DIR="$CODEX_HOME_DIR/generated_images"

command -v codex >/dev/null 2>&1 || { echo "NO_CODEX: install the Codex CLI and sign in." >&2; exit 2; }

mkdir -p "$GEN_DIR"
MARKER="$(mktemp)"
LOG="$OUT.codex.log"

{
  echo "Use your built-in image generation tool to generate exactly ONE image from the prompt below."
  echo "Image size: $SIZE ($SHAPE, aspect ratio $ASPECT). If the tool has a size or aspect parameter, set it to this; otherwise add the line 'Format: $SHAPE $ASPECT image.' to the end of the prompt."
  cat <<'EOF'
Pass the prompt to the tool as written otherwise; do not add, remove or "improve" anything else.
Do not write code, do not call any API script, do not ask questions.
If the image tool refuses or is blocked, reply with one line starting with BLOCKED: and the reason, then stop.
When the image is generated, reply with one line: DONE

PROMPT:
EOF
  cat "$PROMPT_FILE"
} | codex exec --skip-git-repo-check -s workspace-write -C "$OUT_DIR" - >"$LOG" 2>&1
STATUS=$?

NEWEST="$(find "$GEN_DIR" -type f \( -name '*.png' -o -name '*.jpg' -o -name '*.webp' \) -newer "$MARKER" -print0 2>/dev/null \
  | xargs -0 ls -t 2>/dev/null | head -n 1)"
rm -f "$MARKER"

if [ -n "$NEWEST" ]; then
  EXT="${NEWEST##*.}"
  cp "$NEWEST" "$OUT.$EXT"
  echo "$OUT.$EXT"
  exit 0
fi

if grep -q "BLOCKED:" "$LOG"; then
  grep "BLOCKED:" "$LOG" | tail -n 1 >&2
  exit 4
fi
if grep -qi "moderation" "$LOG"; then
  echo "BLOCKED: moderation (see $LOG)" >&2
  exit 4
fi
if [ $STATUS -ne 0 ]; then
  echo "CODEX_FAILED (exit $STATUS); last lines of $LOG:" >&2
  tail -n 20 "$LOG" >&2
  exit 3
fi
echo "NO_IMAGE: codex finished but no new image appeared in $GEN_DIR (see $LOG)" >&2
exit 4
