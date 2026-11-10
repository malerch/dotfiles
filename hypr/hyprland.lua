
-- ─────────────────────────────────────────────────────────────────────
--  Hyprland Lua configuration
--  Converted from the original hyprland.conf
-- ─────────────────────────────────────────────────────────────────────

-- ── MONITORS ───────────────────────────────────────────────────────────

hl.monitor({
    output = "eDP-1",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

-- ── MY PROGRAMS ────────────────────────────────────────────────────────

local terminal = "alacritty"
local fileManager = "thunar"
local menu = "rofi"

-- ── ENVIRONMENT VARIABLES ─────────────────────────────────────────────

hl.env("XCURSOR_SIZE", "15")
hl.env("HYPRCURSOR_SIZE", "15")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("GDK_DPI_SCALE", "1")
hl.env("XFT_DPI", "90")
hl.env("XFT_FONT", "GohuFont-11")

-- ── LOOK AND FEEL ─────────────────────────────────────────────────────

hl.config({
    general = {
        ["col.active_border"] = "rgba(61afefff)",
        ["col.inactive_border"] = "rgba(444444ff)",
        gaps_in = 5,
        gaps_out = 19,
        border_size = 2,
        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 1,
        rounding_power = 2,
        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = true,
            range = 5,
            render_power = 4,
            color = "rgba(1fbeffee)",
        },

        blur = {
            size = 2,
            passes = 1,
            brightness = 0.4,
        },
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
    },

    input = {
        kb_layout = "gb,nl",
        kb_options = "ctrl:nocaps",
        follow_mouse = 1,
        sensitivity = 0,

        touchpad = {
            disable_while_typing = false,
            natural_scroll = true,
        },
    },
})

-- ── DEVICE CONFIGURATION ──────────────────────────────────────────────

hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})

-- ── ANIMATIONS ────────────────────────────────────────────────────────

hl.curve("easeOutQuint", {
    type = "bezier",
    points = {{0.23, 1}, {0.32, 1}},
})

hl.curve("easeInOutCubic", {
    type = "bezier",
    points = {{0.65, 0.05}, {0.36, 1}},
})

hl.curve("linear", {
    type = "bezier",
    points = {{0, 0}, {1, 1}},
})

hl.curve("almostLinear", {
    type = "bezier",
    points = {{0.5, 0.5}, {0.75, 1.0}},
})

hl.curve("quick", {
    type = "bezier",
    points = {{0.15, 0}, {0.1, 1}},
})

hl.animation({
    leaf = "global",
    enabled = true,
    speed = 10,
    bezier = "default",
})

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 5.39,
    bezier = "easeOutQuint",
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 4.79,
    bezier = "easeOutQuint",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 4.1,
    bezier = "easeOutQuint",
    style = "popin 87%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 1.49,
    bezier = "linear",
    style = "popin 87%",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 1.73,
    bezier = "almostLinear",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 1.46,
    bezier = "almostLinear",
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 3.03,
    bezier = "quick",
})

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 3.81,
    bezier = "easeOutQuint",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 4,
    bezier = "easeOutQuint",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 1.5,
    bezier = "linear",
    style = "fade",
})

hl.animation({
    leaf = "fadeLayersIn",
    enabled = true,
    speed = 1.79,
    bezier = "almostLinear",
})

hl.animation({
    leaf = "fadeLayersOut",
    enabled = true,
    speed = 1.39,
    bezier = "almostLinear",
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 1.94,
    bezier = "almostLinear",
    style = "fade",
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 1.21,
    bezier = "almostLinear",
    style = "fade",
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 1.94,
    bezier = "almostLinear",
    style = "fade",
})

-- ── KEYBINDINGS ───────────────────────────────────────────────────────

local mod = "ALT"

-- Keyboard language switch
hl.bind("SUPER + E", hl.dsp.exec_cmd(
    'hyprctl switchxkblayout "at-translated-set-2-keyboard" 0'
))
hl.bind("SUPER + N", hl.dsp.exec_cmd(
    'hyprctl switchxkblayout "at-translated-set-2-keyboard" 1'
))

