#!/bin/sh
set -eu
umask 077
export LC_ALL=C
topic=${1-}
case "$topic" in
  ''|-*|*[!a-z0-9-]*) echo "Use a lowercase topic slug." >&2; exit 1 ;;
esac
root=$(git rev-parse --show-toplevel 2>/dev/null || pwd -P)
key=$(printf '%s' "$root" | cksum | cut -d ' ' -f1)
dir="${HOME:?}/.checkpoints/$key/$topic"
mkdir -p "$dir"
tmp=$(mktemp "$dir/.draft.XXXXXXXX")
trap 'rm -f "$tmp"' EXIT
cat > "$tmp"
head -n 1 "$tmp" | grep -Eq '^(In progress|Blocked|Done|Dropped): .+' || {
  echo "Start with a status and summary." >&2
  exit 1
}
if grep -Eiq 'BEGIN .*PRIVATE KEY|gh[pousr]_|github_pat_|sk-[a-zA-Z0-9_-]{16,}|AKIA[A-Z0-9]{16}|bearer[[:space:]]+[[:alnum:]]|://[^/ ]+:[^/ ]+@|(password|secret|token|api[_-]?key)[" ]*[:=][[:space:]]*[^[:space:]]' "$tmp"; then
  echo "Possible secret. Remove the sensitive text before you retry." >&2
  exit 1
fi
stamp=$(date -u +%Y-%m-%dT%H%M%SZ)
i=0
while :; do
  file=$(printf '%s/%s-%06d.md' "$dir" "$stamp" "$i")
  if ln "$tmp" "$file" 2>/dev/null; then break; fi
  [ -f "$file" ] || exit 1
  i=$((i + 1))
done
printf '%s\n' "$file"
