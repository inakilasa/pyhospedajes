#!/usr/bin/env bash
# Arranca Claude Code con el modelo y el esfuerzo de la siguiente tarea del ROADMAP.
# Formato de línea: - [ ] T03 | sonnet | medium | 17 dic | Título
set -euo pipefail
cd "$(dirname "$0")/.."

line=$(grep -m1 -E '^- \[ \] ' docs/ROADMAP.md || true)
if [ -z "$line" ]; then
  echo "No quedan tareas sin marcar en docs/ROADMAP.md."
  exit 0
fi

IFS='|' read -r idpart model effort when title <<<"$line"
trim() { printf '%s' "$1" | sed -E 's/^[[:space:]]+//; s/[[:space:]]+$//'; }
id=$(trim "${idpart#- \[ \] }")
model=$(trim "$model"); effort=$(trim "$effort"); when=$(trim "$when"); title=$(trim "$title")

echo "Siguiente: $id — $title"
echo "Modelo: $model · Esfuerzo: $effort · Fecha orientativa: $when"

taskfile="docs/tasks/$id.md"
if [ -f "$taskfile" ]; then
  human=$(awk '/^## Humano/{f=1;next} /^## /{f=0} f&&NF' "$taskfile")
  if [ -n "$human" ] && ! printf '%s' "$human" | grep -qiE '^ninguno'; then
    echo
    echo "Necesitas esto de tu parte:"
    printf '%s\n' "$human"
  fi
fi

echo
./scripts/doctor.sh --quiet || { echo "Arregla lo anterior y vuelve a ejecutar ./scripts/next.sh"; exit 1; }

case "$id" in
  R*) export ENABLE_CODE_SECURITY_REVIEW=1 ;;
esac

echo "Arrancando Claude Code... (si no ejecuta /next solo, escríbelo)"
exec "${CLAUDE_BIN:-claude}" --model "$model" --effort "$effort" "/next"
