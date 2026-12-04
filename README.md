# Fedora Hyprland Dotfiles (Kanagawa Battery-Optimized)

A complete, battery-conscious Wayland desktop environment and development setup for **Fedora Linux**, built around **Hyprland** (configured in Lua), **Waybar**, **Kitty**, **Wofi**, and **Neovim**.

---

## Highlights & Design Goals

* **Battery-First Compositor Tuning:** Static Kanagawa gradient borders (no continuous `borderangle` shader loops), opaque active windows (`active_opacity = 1.0`) to eliminate continuous background blur shader passes, single-pass blur (`passes = 1`), and Variable Refresh Rate (`vrr = 1`).
* **Modular & Declarative:** Hyprland settings and keybindings live in `hypr/hyprland.lua`; Waybar includes persistent workspaces, live hardware telemetry, power profile switching, an expandable audio drawer, and `swaync` controls.
* **Ready-to-Code Editor:** Neovim configured with `lazy.nvim`, Treesitter, Telescope, Neo-tree, Lualine, Autopairs, and Catppuccin.
