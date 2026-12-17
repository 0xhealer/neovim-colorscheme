#!/usr/bin/env bash
# Generate the shared files of every package from core/template.
#   scripts/sync.sh           write the files, delete generated files with no template source
#   scripts/sync.sh --check   fail if any package differs from the template (for CI)
# Hand-written per package, never touched: LICENSE, README.md, lua/<name>/theme.lua
set -euo pipefail
cd "$(dirname "$0")/.."

check=0
[ "${1:-}" = "--check" ] && check=1
status=0

for pkg in packages/*.nvim; do
  name="$(basename "$pkg" .nvim)"
  expected="$(mktemp)"

  while IFS= read -r -d '' src; do
    rel="${src#core/template/}"
    rel="${rel//__NAME__/$name}"
    dest="$pkg/$rel"
    echo "$rel" >> "$expected"
    out="$(mktemp)"
    sed "s/__NAME__/$name/g" "$src" > "$out"
    if [ "$check" = 1 ]; then
      if ! cmp -s "$out" "$dest"; then
        echo "out of sync: $dest" >&2
        status=1
      fi
    else
      mkdir -p "$(dirname "$dest")"
      cp "$out" "$dest"
    fi
    rm -f "$out"
  done < <(find core/template -type f -print0)

  # Files in the package that neither the template nor the hand-written list accounts for.
  while IFS= read -r -d '' file; do
    rel="${file#"$pkg"/}"
    case "$rel" in LICENSE | README.md | "lua/$name/theme.lua") continue ;; esac
    grep -qxF "$rel" "$expected" && continue
    if [ "$check" = 1 ]; then
      echo "stale (no template source): $file" >&2
      status=1
    else
      echo "removing stale: $file"
      rm -f "$file"
    fi
  done < <(find "$pkg" -type f -print0)
  find "$pkg" -type d -empty -delete
  rm -f "$expected"
done

[ "$check" = 1 ] && [ "$status" = 0 ] && echo "all packages in sync"
exit "$status"
