#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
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

if [ -z "$BANNER_TEXT" ]; then
    read -rp "Enter banner text (default: ctOS): " BANNER_TEXT
    BANNER_TEXT="${BANNER_TEXT:-ctOS}"
fi

if [ -z "$IMAGE_PATH" ]; then
    read -rp "Enter path to image (.jpg/.png) or leave empty to skip: " IMAGE_PATH
fi

# Install dependencies if missing
if ! command -v figlet >/dev/null 2>&1 || { [ -n "$IMAGE_PATH" ] && ! command -v chafa >/dev/null 2>&1; }; then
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
cp "${SCRIPT_DIR}/banner.sh" "${INSTALL_DIR}/banner.sh"
chmod +x "${INSTALL_DIR}/banner.sh"

# Copy image if provided
SAVED_IMAGE=""
if [ -n "$IMAGE_PATH" ] && [ -f "$IMAGE_PATH" ]; then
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
if [ -n "$SSH_CONNECTION" ] && [ -z "$DEDSEC_SHOWN" ]; then
    export DEDSEC_SHOWN=1
    [ -x "$HOME/.config/ctos-login/banner.sh" ] && "$HOME/.config/ctos-login/banner.sh"
fi
# === End ctOS Login ===
EOF

echo "[+] Installed successfully!"
echo "    Test now with: DEDSEC_SHOWN= SSH_CONNECTION=1 bash"
echo "    Edit settings anytime in: ${INSTALL_DIR}/config"
