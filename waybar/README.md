# Waybar Configuration (Kanagawa)

A clean, modular top bar for Hyprland styled to match the **Kanagawa** color scheme (`#dcd7ba`, `#c8c093`, `#7aa89f`, `#957fb8`, `#d27e99`), featuring live system telemetry, power profile switching, an expandable audio slider, and `swaync` notification integration.

---

## Layout Overview

| Left | Center | Right |
| :--- | :--- | :--- |
| Hyprland Workspaces (5 persistent) | Clock & Interactive Kanagawa Calendar | Privacy indicators, CPU, Temp, RAM, Power Profile, Idle Inhibitor, Keyboard Layout, Backlight, Audio Drawer, Bluetooth, Network, Battery, Notifications (`swaync`), System Tray |

---

## Required Software & Dependencies

Install these packages when deploying this Waybar config to a new machine so every module, icon, and click action works out of the box.

### 1. Core & System Daemons
| Package | Module / Purpose |
| :--- | :--- |
| `waybar` | Status bar |
| `SwayNotificationCenter` (`swaync-client`) | `custom/notification` bell & Do Not Disturb controls |
| `power-profiles-daemon` | `power-profiles-daemon` mode switcher (`performance` / `balanced` / `power-saver`) |
| `wireplumber` / `pipewire-pulse` | `pulseaudio` & `pulseaudio/slider` volume control |
| `bluez` & `blueman` | `bluetooth` status & `blueman-manager` |
| `NetworkManager` & `nm-connection-editor` | `network` status, `nm-connection-editor`, and `nmtui` |
| `brightnessctl` | `backlight` scroll brightness adjustment |
| `util-linux` (`rfkill`) | Right-click Bluetooth hardware toggle |

### 2. Click-Action Tools & Fonts
| Package | Module / Purpose |
| :--- | :--- |
| `btop` | Opens in `kitty` when clicking CPU, Temperature, or Memory |
| `pavucontrol` | Opens when left-clicking the Audio module |
| `kitty` | Terminal used for `btop` and `nmtui` launch actions |
| **Nerd Font** (e.g., `JetBrainsMono Nerd Font`) | Renders all bar icons (``, ``, ``, `󰂯`, ``, etc.) |

### Fedora Quick Install
```bash
sudo dnf install waybar SwayNotificationCenter power-profiles-daemon \
  wireplumber pipewire-pulseaudio pavucontrol bluez blueman \
  NetworkManager network-manager-applet brightnessctl btop kitty
