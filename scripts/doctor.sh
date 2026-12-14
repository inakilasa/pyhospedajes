#!/usr/bin/env bash
# Comprueba requisitos y accesos. Con --quiet solo muestra lo que falta.
# Sale con código 1 si falta algo imprescindible (git, uv, claude).
quiet=0; [ "${1:-}" = "--quiet" ] && quiet=1
fail=0
cd "$(dirname "$0")/.."

have() { command -v "$1" >/dev/null 2>&1; }
ok()   { [ "$quiet" -eq 1 ] || echo "  ok     $1"; }
need() { echo "  FALTA  $1"; echo "         -> $2"; fail=1; }
warn() { echo "  AVISO  $1"; echo "         -> $2"; }

[ "$quiet" -eq 1 ] || echo "Comprobando entorno..."

have git    && ok "git"    || need "git" "sudo apt install -y git"
have uv     && ok "uv"     || need "uv" "curl -LsSf https://astral.sh/uv/install.sh | sh   (abre una terminal nueva)"
have claude && ok "Claude Code" || need "Claude Code" "instálalo desde https://code.claude.com/docs y haz /login"

if have gh; then
  ok "GitHub CLI"
  gh auth status >/dev/null 2>&1 && ok "gh con sesión" \
    || warn "gh sin sesión (necesario en T01)" "gh auth login   (dentro de Claude Code: ! gh auth login)"
else
  warn "GitHub CLI (necesario en T01)" "sudo apt install -y gh   o   https://cli.github.com"
fi

have jq        && ok "jq" || warn "jq (hook que recorta la salida de tests)" "sudo apt install -y jq"
have pdftotext && ok "pdftotext" || warn "pdftotext (T02)" "sudo apt install -y poppler-utils"
have pyright-langserver && ok "pyright LSP" \
  || warn "pyright (para el plugin pyright-lsp)" "uv tool install pyright"

git rev-parse --git-dir >/dev/null 2>&1 && ok "repositorio git" \
  || warn "esto no es un repositorio git" "git init -b main"
[ -n "$(git config user.name 2>/dev/null)" ] && [ -n "$(git config user.email 2>/dev/null)" ] \
  && ok "git user.name/email" \
  || warn "falta git user.name/email" "git config --global user.name 'Tu nombre' && git config --global user.email 'tu@correo'"

ls docs/_private/*.pdf >/dev/null 2>&1 && ok "PDF oficial en docs/_private/" \
  || warn "no hay PDF oficial en docs/_private/ (necesario en T02)" "mkdir -p docs/_private y copia el PDF v3.1.2 (ver docs/ACCESOS.md)"

if [ "$quiet" -eq 0 ]; then
  echo
  echo "Plugins (una vez, dentro de Claude Code; no se pueden comprobar desde aquí):"
  echo "  /plugin install pyright-lsp@claude-plugins-official"
  echo "  /plugin install context7@claude-plugins-official"
  echo "  /plugin install security-guidance@claude-plugins-official"
  echo "  /plugin install code-review@claude-plugins-official"
fi

exit "$fail"
