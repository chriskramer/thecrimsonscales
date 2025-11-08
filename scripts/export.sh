#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="${SCRIPT_DIR}/../Game"
BUILD_DIR="${PROJECT_DIR}/../Build"
DEFAULT_GODOT_BIN="godot4"
TOOLS_GODOT_BIN="${SCRIPT_DIR}/../tools/godot4"

if [[ -z "${GODOT_BIN:-}" ]]; then
  if [[ -x "${TOOLS_GODOT_BIN}" ]]; then
    GODOT_BIN="${TOOLS_GODOT_BIN}"
  else
    GODOT_BIN="${DEFAULT_GODOT_BIN}"
  fi
fi

usage() {
  cat <<USAGE
Usage: ${0##*/} <preset>

Available presets:
  macos   Export the macOS app bundle zip defined in export_presets.cfg
  ios     Export the iOS Xcode project zip defined in export_presets.cfg

Environment variables:
  GODOT_BIN  Override the Godot 4 binary to use (default: godot4)
USAGE
}

require_binary() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "Error: Could not find Godot CLI executable '$1' in PATH." >&2
    echo "Set GODOT_BIN to the path of your Godot 4.4.1 .NET binary." >&2
    exit 1
  fi
}

run_export() {
  local preset="$1"
  local output="$2"
  echo "Exporting preset '${preset}' to ${output}" >&2
  "$GODOT_BIN" --headless --path "$PROJECT_DIR" --export-release "$preset" "$output"
}

main() {
  if [[ $# -ne 1 ]]; then
    usage
    exit 1
  fi

  require_binary "$GODOT_BIN"

  case "$1" in
    macos)
      run_export "macOS" "${BUILD_DIR}/mac/TheCrimsonScales_0.4.1.zip"
      ;;
    ios)
      run_export "iOS" "${BUILD_DIR}/ios/TheCrimsonScales_0.4.1.xcodeproj.zip"
      ;;
    -h|--help|help)
      usage
      ;;
    *)
      echo "Unknown preset '$1'" >&2
      usage
      exit 1
      ;;
  esac
}

main "$@"
