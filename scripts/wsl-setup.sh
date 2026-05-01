#!/usr/bin/env bash
###############################################################################
#
# wsl-setup.sh — one-time configuration for WSL2 to support OpenSearch.
#
# OpenSearch requires vm.max_map_count >= 262144. WSL2's default is too low.
# This script applies the setting and persists it across WSL restarts.
#
###############################################################################

set -euo pipefail

CURRENT="$(sysctl -n vm.max_map_count 2>/dev/null || echo 0)"
REQUIRED=262144

if [[ "${CURRENT}" -ge "${REQUIRED}" ]]; then
  echo "✓ vm.max_map_count is already ${CURRENT} (>= ${REQUIRED})."
  exit 0
fi

echo "Setting vm.max_map_count to ${REQUIRED} (was ${CURRENT})..."
sudo sysctl -w vm.max_map_count="${REQUIRED}"

# Persist across WSL restarts via /etc/sysctl.d/
SYSCTL_FILE="/etc/sysctl.d/99-zylos-opensearch.conf"
if [[ ! -f "${SYSCTL_FILE}" ]] || ! grep -q "vm.max_map_count" "${SYSCTL_FILE}" 2>/dev/null; then
  echo "Persisting setting to ${SYSCTL_FILE}..."
  echo "vm.max_map_count = ${REQUIRED}" | sudo tee "${SYSCTL_FILE}" > /dev/null
fi

echo "✓ Done."
echo ""
echo "If you reboot WSL (\`wsl --shutdown\` from PowerShell), the setting may"
echo "revert. To make it permanent, also add to /etc/wsl.conf on Windows side:"
echo "  [boot]"
echo "  systemd=true"
echo "(systemd applies sysctl.d files at boot.)"
