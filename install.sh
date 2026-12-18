#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || pwd)"
RAW_BASE="https://raw.githubusercontent.com/nonnoqteh/ctos-login/main"
INSTALL_DIR="${HOME}/.config/ctos-login"
BASHRC_FILE="${HOME}/.bashrc"

BANNER_TEXT=""
IMAGE_PATH=""

while [[ $# -gt 0 ]]; do
    case "$1" in
        -n|--name)
            BANNER_TEXT="$2"
            shift 2
            ;;
        -i|--image)
            IMAGE_PATH="$2"
            shift 2
            ;;
        -h|--help)
            echo "Usage: ./install.sh [--name \"YOUR_TEXT\"] [--image /path/to/image.jpg]"
            exit 0
            ;;
        *)
            echo "Unknown option: $1"
            exit 1
            ;;
    esac
done

echo "=== ctOS / Watch Dogs SSH Login Installer ==="

if [ -z "$BANNER_TEXT" ] && [ -r /dev/tty ] && [ -w /dev/tty ]; then
    printf "Enter banner text (default: non.noqteh): " >/dev/tty
    read -r BANNER_TEXT </dev/tty || true
fi
BANNER_TEXT="${BANNER_TEXT:-non.noqteh}"

if [ -z "$IMAGE_PATH" ] && [ -r /dev/tty ] && [ -w /dev/tty ]; then
    printf "Enter custom image path/URL (leave empty for default hands image, or 'none' to disable): " >/dev/tty
    read -r IMAGE_PATH </dev/tty || true
fi

# Install dependencies if missing
if ! command -v figlet >/dev/null 2>&1 || { [ "$IMAGE_PATH" != "none" ] && ! command -v chafa >/dev/null 2>&1; }; then
    echo "[*] Installing required packages (figlet, chafa)..."
    if command -v apt-get >/dev/null 2>&1; then
        sudo apt-get update -qq && sudo apt-get install -y -qq figlet chafa
    elif command -v dnf >/dev/null 2>&1; then
        sudo dnf install -y figlet chafa
    elif command -v pacman >/dev/null 2>&1; then
        sudo pacman -Sy --noconfirm figlet chafa
    else
        echo "[!] Please install 'figlet' and 'chafa' manually."
    fi
fi

mkdir -p "$INSTALL_DIR"
if [ -f "${SCRIPT_DIR}/banner.sh" ]; then
    cp "${SCRIPT_DIR}/banner.sh" "${INSTALL_DIR}/banner.sh"
else
    curl -fsSL "${RAW_BASE}/banner.sh" -o "${INSTALL_DIR}/banner.sh"
fi
chmod +x "${INSTALL_DIR}/banner.sh"

# Copy or download image (uses built-in default image unless 'none')
SAVED_IMAGE=""
if [ "$IMAGE_PATH" = "none" ]; then
    SAVED_IMAGE=""
elif [ -z "$IMAGE_PATH" ]; then
    SAVED_IMAGE="${INSTALL_DIR}/banner.jpg"
    if [ -f "${SCRIPT_DIR}/assets/banner.jpg" ]; then
        cp "${SCRIPT_DIR}/assets/banner.jpg" "$SAVED_IMAGE"
    else
        curl -fsSL "${RAW_BASE}/assets/banner.jpg" -o "$SAVED_IMAGE" || SAVED_IMAGE=""
    fi
elif [[ "$IMAGE_PATH" =~ ^https?:// ]]; then
    EXT="${IMAGE_PATH%%\?*}"
    EXT="${EXT##*.}"
    [[ "$EXT" =~ ^(jpg|jpeg|png)$ ]] || EXT="jpg"
    SAVED_IMAGE="${INSTALL_DIR}/banner.${EXT}"
    curl -fsSL "$IMAGE_PATH" -o "$SAVED_IMAGE" || SAVED_IMAGE=""
elif [ -f "$IMAGE_PATH" ]; then
    EXT="${IMAGE_PATH##*.}"
    SAVED_IMAGE="${INSTALL_DIR}/banner.${EXT}"
    cp "$IMAGE_PATH" "$SAVED_IMAGE"
fi

cat > "${INSTALL_DIR}/config" << EOF
BANNER_TEXT="${BANNER_TEXT}"
IMAGE_PATH="${SAVED_IMAGE}"
CHAFA_SIZE="60x20"
CHAFA_SYMBOLS="half"
QUOTE_1="[+] Everything is connected. We see everything."
QUOTE_2=" >  You are not invisible. You are just unindexed."
QUOTE_3=" >  Trust no packet. Encrypt everything."
EOF

# Remove any previous ctOS Login block and add fresh hook
sed -i '/# === ctOS Login ===/,/# === End ctOS Login ===/d' "$BASHRC_FILE"

cat >> "$BASHRC_FILE" << 'EOF'
# === ctOS Login ===
if { [ -n "$SSH_CONNECTION" ] || [ -n "$SSH_TTY" ]; } && [ -z "$DEDSEC_SHOWN" ]; then
    export DEDSEC_SHOWN=1
    [ -x "$HOME/.config/ctos-login/banner.sh" ] && "$HOME/.config/ctos-login/banner.sh"
fi
# === End ctOS Login ===
EOF

# Ensure login shells load ~/.bashrc if ~/.bash_profile exists
if [ -f "${HOME}/.bash_profile" ] && ! grep -q '\.bashrc' "${HOME}/.bash_profile"; then
    printf '\n[ -f "$HOME/.bashrc" ] && . "$HOME/.bashrc"\n' >> "${HOME}/.bash_profile"
fi

# Also hook into ~/.zshrc if user uses zsh
if [ -f "${HOME}/.zshrc" ]; then
    sed -i '/# === ctOS Login ===/,/# === End ctOS Login ===/d' "${HOME}/.zshrc"
    cat >> "${HOME}/.zshrc" << 'EOF'
# === ctOS Login ===
if { [ -n "$SSH_CONNECTION" ] || [ -n "$SSH_TTY" ]; } && [ -z "$DEDSEC_SHOWN" ]; then
    export DEDSEC_SHOWN=1
    [ -x "$HOME/.config/ctos-login/banner.sh" ] && "$HOME/.config/ctos-login/banner.sh"
fi
# === End ctOS Login ===
EOF
fi

echo "[+] Installed successfully!"
echo "    Test now with: DEDSEC_SHOWN= SSH_CONNECTION=1 bash"
echo "    Edit settings anytime in: ${INSTALL_DIR}/config"
