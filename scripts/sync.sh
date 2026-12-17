#!/usr/bin/env bash
# Generate the shared files of every package from core/template.
#   scripts/sync.sh           write the files
#   scripts/sync.sh --check   fail if any package differs from the template (for CI)
set -euo pipefail
cd "$(dirname "$0")/.."

check=0
[ "${1:-}" = "--check" ] && check=1
status=0

for pkg in packages/*.nvim; do
  name="$(basename "$pkg" .nvim)"
  while IFS= read -r -d '' src; do
    rel="${src#core/template/}"
    dest="$pkg/${rel//__NAME__/$name}"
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
done

[ "$check" = 1 ] && [ "$status" = 0 ] && echo "all packages in sync"
exit "$status"
