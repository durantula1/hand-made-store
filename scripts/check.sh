#!/usr/bin/env bash
# Бърза проверка (tsc + lint, без build). Ползва се ръчно и от Stop hook.
# Exit 0 = ок; exit 2 = провал (stderr се връща на Claude); макс. 3 поредни провала на сесия.
cd "$(dirname "$0")/.." || exit 1

input=""; [ -t 0 ] || input="$(cat)"
sid="$(printf '%s' "$input" | sed -n 's/.*"session_id" *: *"\([^"]*\)".*/\1/p' | head -c 64)"
counter="${TMPDIR:-/tmp}/lunea-check-${sid:-manual}"

out="$( { pnpm exec tsc --noEmit && pnpm lint; } 2>&1 )"
if [ $? -eq 0 ]; then
  rm -f "$counter"
  exit 0
fi

n=$(( $(cat "$counter" 2>/dev/null || echo 0) + 1 ))
if [ "$n" -gt 3 ]; then
  rm -f "$counter"
  echo "check.sh: 3 неуспешни опита, спирам цикъла. Кажи на потребителя какво още гърми." >&2
  exit 0
fi
echo "$n" > "$counter"
printf 'check.sh (опит %s/3) — поправи грешките:\n%s\n' "$n" "$out" | head -c 4000 >&2
exit 2
