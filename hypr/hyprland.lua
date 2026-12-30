-- ~/.config/hypr/hyprland.lua
-- Hyprland Lua configuration for Fedora + Wofi + Waybar (Kanagawa Battery-Optimized)

---------------------
---- MONITOR --------
---------------------

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.25 })

---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "kitty"
local fileManager = "dolphin"
local launcher    = "wofi --show drun"

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("pgrep -x waybar >/dev/null || waybar")
    hl.exec_cmd("pgrep -x swaync >/dev/null || swaync")
    hl.exec_cmd("pgrep -x hyprpaper >/dev/null || hyprpaper")
    hl.exec_cmd("pgrep -x blueman-applet >/dev/null || blueman-applet")
    hl.exec_cmd("pgrep -x hypridle >/dev/null || hypridle")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("gnome-keyring-daemon --start --components=pkcs11,secrets,ssh")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("GTK_THEME", "Nordic")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in = 6,
        gaps_out = 12,
        border_size = 2,
        col = {
            -- Static Kanagawa gradient (zero continuous GPU wake-ups)
            active_border = { colors = {"rgba(7e9cd8ff)", "rgba(957fb8ff)", "rgba(d27e99ff)"}, angle = 45 },
            inactive_border = "rgba(363646aa)",
        },
        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 12,
        rounding_power = 2,
        -- Opaque active window avoids continuous background blur shader passes
        active_opacity = 1.0,
        inactive_opacity = 0.93,
        dim_inactive = false,

        shadow = {
            enabled = true,
            range = 8,
            render_power = 2,
            color = 0x551a1a24,
        },

        blur = {
            enabled = true,
            size = 4,
            passes = 1,
            new_optimizations = true,
            xray = false,
            vibrancy = 0.15,
        },
    },

    animations = {
        enabled = true,
    },
})

-------------------------
---- ANIMATION CURVES ----
-------------------------

hl.curve("easeOutQuint",   { type = "bezier", points = {{0.23, 1}, {0.32, 1}} })
hl.curve("almostLinear",   { type = "bezier", points = {{0.5, 0.5}, {0.75, 1}} })
hl.curve("quick",          { type = "bezier", points = {{0.15, 0}, {0.1, 1}} })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 4.0,  bezier = "easeOutQuint" })
-- Disabled continuous borderangle loop to save battery
hl.animation({ leaf = "borderangle",   enabled = false })
hl.animation({ leaf = "windows",       enabled = true,  speed = 3.2,  bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 3.0,  bezier = "easeOutQuint", style = "popin 88%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.8,  bezier = "quick",        style = "popin 88%" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.8,  bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.5,  bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 2.5,  bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.0,  bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 3.0,  bezier = "easeOutQuint", style = "popin 92%" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "quick",        style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.5,  bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.2,  bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 2.6,  bezier = "easeOutQuint", style = "slide" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 2.6,  bezier = "easeOutQuint", style = "slide" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 2.6,  bezier = "easeOutQuint", style = "slide" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 5,    bezier = "quick" })

------------------------
---- LAYOUT & POWER ----
------------------------

hl.config({
    dwindle = {
        preserve_split = true,
    },
    master = {
        new_status = "master",
    },
    scrolling = {
        fullscreen_on_one_column = true,
    },
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
        vrr = 1,
    },
    binds = {
        workspace_back_and_forth = true,
    },
})

---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",
        follow_mouse = 1,
        sensitivity = 0,

        touchpad = {
            natural_scroll = true,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER"

-- Applications & System
hl.bind(mainMod .. " + RETURN",    hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E",         hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + R",         hl.dsp.exec_cmd(launcher))
hl.bind(mainMod .. " + L",         hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + B",         hl.dsp.exec_cmd("pkill -x waybar || waybar"))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("blueman-manager"))

-- Window actions
hl.bind(mainMod .. " + Q",         hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.window.kill())
hl.bind(mainMod .. " + V",         hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P",         hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J",         hl.dsp.layout("togglesplit"))

-- Exit Hyprland
hl.bind("SUPER + M", hl.dsp.exit())

-- Focus movement
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Resize windows
local resizeUnit = 20
hl.bind(mainMod .. " + SHIFT + RIGHT",
    hl.dsp.window.resize({ x = resizeUnit, y = 0, relative = true }),
    { repeating = true })
hl.bind(mainMod .. " + SHIFT + LEFT",
    hl.dsp.window.resize({ x = -resizeUnit, y = 0, relative = true }),
    { repeating = true })
hl.bind(mainMod .. " + SHIFT + UP",
    hl.dsp.window.resize({ x = 0, y = -resizeUnit, relative = true }),
    { repeating = true })
hl.bind(mainMod .. " + SHIFT + DOWN",
    hl.dsp.window.resize({ x = 0, y = resizeUnit, relative = true }),
    { repeating = true })

-- Workspaces 1-10 (0 selects workspace 10)
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key,
        hl.dsp.window.move({ workspace = i }))
    hl.bind(mainMod .. " + CTRL + " .. key,
        hl.dsp.window.move({ workspace = i, follow = false }))
end

-- Fullscreen modes
hl.bind(mainMod .. " + CTRL + F",
    hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + F",
    hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

-- Screenshots (requires grim + slurp + wl-clipboard). Saves to ~/Pictures and copies to clipboard.
hl.bind("PRINT", hl.dsp.exec_cmd(
    'mkdir -p "$HOME/Pictures" && grim - | tee "$HOME/Pictures/Screenshot-$(date +%F_%H-%M-%S).png" | wl-copy --type image/png'
))
hl.bind(mainMod .. " + PRINT", hl.dsp.exec_cmd(
    'geometry=$(slurp) && [ -n "$geometry" ] && mkdir -p "$HOME/Pictures" && grim -g "$geometry" - | tee "$HOME/Pictures/Screenshot-$(date +%F_%H-%M-%S).png" | wl-copy --type image/png'
))

-- Scratchpad
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Cycle existing workspaces with Super + mouse wheel
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Drag/resize with Super + mouse buttons
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Volume and media keys
hl.bind("XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
    { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",
    hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    { locked = true, repeating = true })
hl.bind("XF86AudioMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    { locked = true })
hl.bind("XF86AudioMicMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    { locked = true })

-- Brightness keys (requires brightnessctl)
hl.bind("XF86MonBrightnessUp",
    hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),
    { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",
    hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),
    { locked = true, repeating = true })

-- Night Light
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("pgrep -x hyprsunset >/dev/null && pkill -x hyprsunset || hyprsunset -t 4500"))

-- Media keys (requires playerctl)
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-------------------------------
---- WINDOWS AND WORKSPACES ---
-------------------------------

-- Ignore maximize requests from applications.
hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland.
hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    no_focus = true,
})

-- Hyprland-run window rule
hl.window_rule({
    name = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move = "20 monitor_h-120",
    float = true,
})
