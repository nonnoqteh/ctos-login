#!/usr/bin/env bash
# ctOS / Watch Dogs style animated SSH login banner

CONFIG_FILE="${HOME}/.config/ctos-login/config"
[ -f "$CONFIG_FILE" ] && source "$CONFIG_FILE"

BANNER_TEXT="${BANNER_TEXT:-non.noqteh}"
IMAGE_PATH="${IMAGE_PATH:-}"
CHAFA_SIZE="${CHAFA_SIZE:-60x20}"
CHAFA_SYMBOLS="${CHAFA_SYMBOLS:-half}"
QUOTE_1="${QUOTE_1:-[+] Everything is connected. We see everything.}"
QUOTE_2="${QUOTE_2:- >  You are not invisible. You are just unindexed.}"
QUOTE_3="${QUOTE_3:- >  Trust no packet. Encrypt everything.}"

clear
WHITE='\e[1;37m'
NEON='\e[38;5;46m'
GREEN='\e[1;32m'
RED='\e[1;31m'
DIM='\e[2;37m'
RESET='\e[0m'

tput civis 2>/dev/null
trap 'tput cnorm 2>/dev/null' INT TERM

type_line() {
    local color="$1" text="$2" delay="${3:-0.010}"
    echo -ne "$color"
    for (( i=0; i<${#text}; i++ )); do
        echo -n "${text:$i:1}"
        sleep "$delay"
    done
    echo -e "$RESET"
}

# 1. Connecting bar
echo -e "\n\n"
echo -e "              ${NEON}Connecting${RESET}"
echo -e "       ${NEON}┌──────────────────────┐${RESET}"
for step in 2 5 9 13 17 20 22; do
    bar=""; rem=""
    for ((i=0; i<step; i++)); do bar+="█"; done
    for ((i=step; i<22; i++)); do rem+=" "; done
    printf "\r       ${NEON}│%s%s│${RESET}" "$bar" "$rem"
    sleep 0.08
done
echo -e "\n       ${NEON}└──────────────────────┘${RESET}"
sleep 0.15
clear

# 2. Animated image render via chafa (if configured and available)
if [ -n "$IMAGE_PATH" ] && [ -f "$IMAGE_PATH" ] && command -v chafa >/dev/null 2>&1; then
    ART=$(chafa --size="$CHAFA_SIZE" --symbols="$CHAFA_SYMBOLS" "$IMAGE_PATH")
    while IFS= read -r line; do
        printf '%s\n' "$line"
        sleep 0.03
    done <<< "$ART"
    echo ""
fi

# 3. Glitching figlet banner
if command -v figlet >/dev/null 2>&1; then
    BANNER=$(figlet -f slant "$BANNER_TEXT")
    LINES_COUNT=$(printf '%s\n' "$BANNER" | wc -l)

    while IFS= read -r line; do
        printf '%b%s%b\n' "$WHITE" "$line" "$RESET"
        sleep 0.04
    done <<< "$BANNER"

    tput cuu "$LINES_COUNT" 2>/dev/null
    while IFS= read -r line; do
        printf '%b%s%b\n' "$RED" "$line" "$RESET"
    done <<< "$BANNER"
    sleep 0.07

    tput cuu "$LINES_COUNT" 2>/dev/null
    while IFS= read -r line; do
        printf '%b%s%b\n' "$GREEN" "$line" "$RESET"
    done <<< "$BANNER"
else
    echo -e "${GREEN}${BANNER_TEXT}${RESET}"
fi

# 4. Hacker quotes
echo -e "${DIM}──────────────────────────────────────────────────────────${RESET}"
type_line "$RED"   " ${QUOTE_1}" 0.010
type_line "$WHITE" " ${QUOTE_2}" 0.008
type_line "$GREEN" " ${QUOTE_3}" 0.008
echo -e "${DIM}──────────────────────────────────────────────────────────${RESET}"

# 5. System & security telemetry
SERVER_IP=$(hostname -I 2>/dev/null | awk '{print $1}')
CLIENT_IP=$(echo "$SSH_CONNECTION" | awk '{print $1}')
NOW_TIME=$(date "+%Y-%m-%d %H:%M:%S (%Z)")
UP_TIME=$(uptime -p 2>/dev/null | sed 's/up //')
CPU_USAGE=$(awk '{u=$2+$4; t=$2+$4+$5; if (NR==1){u1=u; t1=t;} else printf "%.0f%%", (u-u1)*100/(t-t1); }' <(grep '^cpu ' /proc/stat) <(sleep 0.2; grep '^cpu ' /proc/stat) 2>/dev/null)
RAM_USAGE=$(free -h 2>/dev/null | awk '/^Mem:/ {print $3 "/" $2}')
DISK_USAGE=$(df -h / 2>/dev/null | awk 'NR==2 {print $3 "/" $2 " (" $5 ")"}')
ACTIVE_USERS=$(who 2>/dev/null | wc -l)

if [ -r /var/log/btmp ]; then
    FAILED_LOGINS=$(lastb 2>/dev/null | head -n -2 | wc -l)
elif command -v journalctl >/dev/null 2>&1 && journalctl -n 1 >/dev/null 2>&1; then
    FAILED_LOGINS=$(journalctl -u ssh -u sshd --since "24 hours ago" 2>/dev/null | grep -cE "Failed password|Invalid user")
else
    FAILED_LOGINS="Restricted"
fi

echo -e " ${WHITE}NODE_HOST   ${RED}:${RESET} ${GREEN}$(hostname)  (Users online: ${ACTIVE_USERS})${RESET}"; sleep 0.06
echo -e " ${WHITE}SERVER_IP   ${RED}:${RESET} ${WHITE}${SERVER_IP:-N/A}  <-- Client: ${CLIENT_IP:-Local}${RESET}"; sleep 0.06
echo -e " ${WHITE}LOCAL_TIME  ${RED}:${RESET} ${GREEN}${NOW_TIME}${RESET}"; sleep 0.06
echo -e " ${WHITE}UPTIME      ${RED}:${RESET} ${GREEN}${UP_TIME:-N/A}${RESET}"; sleep 0.06
echo -e " ${WHITE}FAILED_AUTH ${RED}:${RESET} ${GREEN}${FAILED_LOGINS} (failed attempts)${RESET}"; sleep 0.06
echo -e "${DIM}──────────────────────────────────────────────────────────${RESET}"
echo -e " ${WHITE}CPU_USAGE   ${RED}:${RESET} ${GREEN}${CPU_USAGE:-N/A}${RESET}"; sleep 0.06
echo -e " ${WHITE}RAM_USAGE   ${RED}:${RESET} ${GREEN}${RAM_USAGE:-N/A}${RESET}"; sleep 0.06
echo -e " ${WHITE}DISK_USAGE  ${RED}:${RESET} ${GREEN}${DISK_USAGE:-N/A}${RESET}"; sleep 0.06
echo -e "${DIM}──────────────────────────────────────────────────────────${RESET}\n"

tput cnorm 2>/dev/null
