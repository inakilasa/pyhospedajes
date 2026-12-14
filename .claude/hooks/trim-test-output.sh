#!/bin/bash
# Recorta la salida de pytest a las últimas 100 líneas para ahorrar contexto.
# Requiere jq. Si no lo hay, no hace nada.
command -v jq >/dev/null 2>&1 || { echo "{}"; exit 0; }
input=$(cat)
cmd=$(echo "$input" | jq -r '.tool_input.command // empty')

pattern='^(uv run )?pytest( [^;&|<>`$#\\[:cntrl:]]*)?$'
if [[ "$cmd" =~ $pattern ]]; then
  filtered_cmd="$cmd 2>&1 | tail -n 100"
  echo "$input" | jq --arg filtered "$filtered_cmd" \
    '{hookSpecificOutput: {hookEventName: "PreToolUse", updatedInput: (.tool_input + {command: $filtered})}}'
else
  echo "{}"
fi
