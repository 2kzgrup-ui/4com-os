#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
PROJECT_ROOT="$(CDPATH= cd -- "${SCRIPT_DIR}/.." && pwd)"
WORK_DIR="${PROJECT_ROOT}/.mint-work"
DIST_DIR="${PROJECT_ROOT}/dist"
VERSION="${VERSION:-0.1.0}"
MINT_VERSION="${MINT_VERSION:-22.3}"
MINT_MIRROR_URL="${MINT_MIRROR_URL:-https://pub.linuxmint.io/stable/${MINT_VERSION}}"
MINT_ISO_NAME="linuxmint-${MINT_VERSION}-cinnamon-64bit.iso"

for command in curl sha256sum xorriso unsquashfs mksquashfs rsync; do
  command -v "${command}" >/dev/null 2>&1 || {
    printf '%s\n' "Comando obrigatório não encontrado: ${command}" >&2
    exit 1
  }
done

rm -rf "${WORK_DIR}"
mkdir -p "${WORK_DIR}/source" "${WORK_DIR}/iso" "${WORK_DIR}/rootfs" "${DIST_DIR}"

SOURCE_ISO="${WORK_DIR}/source/${MINT_ISO_NAME}"
CHECKSUMS="${WORK_DIR}/source/sha256sum.txt"

curl --fail --location --retry 3 --retry-delay 3 \
  "${MINT_MIRROR_URL}/${MINT_ISO_NAME}" --output "${SOURCE_ISO}"
curl --fail --location --retry 3 --retry-delay 3 \
  "${MINT_MIRROR_URL}/sha256sum.txt" --output "${CHECKSUMS}"

(cd "${WORK_DIR}/source" && grep "${MINT_ISO_NAME}" sha256sum.txt | sha256sum --check -)

xorriso -osirrox on -indev "${SOURCE_ISO}" -extract / "${WORK_DIR}/iso"
chmod -R u+w "${WORK_DIR}/iso"

SQUASHFS="${WORK_DIR}/iso/casper/filesystem.squashfs"
[ -f "${SQUASHFS}" ] || {
  printf '%s\n' "filesystem.squashfs não encontrado na ISO Mint." >&2
  exit 1
}

unsquashfs -no-progress -d "${WORK_DIR}/rootfs" "${SQUASHFS}"
rsync -a "${PROJECT_ROOT}/build/config/includes.chroot/" "${WORK_DIR}/rootfs/"

# O Mint cria o usuário live e configura o autologin via casper. Não sobrescrever
# essa conta com a configuração de login da variante Debian anterior.
rm -f "${WORK_DIR}/rootfs/etc/lightdm/lightdm.conf.d/50-4com.conf"

install -d -m 0755 "${WORK_DIR}/rootfs/usr/local/share/4com-os"
install -d -m 0755 "${WORK_DIR}/rootfs/usr/share/backgrounds/4com-os"
install -m 0644 "${PROJECT_ROOT}/branding/4com-mark.svg" \
  "${WORK_DIR}/rootfs/usr/share/backgrounds/4com-os/4com-mark.svg"
install -m 0644 "${PROJECT_ROOT}/branding/4com-wallpaper.svg" \
  "${WORK_DIR}/rootfs/usr/share/backgrounds/4com-os/4com-wallpaper.svg"
install -d -m 0755 "${WORK_DIR}/rootfs/usr/share/icons/hicolor/scalable/apps"
install -m 0644 "${PROJECT_ROOT}/branding/4com-mark.svg" \
  "${WORK_DIR}/rootfs/usr/share/icons/hicolor/scalable/apps/4com-mark.svg"
chmod 0755 "${WORK_DIR}/rootfs/usr/local/bin/4com-"* 2>/dev/null || true

while IFS= read -r -d '' desktop; do
  if grep -q '^Name=Install Linux Mint' "${desktop}"; then
    sed -i 's/^Name=Install Linux Mint/Name=Install 4COM OS/' "${desktop}"
    sed -i 's/^Icon=.*/Icon=4com-mark/' "${desktop}"
  fi
done < <(find "${WORK_DIR}/rootfs/usr/share/applications" -type f -name '*.desktop' -print0)

rm -f "${SQUASHFS}"
mksquashfs "${WORK_DIR}/rootfs" "${SQUASHFS}" -comp xz -b 1048576 -noappend
du -sx --block-size=1 "${WORK_DIR}/rootfs" | cut -f1 > "${WORK_DIR}/iso/casper/filesystem.size"

(cd "${WORK_DIR}/iso" && \
  find . -type f ! -name md5sum.txt ! -path './isolinux/boot.cat' -print0 \
  | sort -z | xargs -0 md5sum > md5sum.txt)

OUTPUT="${DIST_DIR}/4com-os-mint-cinnamon-${VERSION}-amd64.iso"
xorriso -indev "${SOURCE_ISO}" -outdev "${OUTPUT}" \
  -map "${SQUASHFS}" /casper/filesystem.squashfs \
  -map "${WORK_DIR}/iso/casper/filesystem.size" /casper/filesystem.size \
  -map "${WORK_DIR}/iso/md5sum.txt" /md5sum.txt \
  -boot_image any replay -commit

(cd "${DIST_DIR}" && sha256sum "$(basename "${OUTPUT}")" > "$(basename "${OUTPUT}").sha256")
printf '%s\n' "ISO Mint 4COM criada: ${OUTPUT}"
