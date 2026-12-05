#!/bin/sh
set -eu

SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
PROJECT_ROOT="$(CDPATH= cd -- "${SCRIPT_DIR}/.." && pwd)"
BUILD_DIR="${PROJECT_ROOT}/build"
DIST_DIR="${PROJECT_ROOT}/dist"
DEBIAN_SUITE="${DEBIAN_SUITE:-trixie}"
VERSION="${VERSION:-0.1.0}"
LB_ARCHITECTURES="${LB_ARCHITECTURES:-amd64}"

if [ "$(id -u)" -eq 0 ]; then
  SUDO=""
elif command -v sudo >/dev/null 2>&1; then
  SUDO="sudo"
else
  printf '%s\n' 'Execute em Debian/WSL com sudo instalado.' >&2
  exit 1
fi

command -v lb >/dev/null 2>&1 || {
  printf '%s\n' 'live-build não encontrado. Rode scripts/install-build-deps.sh.' >&2
  exit 1
}

chmod +x "${BUILD_DIR}/auto/"* \
  "${BUILD_DIR}/config/hooks/normal/"*.hook.chroot \
  "${BUILD_DIR}/config/includes.chroot/usr/local/bin/"4com-*

cd "${BUILD_DIR}"

if [ "${CLEAN_BUILD:-0}" = "1" ]; then
  ${SUDO} lb clean --purge || true
fi

DEBIAN_SUITE="${DEBIAN_SUITE}" LB_ARCHITECTURES="${LB_ARCHITECTURES}" bash auto/config
${SUDO} lb build

ISO_PATH="${BUILD_DIR}/live-image-${LB_ARCHITECTURES}.hybrid.iso"
[ -f "${ISO_PATH}" ] || {
  printf '%s\n' "ISO não encontrada: ${ISO_PATH}" >&2
  exit 1
}

mkdir -p "${DIST_DIR}"
OUTPUT="${DIST_DIR}/4com-os-${VERSION}-${LB_ARCHITECTURES}.iso"
cp -f "${ISO_PATH}" "${OUTPUT}"
(
  cd "${DIST_DIR}"
  sha256sum "$(basename "${OUTPUT}")" > "$(basename "${OUTPUT}").sha256"
)

printf '%s\n' "ISO criada: ${OUTPUT}"
printf '%s\n' "Hash: ${OUTPUT}.sha256"
