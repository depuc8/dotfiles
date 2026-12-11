#!/usr/bin/env bash
# Makes zsh the default login shell. Separate from setup.sh because it asks for your password.
set -euo pipefail
ZSH_BIN="$(command -v zsh || true)"
[ -n "$ZSH_BIN" ] || { echo "zsh isn't installed - run ./setup.sh first."; exit 1; }
if [ "${SHELL:-}" = "$ZSH_BIN" ]; then echo "zsh is already your default shell."; exit 0; fi
grep -qx "$ZSH_BIN" /etc/shells || echo "$ZSH_BIN" | sudo tee -a /etc/shells >/dev/null
chsh -s "$ZSH_BIN"
echo "Done - log out and back in for it to take effect."
