# JFP Sensor for Omarchy (`jarohull.jfp-sensor`)

<p align="center">
  <img src="https://img.shields.io/badge/Omarchy-bar%20plugin-7aa2f7" alt="Omarchy bar plugin">
  <img src="https://img.shields.io/badge/Quickshell-QML-9ece6a" alt="Quickshell QML">
  <img src="https://img.shields.io/badge/license-MIT-blue" alt="License: MIT">
  <img src="https://img.shields.io/badge/version-1.0.0-blue" alt="Version 1.0.0">
  <img src="https://img.shields.io/badge/engine-jfp--sensor%20v0.3.0-orange" alt="Engine: jfp-sensor v0.3.0">
  <img src="https://img.shields.io/badge/gestures-13%20local%20ONNX-brightgreen" alt="13 local ONNX gestures">
  <img src="https://img.shields.io/badge/i18n-EN%20%2B%20PL-purple" alt="i18n: EN + PL">
  <img src="https://img.shields.io/badge/platform-Linux%20%2F%20Hyprland-lightgrey" alt="Platform: Linux / Hyprland">
  <img src="https://img.shields.io/badge/local--only-yes-brightgreen" alt="Local only">
  <img src="https://img.shields.io/badge/no%20cloud-yes-brightgreen" alt="No cloud">
  <img src="https://img.shields.io/badge/self--hosted-yes-brightgreen" alt="Self-hosted">
  <img src="https://img.shields.io/badge/Ed25519-signed-blueviolet" alt="Ed25519 signed atoms">
  <img src="https://img.shields.io/badge/no%20pixels-sent-informational" alt="No pixels sent">
  <img src="https://img.shields.io/badge/no%20LLMs-required-brightgreen" alt="No LLMs required">
  <img src="https://img.shields.io/badge/no%20Docker-yes-brightgreen" alt="No Docker">
  <img src="https://img.shields.io/badge/no%20Python%20runtime-yes-brightgreen" alt="No Python runtime">
  <img src="https://img.shields.io/badge/proof%20chain-built--in%20SHA--256-blueviolet" alt="Built-in proof chain SHA-256">
  <img src="https://img.shields.io/badge/MCP-stdio-purple" alt="MCP stdio">
</p>

<p align="center">
  <img src="assets/powered-by-jfp.png" alt="Powered by JFP" width="320">
</p>

<p align="center">
  <strong>No hands on deck.</strong> <em>Seen, not watched.</em>
</p>

<p align="center">
  <img src="assets/demo.gif" alt="JFP Sensor Omarchy Plugin Demo" width="840">
</p>

Native Omarchy shell bar widget for [`jfp-sensor`](https://github.com/jarohull-ai/JFP-Sensor-Interface) — local, CPU-only camera & 13-gesture hand control with Ed25519-signed event atoms, zero pixels sent anywhere, and user-defined desktop actions via `~/.config/jfp-sensor/config.toml`.

## Features

- **Bar indicator (`md-eye` / `md-eye_off`)**: dimmed when stopped, normal when active, accented for 2 s whenever a verified gesture fires.
- **Right-click**: instant `jfp-sensor start` / `jfp-sensor stop` toggle.
- **Left-click (`PopupCard`)**:
  - Live `jfp-sensor status --json` (`ON/OFF`, camera, detector, hand gestures, active action rules, short Ed25519 `key_id`).
  - Last 5 verified atoms from `jfp-sensor sense --seconds 30 --format json` (label, event, confidence, time).
  - One-click controls: **Start / Stop**, **Hands ON/OFF**, **Actions ON/OFF**, and **Edit `config.toml`** (auto-initializes `desk-demo` if missing).
- **Omarchy native**: inherits current theme, motion settings (`Style.duration`), `Text.PlainText` UI safety, and live `en` / `pl` translations.

## Supported Gestures (13 verified on live webcam)

| Category | Gesture labels | Example Omarchy action (`[[actions]]`) |
|---|---|---|
| Static hand (`mediapipe-hands@v1`) | `open_palm`, `closed_fist`, `thumbs_up`, `thumbs_down`, `pointing_up`, `victory`, `finger_gun` | `playerctl play-pause`, `wpctl set-mute`, `hyprctl dispatch killactive` |
| Directional hand (`mediapipe-hands@v1`) | `swipe_left`, `swipe_right`, `move_up`, `move_down` | `hyprctl dispatch workspace e+1` / `e-1`, `wpctl set-volume` |
| Motion / privacy (`motion-gesture@v1`) | `wave`, `cover_lens` | `omarchy-notification-send`, `omarchy-lock-screen` |
| Presence (`yolov8n`) | `person` (`appear` / `disappear`) | Custom presence / idle triggers |

All actions are **strictly opt-in** and configured by you in `~/.config/jfp-sensor/config.toml` (explicit `argv` arrays, no shell interpolation).

## Prerequisites

Install the `jfp-sensor` engine (`ffmpeg` + Linux `x86_64` binary from [JFP-Sensor-Interface Releases](https://github.com/jarohull-ai/JFP-Sensor-Interface/releases) or `cargo install --git https://github.com/jarohull-ai/JFP-Sensor-Interface`):

```bash
jfp-sensor setup
jfp-sensor init-config --profile desk-demo
```

## Install Plugin

```bash
omarchy plugin add https://github.com/jarohull-ai/omarchy-jfp-sensor --enable
omarchy bar put jarohull.jfp-sensor --section right
```

Or install from a local clone:

```bash
mkdir -p ~/.config/omarchy/plugins
ln -sfn "$(pwd)" ~/.config/omarchy/plugins/jarohull.jfp-sensor
omarchy plugin validate ~/.config/omarchy/plugins/jarohull.jfp-sensor
omarchy bar put jarohull.jfp-sensor --section right
```

## Remove

```bash
omarchy bar remove jarohull.jfp-sensor
omarchy plugin remove jarohull.jfp-sensor
```

## Customizing Actions

Left-click the eye icon → **Edit `config.toml`** (or edit `~/.config/jfp-sensor/config.toml`):

```toml
[sensor]
hands = true
actions_enabled = true

[[actions]]
name = "next-workspace"
label = "swipe_left"
event = "swipe_left"
cooldown_seconds = 1.2
exec = ["hyprctl", "dispatch", "workspace", "e+1"]

[[actions]]
name = "shoot-window"
label = "finger_gun"
event = "finger_gun"
cooldown_seconds = 2.0
exec = ["hyprctl", "dispatch", "killactive"]
```

Right-click the bar icon (stop → start) to reload edited rules.

## License

- This Omarchy plugin (`BarWidget.qml`, `manifest.json`, `i18n/`): **MIT** (see [`LICENSE`](LICENSE)).
- The underlying [`jfp-sensor`](https://github.com/jarohull-ai/JFP-Sensor-Interface) engine: PolyForm Noncommercial 1.0.0.
