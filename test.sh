#!/bin/sh
set -eu
skills=$(pwd)/skills
HOME=$(mktemp -d)
export HOME
trap 'rm -rf "$HOME"' EXIT
cd "$HOME"
save() { sh "$skills/checkpoint/scripts/save.sh" "$1"; }
read_topic() { sh "$skills/recall/scripts/read.sh" "$@"; }
mkdir "project one" two
cd "project one"
git init -q
printf 'In progress: Add tests\n' | save demo
mkdir src
cd src
printf 'Done: Tests passed\n' | save demo
read_topic demo | grep -q '^Done:'
read_topic | grep -q '^Done:'
read_topic demo --all | grep -q '^In progress:'
if printf 'Blocked: token=example\n' | save demo; then exit 1; fi
if printf 'Done: Test\n' | save ../escape; then exit 1; fi
if read_topic ../escape; then exit 1; fi
[ "$(find "$HOME/.checkpoints" -type f | wc -l)" -eq 2 ]
cd "$HOME/two"
if read_topic demo; then exit 1; fi
printf 'Dropped: Replaced\n' | save demo
read_topic demo | grep -q '^Dropped:'