-- Applications
hl.bind("ALT + T", hl.dsp.exec_cmd(terminal))
hl.bind("ALT + B", hl.dsp.exec_cmd("firefox"))
hl.bind("ALT + F", hl.dsp.exec_cmd(fileManager))
hl.bind("ALT + W", hl.dsp.window.close())
hl.bind("ALT + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind("ALT + braceleft", hl.dsp.window.pseudo())
hl.bind("ALT + J", hl.dsp.layout("togglesplit"))
hl.bind("ALT + SPACE", hl.dsp.exec_cmd(menu .. " -show drun"))

-- Move focus
hl.bind("ALT + left", hl.dsp.focus({ direction = "left" }))
hl.bind("ALT + right", hl.dsp.focus({ direction = "right" }))
hl.bind("ALT + up", hl.dsp.focus({ direction = "up" }))
hl.bind("ALT + down", hl.dsp.focus({ direction = "down" }))

-- Workspaces
for i = 1, 4 do
    hl.bind("ALT + " .. i, hl.dsp.focus({ workspace = i }))
    hl.bind("SUPER + " .. i, hl.dsp.window.move({ workspace = i }))
end

hl.bind("ALT + 9", hl.dsp.focus({ workspace = 9 }))
hl.bind("SUPER + 9", hl.dsp.window.move({ workspace = 9 }))

-- Special workspace
hl.bind("SUPER + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind("SUPER + SHIFT + S",
    hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll workspaces
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Mouse movement and resizing
hl.bind("ALT + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("ALT + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Suspend on lid close
hl.bind("switch:Lid Switch",
    hl.dsp.exec_cmd("systemctl suspend"),
    { locked = true })

-- Multimedia
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(
    "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"
), { locked = true, repeating = true })

hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(
    "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
), { locked = true, repeating = true })

hl.bind("XF86AudioMute", hl.dsp.exec_cmd(
    "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
), { locked = true })

hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(
    "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"
), { locked = true })

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(
    "brightnessctl s 10%+"
), { locked = true, repeating = true })

hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(
    "brightnessctl s 10%-"
), { locked = true, repeating = true })

hl.bind("PRINT", hl.dsp.exec_cmd([[
slurp | tee >(grim -g "$(cat)" "$HOME/Pictures/Screenshots/screenshot-$(date +'%Y-%m-%d-%H%M%S').png") | grim -g "$(cat)" - | wl-copy
]]))

hl.bind("XF86Display", hl.dsp.exec_cmd(
    "hyprctl dispatch cyclenextmonitor"
))

hl.bind("XF86Tools", hl.dsp.exec_cmd("hyprlock"))
-- ── WINDOWS AND WORKSPACES ────────────────────────────────────────────

hl.window_rule({
    match = {class = ".*"},
    suppress_event = "maximize",
})

hl.window_rule({
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
    },
    no_initial_focus = true,
})

for _, i in ipairs({1, 2, 3, 4, 9}) do
    hl.workspace_rule({
        workspace = tostring(i),
        persistent = true,
        monitor = "eDP-1",
    })
end

-- ── AUTOSTART ──────────────────────────────────────────────────────────

hl.on("hyprland.start", function()
    hl.exec_cmd("xfce4-power-manager-settings")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("waybar")

    -- Firefox preload on hidden workspace 9
    hl.exec_cmd(
        "hyprctl dispatch exec '[workspace 9 silent] firefox --new-instance --profile \"$HOME/.mozilla/firefox/nosoyc8p.default-release\" --new-window about:blank'"
    )

    -- Rofi image cache
    hl.exec_cmd(
        'cp "$HOME/.config/rofi/image.png" /dev/shm/rofi_image.png'
    )

    -- Optional scripts
    -- hl.exec_cmd("$HOME/.config/hypr/scripts/waybar_watcher.sh")
    -- hl.exec_cmd("$HOME/.config/eww/scripts/audio/audio_visualizer.py")
    -- hl.exec_cmd("cava -p $HOME/.config/cava/config")
end)
