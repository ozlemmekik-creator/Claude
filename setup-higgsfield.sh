#!/usr/bin/env bash
# Installs the official Higgsfield AI CLI (@higgsfield/cli) and starts the login flow.
# https://github.com/higgsfield-ai/cli
set -euo pipefail

if command -v higgsfield >/dev/null 2>&1; then
  echo "Higgsfield CLI already installed: $(higgsfield version 2>/dev/null || true)"
else
  echo "Installing Higgsfield CLI via npm..."
  npm install -g @higgsfield/cli
fi

echo
echo "Next step: authenticate with your Higgsfield account."
echo "Run this command yourself (it opens a browser login):"
echo
echo "    higgsfield auth login"
echo
echo "After logging in, verify with:  higgsfield account"
