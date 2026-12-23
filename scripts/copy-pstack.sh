#!/usr/bin/env bash
# usage: copy-pstack.sh PSTACK_DIR
# Copies the pstack skills this pack uses. Rerun it to take a newer pstack, then run check.py.
# PSTACK_DIR holds skills/, docs/ and LICENSE. It has to be the Claude Code build of pstack.
set -euo pipefail
src=$(realpath "$1") root=$(dirname "$(dirname "$(realpath "$0")")")

listed=(sharpen reframe architect interrogate show-me-your-work how why teach technical-writing)
needed=(arena in-your-own-words unslop benchmark-checklist)
principles=(attack-the-premise build-the-lever encode-lessons-in-structure explain-the-number
	laziness-protocol never-block-on-the-human prove-it-works redesign-from-first-principles
	separate-before-serializing-shared-state sequence-verifiable-units)

[ -f "$src/docs/harness/claude-code.md" ] || { echo "no Claude Code adapter in $src" >&2; exit 1; }

for s in "${listed[@]}" "${needed[@]}" "${principles[@]/#/principle-}"; do
	mkdir -p "$root/skills/$s"
	cp -r "$src/skills/$s/." "$root/skills/$s/"
	# The rules on subagents are in bossa here.
	find "$root/skills/$s" -name '*.md' -exec sed -i 's/\*\*poteto-mode\*\*/**bossa**/g' {} +
done

# The adapter, without the parts about pstack's own agents and setup.
mkdir -p "$root/docs/harness"
sed -e '/^## setup-pstack/,/^## Paths/{/^## Paths/!d}' \
	-e '/^| `poteto-agent`/d' -e '/`poteto-agent`.s file/d' \
	-e 's|`/pstack:<name>`|`/bossa:<name>`|' \
	-e 's/^# pstack in Claude Code/# The copied skills in Claude Code/' \
	-e 's/<pstack>/<pack>/g' "$src/docs/harness/claude-code.md" > "$root/docs/harness/claude-code.md"
cp "$src/LICENSE" "$root/LICENSE-pstack"
