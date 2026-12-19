#!/bin/sh
# check_deliverable.sh — mechanical deliverable check (deliverable-evidence-gate)
# Usage: check_deliverable.sh <report.md> [min_bytes]
# Checks: file exists & >= min_bytes (default 3000, i.e. grown beyond a
# skeleton), completion marker (<!-- COMPLETE --> or ## 完了), self-audit
# section (自己監査 / self-audit), unverified marking (未確認 / unverified —
# state "none" explicitly if there is nothing unverified).
# Exit 0 = pass, 1 = fail (reasons on stdout). Necessary, not sufficient:
# content accuracy still requires an independent check before presentation.
set -u
f="${1:-}"
min="${2:-3000}"
fail=0
if [ -z "$f" ] || [ ! -f "$f" ]; then echo "FAIL: file not found: $f"; exit 1; fi
size=$(wc -c < "$f" | tr -d ' ')
if [ "$size" -lt "$min" ]; then echo "FAIL: too small (${size}B < ${min}B, skeleton?)"; fail=1; fi
grep -qE '(##[[:space:]]*完了|<!--[[:space:]]*COMPLETE[[:space:]]*-->)' "$f" || { echo "FAIL: no completion marker (<!-- COMPLETE --> / ## 完了)"; fail=1; }
grep -qiE '自己監査|self-audit' "$f" || { echo "FAIL: no self-audit section （自己監査 / self-audit)"; fail=1; }
if ! grep -qiE '未確認|unverified' "$f"; then echo "FAIL: no unverified marking （未確認 / unverified; state none explicitly if none)"; fail=1; fi
# Completion claims that must carry evidence in the same file
if grep -qE 'と一致したため|保存済み|確認済み|uploaded|saved successfully' "$f" && ! grep -qiE '証拠|evidence|grep|diff|読み戻し|read-back|md5|sha256' "$f"; then
  echo "WARN: completion claims present without evidence reference"
fi
if [ "$fail" -eq 0 ]; then echo "PASS: $f (${size}B)"; fi
exit "$fail"
