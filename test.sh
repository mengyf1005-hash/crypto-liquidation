#!/bin/sh
# Tests for the crypto-liquidation one-liner entry.
# Checks: single line, <=200 chars, no trailing newline, two runs
# byte-identical, line.txt matches program output, no personal info.
set -eu
cd "$(dirname "$0")"

LINE=$(cat line.txt)
# Unicode character count (python3 counts code points; wc -m counts bytes in C locale)
if command -v python3 >/dev/null 2>&1; then
  CHARS=$(python3 -c "import sys; print(len(sys.stdin.read()))" < line.txt | tr -d ' ')
else
  CHARS=$(wc -m < line.txt | tr -d ' ')
fi
BYTES=$(wc -c < line.txt | tr -d ' ')
echo "line: $LINE"
echo "chars: $CHARS  bytes: $BYTES"

# single line: no newline characters in line.txt at all
[ "$(wc -l < line.txt | tr -d ' ')" = "0" ] || { echo "FAIL: line.txt is not a single line without trailing newline"; exit 1; }
[ "$CHARS" -le 200 ] || { echo "FAIL: over 200 chars"; exit 1; }
[ "$CHARS" -gt 0 ] || { echo "FAIL: empty line"; exit 1; }

# main.ts must embed the same line
grep -Fq "$LINE" main.ts || { echo "FAIL: main.ts does not contain the line"; exit 1; }

# two runs byte-identical, and equal to line.txt
rm -rf /tmp/cl-out1 /tmp/cl-out2
MAKEFUN_OUTPUT_DIR=/tmp/cl-out1 node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/cl-out2 node main.ts
cmp /tmp/cl-out1/entry.txt /tmp/cl-out2/entry.txt || { echo "FAIL: runs differ"; exit 1; }
cmp /tmp/cl-out1/entry.txt line.txt || { echo "FAIL: program output != line.txt"; exit 1; }
# no trailing newline: last byte must be '.'
[ "$(tail -c 1 /tmp/cl-out1/entry.txt)" = "." ] || { echo "FAIL: trailing newline or wrong last byte"; exit 1; }

# no personal information in entry files (generic shapes only: email,
# phone-like digit runs, long base58 wallet-like tokens, home paths).
# No literal personal values are used here, so this script itself is clean.
if grep -rEi '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' BRIEF.md line.txt main.ts README.md LICENSE; then
  echo "FAIL: email-shaped string found"; exit 1
fi
if grep -rE '1[0-9]{10}' BRIEF.md line.txt main.ts README.md LICENSE; then
  echo "FAIL: phone-like digit run found"; exit 1
fi
if grep -rE '[1-9A-HJ-NP-Za-km-z]{32,44}' BRIEF.md line.txt main.ts README.md LICENSE; then
  echo "FAIL: wallet-like token found"; exit 1
fi
if grep -rF '/home/hatch' BRIEF.md line.txt main.ts README.md LICENSE; then
  echo "FAIL: home path found"; exit 1
fi

echo "ALL TESTS PASSED"
