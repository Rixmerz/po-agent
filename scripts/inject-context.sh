#!/usr/bin/env bash
# Injects the repository's product-context.md into the product-owner agent at
# start (as a delegated subagent, or as the main agent via --agent), so it never
# works without it. Silent for any other agent or when the file is absent.

input=$(cat)

field() {
  local name="$1"
  printf '%s' "$input" | sed -n "s/.*\"${name}\"[[:space:]]*:[[:space:]]*\"\([^\"]*\)\".*/\1/p"
  return 0
}

# Only the product-owner agent gets the file; other subagents stay clean.
if [[ "$(field agent_type)" != *product-owner ]]; then
  exit 0
fi

dir=$(field cwd)
[[ -n "$dir" ]] || dir=$PWD
root=$(git -C "$dir" rev-parse --show-toplevel 2>/dev/null || printf '%s' "$dir")
file="$root/product-context.md"
[[ -f "$file" ]] || exit 0

event=$(field hook_event_name)
[[ -n "$event" ]] || event=SubagentStart

# Cap at 600 lines so a bloated file cannot flood the context window.
head -n 600 "$file" | python3 -c '
import json, sys
note = "product-context.md (injected at start; do not re-read it unless you edit it):\n\n"
print(json.dumps({"hookSpecificOutput": {"hookEventName": sys.argv[1], "additionalContext": note + sys.stdin.read()}}))
' "$event"
exit 0
