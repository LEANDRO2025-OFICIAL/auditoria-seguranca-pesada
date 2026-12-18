#!/usr/bin/env bash
# Instalador da skill auditoria-seguranca-pesada para Claude Code / Installer for the auditoria-seguranca-pesada skill.
# Só copia arquivos locais deste repositório. Sem rede, sem sudo, sem telemetria.
# Copies local files from this repository only. No network, no sudo, no telemetry.
set -euo pipefail

SKILL="auditoria-seguranca-pesada"
MARKER=".installed-by-repo"
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$HERE/skills/$SKILL"
DEST_ROOT="${CLAUDE_SKILLS_DIR:-${CLAUDE_HOME:-$HOME/.claude}/skills}"
MODE="install"
DRY=0

usage() {
  cat <<USAGE
Uso / Usage: ./install.sh [--uninstall] [--dry-run] [--dir DIR] [--help]

  (sem opções)   instala em / installs into  $DEST_ROOT/$SKILL
  --uninstall    remove a skill instalada por este script / removes what this script installed
  --dry-run      mostra o que faria, sem alterar nada / shows actions, changes nothing
  --dir DIR      pasta de skills alternativa / alternative skills directory
                 (também via variável CLAUDE_SKILLS_DIR)
USAGE
}

while [ $# -gt 0 ]; do
  case "$1" in
    --uninstall) MODE="uninstall" ;;
    --dry-run) DRY=1 ;;
    --dir)
      [ $# -ge 2 ] || { echo "erro/error: --dir precisa de um valor / needs a value" >&2; exit 2; }
      DEST_ROOT="$2"; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "opção desconhecida / unknown option: $1" >&2; usage >&2; exit 2 ;;
  esac
  shift
done

DEST="$DEST_ROOT/$SKILL"

run() {
  if [ "$DRY" -eq 1 ]; then echo "[dry-run] $*"; else "$@"; fi
}

if [ "$MODE" = "uninstall" ]; then
  if [ ! -e "$DEST" ]; then
    echo "Nada a remover / nothing to remove: $DEST"
    exit 0
  fi
  if [ ! -f "$DEST/$MARKER" ]; then
    echo "Recusado / refused: $DEST não foi instalado por este script (sem marcador). Remova à mão se for o caso." >&2
    echo "Not installed by this script (no marker). Remove it manually if intended." >&2
    exit 1
  fi
  run rm -rf -- "$DEST"
  echo "Removida / removed: $DEST"
  exit 0
fi

if [ ! -f "$SRC/SKILL.md" ]; then
  echo "erro/error: $SRC/SKILL.md não encontrado / not found. Rode a partir do repositório clonado." >&2
  exit 1
fi

if [ -e "$DEST" ] && [ ! -f "$DEST/$MARKER" ]; then
  BACKUP="$DEST.bak-$(date +%Y%m%d%H%M%S)"
  echo "Já existe uma versão não instalada por este script. Backup em / Existing copy not from this script, backing up to: $BACKUP"
  run mv -- "$DEST" "$BACKUP"
fi

run mkdir -p -- "$DEST_ROOT"
if [ "$DRY" -eq 1 ]; then
  echo "[dry-run] copiaria / would copy $SRC -> $DEST"
  exit 0
fi

TMP="$(mktemp -d "$DEST_ROOT/.${SKILL}.tmp.XXXXXX")"
trap 'rm -rf -- "$TMP"' EXIT
cp -R -- "$SRC/." "$TMP/"
printf 'installed-by-script\n' > "$TMP/$MARKER"
rm -rf -- "$DEST"
mv -- "$TMP" "$DEST"
trap - EXIT

echo "OK: skill '$SKILL' instalada em / installed at $DEST"
echo "Reinicie o Claude Code ou abra uma nova sessão. / Restart Claude Code or open a new session."
echo "Desinstalar / uninstall: ./install.sh --uninstall"
