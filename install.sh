#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${HOME}/.local/bin"
TARGET_BIN="${TARGET_DIR}/wifi-hotspot"

chmod +x "${REPO_DIR}/wifi-hotspot"
mkdir -p "${TARGET_DIR}"
ln -sfn "${REPO_DIR}/wifi-hotspot" "${TARGET_BIN}"

echo "Installed: ${TARGET_BIN} -> ${REPO_DIR}/wifi-hotspot"
if [[ ":${PATH}:" != *":${TARGET_DIR}:"* ]]; then
	echo "Note: add ${TARGET_DIR} to your PATH to run 'wifi-hotspot' directly."
fi
