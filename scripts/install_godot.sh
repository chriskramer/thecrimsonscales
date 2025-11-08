#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="${SCRIPT_DIR}/.."
TOOLS_DIR="${REPO_ROOT}/tools"
CACHE_DIR="${TOOLS_DIR}/downloads"

GODOT_VERSION="${GODOT_VERSION:-4.4.1-stable}"
GODOT_FLAVOR="${GODOT_FLAVOR:-mono}"
GODOT_PLATFORM="${GODOT_PLATFORM:-linux_x86_64}"
BASE_URL="${GODOT_BASE_URL:-https://downloads.tuxfamily.org/godotengine}"
ARCHIVE_NAME="Godot_v${GODOT_VERSION}_${GODOT_FLAVOR}_${GODOT_PLATFORM}.zip"
DOWNLOAD_URL="${BASE_URL}/${GODOT_VERSION}/${GODOT_FLAVOR}/${ARCHIVE_NAME}"
ARCHIVE_PATH="${CACHE_DIR}/${ARCHIVE_NAME}"
INSTALL_PREFIX="${TOOLS_DIR}/godot-${GODOT_VERSION}"
LINK_PATH="${TOOLS_DIR}/godot4"

cleanup_temp() {
  if [[ -n "${TMP_DIR:-}" && -d "${TMP_DIR:-}" ]]; then
    rm -rf "${TMP_DIR}"
  fi
}

trap cleanup_temp EXIT

mkdir -p "${CACHE_DIR}" "${TOOLS_DIR}"

if [[ ! -f "${ARCHIVE_PATH}" ]]; then
  echo "Downloading Godot ${GODOT_VERSION} (${GODOT_FLAVOR}) to ${ARCHIVE_PATH}" >&2
  if command -v curl >/dev/null 2>&1; then
    curl -fL "${DOWNLOAD_URL}" -o "${ARCHIVE_PATH}"
  elif command -v wget >/dev/null 2>&1; then
    wget -O "${ARCHIVE_PATH}" "${DOWNLOAD_URL}"
  else
    echo "Error: neither curl nor wget is available to download Godot." >&2
    exit 1
  fi
else
  echo "Using cached archive at ${ARCHIVE_PATH}" >&2
fi

TMP_DIR="$(mktemp -d)"
unzip -q "${ARCHIVE_PATH}" -d "${TMP_DIR}"

EXTRACTED_DIR="$(find "${TMP_DIR}" -maxdepth 1 -mindepth 1 -type d | head -n 1)"
if [[ -z "${EXTRACTED_DIR}" ]]; then
  echo "Error: unable to locate extracted Godot directory in ${TMP_DIR}" >&2
  exit 1
fi

rm -rf "${INSTALL_PREFIX}"
mv "${EXTRACTED_DIR}" "${INSTALL_PREFIX}"

GODOT_BIN="$(find "${INSTALL_PREFIX}" -maxdepth 1 -type f -perm -111 -name 'Godot_*' | head -n 1)"
if [[ -z "${GODOT_BIN}" ]]; then
  echo "Error: unable to find Godot binary under ${INSTALL_PREFIX}" >&2
  exit 1
fi

rm -f "${LINK_PATH}"
ln -s "${GODOT_BIN}" "${LINK_PATH}"
chmod +x "${GODOT_BIN}"

echo "Installed Godot to ${INSTALL_PREFIX}" >&2
echo "Symlinked ${LINK_PATH} -> ${GODOT_BIN}" >&2
