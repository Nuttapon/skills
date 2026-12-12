#!/bin/sh
set -eu
export LC_ALL=C
root=$(git rev-parse --show-toplevel 2>/dev/null || pwd -P)
key=$(printf '%s' "$root" | cksum | cut -d ' ' -f1)
dir="${HOME:?}/.checkpoints/$key"
case "${1-}" in
  '') pattern='*' ;;
  -*|*[!a-z0-9-]*) echo "Use a lowercase topic slug." >&2; exit 1 ;;
  *) pattern=$1 ;;
esac
found=false
for topic in "$dir"/$pattern; do
  [ -d "$topic" ] || continue
  latest=
  for file in "$topic"/*.md; do
    [ -f "$file" ] || continue
    latest=$file
    if [ "${2-}" = --all ]; then
      printf '\n%s\n' "$file"
      cat "$file"
    fi
  done
  [ -n "$latest" ] || continue
  found=true
  if [ "${2-}" != --all ]; then
    printf '%s\n' "$latest"
    if [ "$pattern" = '*' ]; then head -n 1 "$latest"; else cat "$latest"; fi
  fi
done
if [ "$found" = false ]; then echo "No checkpoints for this project and topic." >&2; exit 1; fi
