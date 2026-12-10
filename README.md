# wifi-hotspot

A zero-dependency Linux TUI and CLI for running a **Wi-Fi Hotspot while staying connected to Wi-Fi** (simultaneous AP + STA mode on a single radio), built with Python standard library (`curses`), `iw`, and `NetworkManager`.

## Why?

Default Linux desktop GUIs (GNOME/KDE) reuse the primary Wi-Fi interface when enabling Hotspot, disconnecting your existing Wi-Fi connection. `wifi-hotspot` creates a virtual AP interface (`ap0`), automatically locks its band and channel to match your active Wi-Fi connection, configures WPA2-PSK connection sharing via `NetworkManager`, and handles Docker `FORWARD` firewall rules automatically.

## Features

- **Simultaneous AP + STA mode**: stay connected to Wi-Fi while sharing internet via a virtual `ap0` interface.
- **Auto band & channel sync**: automatically matches the active Wi-Fi frequency and channel (2.4 GHz or 5 GHz).
- **Zero Python dependencies**: pure Python 3 standard library (`curses`).
- **Built-in QR code**: scan directly from your phone camera via `nmcli` (in both TUI modal and CLI).
- **Docker-friendly forwarding**: automatically inserts scoped `DOCKER-USER` / `FORWARD` rules on start and cleans them up on stop.
- **Live device monitor**: displays connected devices with MAC, IP, hostname, signal strength, and RX/TX traffic.
- **Multi-language (i18n)**: ships with English (`en`) by default and loads additional JSON locale files from `locales/` or `~/.config/wifi-hotspot/locales/`.

## Requirements

- Linux with a Wi-Fi adapter/driver supporting simultaneous `managed` + `AP` interface combinations. Check yours with:
  ```bash
  iw list | grep -A 10 "valid interface combinations"
  ```
- Python 3.10+
- `iw`, `ip` (iproute2), `nmcli` (NetworkManager), `dnsmasq`, `sudo`
- `iptables` (optional, used automatically if Docker or a `FORWARD DROP` policy is active)

## Installation

```bash
git clone https://github.com/Fadhil-Sabar/wifi-hotspot.git
cd wifi-hotspot
./install.sh
```

Make sure `~/.local/bin` is in your `PATH`.

## Usage

### Interactive TUI

```bash
wifi-hotspot
```

Keybindings:
- `Enter` / `s`: Start or stop hotspot
- `c`: Show Wi-Fi QR code (when active)
- `e`: Edit SSID and password (`Ctrl+G` to generate a random password)
- `p`: Show or hide password
- `r`: Refresh status
- `q`: Quit

### CLI

```bash
wifi-hotspot start
wifi-hotspot stop
wifi-hotspot status
wifi-hotspot qr
wifi-hotspot config --ssid "MyHotspot" --password "strongpassword"
wifi-hotspot config --lang en
wifi-hotspot languages
```

Configuration is stored in `~/.config/wifi-hotspot/config.json` with `0600` permissions.

## Multi-Language (i18n)

`wifi-hotspot` defaults to English (`en`) and resolves languages in this order:
1. `--lang <code>` CLI flag (for example, `wifi-hotspot --lang id`)
2. `WIFI_HOTSPOT_LANG` environment variable
3. `lang` field in `~/.config/wifi-hotspot/config.json`
4. System `LANG` / `LC_MESSAGES` if a matching locale file exists, otherwise `en`

### Adding a New Language

1. Copy [`locales/en.json`](locales/en.json) to `locales/<code>.json` (or `~/.config/wifi-hotspot/locales/<code>.json` for local-only translations).
2. Update `_meta.code`, `_meta.name`, and translate the string values (keep `{placeholder}` names intact).
3. Verify with `wifi-hotspot languages` and test with `wifi-hotspot --lang <code>`.

## License

MIT
