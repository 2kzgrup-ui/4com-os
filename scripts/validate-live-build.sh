#!/bin/sh
set -eu

SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
PROJECT_ROOT="$(CDPATH= cd -- "${SCRIPT_DIR}/.." && pwd)"

command -v lb >/dev/null 2>&1 || {
  printf '%s\n' 'live-build não encontrado.' >&2
  exit 1
}

cd "${PROJECT_ROOT}/build"
DEBIAN_SUITE="${DEBIAN_SUITE:-trixie}" bash auto/config
lb config --validate
printf '%s\n' 'Configuração live-build válida.'
