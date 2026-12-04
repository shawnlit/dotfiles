# Hyprland Configuration (Kanagawa Battery-Optimized)

A lightweight, battery-conscious Hyprland setup written in Lua (`hyprland.lua`) designed for Fedora Linux. Styled with a static **Kanagawa** color palette (`#7e9cd8`, `#957fb8`, `#d27e99`) and tuned to minimize continuous GPU wake-ups.

---

## Features & Power Optimizations

* **Zero Idle GPU Loops:** Active window opacity is set to `1.0` to avoid continuous background blur shader passes, and the `borderangle` gradient rotation animation is disabled.
* **Lightweight Blur & VRR:** Uses single-pass blur (`passes = 1`) and Variable Refresh Rate (`vrr = 1`) to conserve laptop battery life.
* **Complete Ecosystem:** Integrated with `waybar`, `swaync`, `wofi`, `hyprpaper`, `hypridle`, `hyprlock`, and `hyprsunset`.

---

## Required Software & Dependencies

Install the following packages when deploying these dotfiles to a new machine.

### 1. Core Desktop & Hyprland Ecosystem
| Package | Role in Config |
| :--- | :--- |
| `hyprland` | Wayland compositor |
| `hyprlua` *(or Lua config loader)* | Evaluates `hyprland.lua` into Hyprland |
| `hyprpaper` | Wallpaper daemon |
| `hypridle` | Idle management daemon |
| `hyprlock` | Screen locker (`Super + L`) |
| `hyprsunset` | Blue-light / night-light filter (`Super + N`) |
| `waybar` | Status bar (`Super + B` to toggle) |
| `swaync` | Notification center daemon |
| `wofi` | Application launcher (`Super + R`) |

### 2. Default Applications & Utilities
| Package | Role in Config |
| :--- | :--- |
| `kitty` | Default terminal emulator (`Super + Enter`) |
| `dolphin` | Default file manager (`Super + E`) |
| `blueman` | Bluetooth tray applet & manager (`Super + Shift + B`) |
| `grim` & `slurp` | Fullscreen & region screenshots (`Print` / `Super + Print`) |
| `brightnessctl` | Hardware backlight control |
| `playerctl` | MPRIS media playback controls |
| `wireplumber` (`wpctl`) | PipeWire volume & microphone mute controls |
| `qt6ct` & `Nordic` GTK theme | Consistent dark theming (`GTK_THEME=Nordic`, `QT_QPA_PLATFORMTHEME=qt6ct`) |

### Fedora Quick Install
```bash
# Enable COPR for Hyprland ecosystem tools if not in base repos
sudo dnf copr enable solopasha/hyprland

# Install core packages & utilities
sudo dnf install hyprland hyprpaper hypridle hyprlock hyprsunset \
  waybar SwayNotificationCenter wofi kitty dolphin blueman \
  grim slurp brightnessctl playerctl wireplumber qt6ct
