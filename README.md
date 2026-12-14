# ctOS Login — Watch Dogs Style SSH Banner

An animated Watch Dogs / ctOS-inspired SSH login banner for Linux servers. Features a connecting progress bar, optional terminal image rendering via `chafa`, glitching `figlet` ASCII text, hacker quotes, and live server security telemetry.

## Features
- **Custom Banner Text**: Set any name or tag (not hardcoded) during installation or in `~/.config/ctos-login/config`.
- **Animated Image Support**: Renders any `.jpg` or `.png` image line-by-line in the terminal using `chafa`.
- **Glitch Reveal**: White → Red → Neon Green glitch animation on your banner text.
- **System & Security Telemetry**: Displays `NODE_HOST`, `SERVER_IP` & `Client IP`, `LOCAL_TIME`, `UPTIME/RAM`, and `FAILED_AUTH` (failed SSH login attempts).
- **Runs Only on SSH**: Triggered once per SSH session (`$SSH_CONNECTION`).

## Quick Install

```bash
git clone https://github.com/nonnoqteh/ctos-login.git
cd ctos-login
chmod +x install.sh uninstall.sh banner.sh
./install.sh
```

Or pass your name and image directly via flags:

```bash
./install.sh --name "non.noqteh" --image ~/hands.jpg
```

## Test Without Reconnecting

```bash
DEDSEC_SHOWN= SSH_CONNECTION=1 bash
```

## Customization

Edit `~/.config/ctos-login/config` anytime to change:
- `BANNER_TEXT`: Your custom title
- `IMAGE_PATH`: Path to your `.jpg` / `.png` image (leave empty to disable)
- `CHAFA_SIZE` / `CHAFA_SYMBOLS`: Image dimensions and render mode (`half`, `braille`, `block`)
- `QUOTE_1`, `QUOTE_2`, `QUOTE_3`: Custom status lines

## Uninstall

```bash
./uninstall.sh
```

## License

MIT
