#!/usr/bin/env bash
set -e

sed -i '/# === ctOS Login ===/,/# === End ctOS Login ===/d' "${HOME}/.bashrc"
rm -rf "${HOME}/.config/ctos-login"

echo "[+] ctOS Login uninstalled."
