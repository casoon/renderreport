#!/bin/sh
# Kept so older links keep working. Runs the installer that each release ships
# (built by dist), which verifies the SHA-256 checksum before installing.
#   VERSION=0.9.0                    pin a release (default: latest)
#   RENDERREPORT_INSTALL_DIR=<dir>   install there without touching PATH (default: ~/.local/bin)
set -eu

version="${VERSION:-latest}"
if [ "$version" = "latest" ]; then
  url="https://github.com/casoon/renderreport/releases/latest/download/renderreport-installer.sh"
else
  url="https://github.com/casoon/renderreport/releases/download/v${version#v}/renderreport-installer.sh"
fi
if [ -n "${RENDERREPORT_INSTALL_DIR:-}" ]; then
  RENDERREPORT_UNMANAGED_INSTALL="$RENDERREPORT_INSTALL_DIR"
  export RENDERREPORT_UNMANAGED_INSTALL
fi
curl --proto '=https' --tlsv1.2 -LsSf "$url" | sh
