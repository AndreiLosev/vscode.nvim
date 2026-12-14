#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

NVIM_TS_RUNTIME="${NVIM_TS_RUNTIME:-}"
if [[ -z "${NVIM_TS_RUNTIME}" ]]; then
  for candidate in \
    "${HOME}/.local/share/lvim/lazy/nvim-treesitter/runtime" \
    "${HOME}/.local/share/nvim/lazy/nvim-treesitter/runtime" \
    "${HOME}/.local/share/packer.nvim/start/nvim-treesitter/runtime"; do
    if [[ -d "${candidate}" ]]; then
      NVIM_TS_RUNTIME="${candidate}"
      break
    fi
  done
fi

if [[ -z "${NVIM_TS_RUNTIME}" || ! -d "${NVIM_TS_RUNTIME}" ]]; then
  echo "Set NVIM_TS_RUNTIME to nvim-treesitter/runtime" >&2
  exit 1
fi

export NVIM_TS_RUNTIME
export VSCODE_NVIM_REPO="${PWD}"
nvim --headless --clean \
  --cmd "set rtp+=${NVIM_TS_RUNTIME}" \
  --cmd "set rtp+=${PWD}" \
  -l tests/php_highlights.lua