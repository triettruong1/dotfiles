-- ─────────────────────────────────────────────────────────────
--  Hyprland — minimal, black/white/grey with a light-orange accent
--  Keybinds mirror the Aerospace setup from this repo (alt + hjkl).
--
--  Hyprland 0.56+ uses this Lua config format; hyprland.conf is no
--  longer read at all.  Wiki: https://wiki.hypr.land/Configuring/Start/
-- ─────────────────────────────────────────────────────────────

------------------
---- MONITORS ----
------------------

-- scale 1, not "auto": auto picks 1.5 on this 1920x1080 panel, which renders
-- everything ~50% larger than the scale-1 GNOME was using (see ~/.config/monitors.xml).
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
})


---------------------
---- MY PROGRAMS ----
---------------------

local terminal = "kitty"
local menu     = "wofi --show drun"
local browser  = "google-chrome-stable"


-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    -- the Fedora/GNOME dark wallpaper, same one GNOME was using
    hl.exec_cmd("swaybg -i /usr/share/backgrounds/gnome/drool-d.svg -m fill")
    hl.exec_cmd("mako")
    hl.exec_cmd("/usr/libexec/mate-polkit/polkit-mate-authentication-agent-1")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("wl-paste --watch cliphist store")
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("MOZ_ENABLE_WAYLAND", "1")


-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Palette: bg #0E0E0E · fg #EDEDED · muted #9A9A9A · accent #E8A15D
hl.config({
    general = {
        gaps_in  = 4,
        gaps_out = 8,

        border_size = 2,

        col = {
            -- active: light orange → warm grey gradient. inactive: near-black.
            active_border   = { colors = { "rgba(E8A15DFF)", "rgba(C98A4CFF)" }, angle = 45 },
            inactive_border = "rgba(2A2A2AFF)",
        },

        resize_on_border = true,
        allow_tearing    = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 8,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 0.94,

        shadow = {
            enabled      = true,
            range        = 12,
            render_power = 2,
            color        = 0x55000000, -- 0xAARRGGBB
        },

        blur = {
            enabled = true,
            size    = 6,
            passes  = 2,
        },
    },

    animations = {
        enabled = true,
    },
})

hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("linear",       { type = "bezier", points = { { 0, 0 },    { 1, 1 } } })
hl.curve("quick",        { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })

hl.animation({ leaf = "global",     enabled = true, speed = 8,    bezier = "easeOutQuint" })
hl.animation({ leaf = "border",     enabled = true, speed = 6,    bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",    enabled = true, speed = 4.5,  bezier = "easeOutQuint", style = "popin 92%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3,    bezier = "linear",       style = "popin 92%" })
hl.animation({ leaf = "fade",       enabled = true, speed = 3,    bezier = "quick" })
hl.animation({ leaf = "layers",     enabled = true, speed = 3.5,  bezier = "easeOutQuint" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4,    bezier = "easeOutQuint", style = "slide" })

hl.config({
    dwindle = {
        preserve_split = true,
    },
})

hl.config({
    master = {
        new_status = "master",
    },
})


----------------
----  MISC  ----
----------------

hl.config({
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
    },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout    = "us",
        follow_mouse = 1,
        sensitivity  = 0,

        touchpad = {
            natural_scroll = true,
        },
    },
})

hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})


---------------------
---- KEYBINDINGS ----
---------------------

-- ALT as the modifier, matching the Aerospace muscle memory.
local mod = "ALT"

-- Launchers
hl.bind(mod .. " + Return",    hl.dsp.exec_cmd(terminal))
hl.bind(mod .. " + space",     hl.dsp.exec_cmd(menu))
hl.bind(mod .. " + B",         hl.dsp.exec_cmd(browser))
hl.bind(mod .. " + SHIFT + Q", hl.dsp.window.close())
hl.bind(mod .. " + SHIFT + E", hl.dsp.exit())
hl.bind(mod .. " + V",         hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + SHIFT + F", hl.dsp.window.fullscreen({ action = "toggle", mode = "fullscreen" }))
hl.bind(mod .. " + P",         hl.dsp.window.pseudo())
-- T, not J: J is focus-down in the vim scheme below.
hl.bind(mod .. " + T",         hl.dsp.layout("togglesplit"))

-- Focus — vim keys
hl.bind(mod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + J", hl.dsp.focus({ direction = "down" }))

-- Move window — alt + shift + hjkl
hl.bind(mod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))
hl.bind(mod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))

-- Resize — alt + ctrl + hjkl
hl.bind(mod .. " + CTRL + H", hl.dsp.window.resize({ x = -40, y = 0,   relative = true }))
hl.bind(mod .. " + CTRL + L", hl.dsp.window.resize({ x = 40,  y = 0,   relative = true }))
hl.bind(mod .. " + CTRL + K", hl.dsp.window.resize({ x = 0,   y = -40, relative = true }))
hl.bind(mod .. " + CTRL + J", hl.dsp.window.resize({ x = 0,   y = 40,  relative = true }))

-- Workspaces 1-9, and move-window-to-workspace
for i = 1, 9 do
    hl.bind(mod .. " + " .. i,             hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. i,     hl.dsp.window.move({ workspace = i }))
end

-- Previous workspace (alt+tab, like Aerospace)
hl.bind(mod .. " + Tab", hl.dsp.focus({ workspace = "previous" }))

-- Scratchpad
hl.bind(mod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through workspaces
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Mouse drag / resize
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Screenshots
hl.bind("Print",         hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("grim - | wl-copy"))

-- Clipboard history
hl.bind(mod .. " + C", hl.dsp.exec_cmd("cliphist list | wofi --dmenu | cliphist decode | wl-copy"))

-- Lock (SHIFT+L is move-window-right, so lock lives on SHIFT+X)
hl.bind(mod .. " + SHIFT + X", hl.dsp.exec_cmd("swaylock -f -c 000000"))

-- Media / hardware keys
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1.4 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),        { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),       { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl s 5%+"),                              { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 5%-"),                              { locked = true, repeating = true })

hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

hl.window_rule({
    name  = "float-pavucontrol",
    match = { class = "^(pavucontrol)$" },
    float = true,
})

hl.window_rule({
    name  = "float-nm-connection-editor",
    match = { class = "^(nm-connection-editor)$" },
    float = true,
})

hl.window_rule({
    name  = "float-pip",
    match = { title = "^(Picture-in-Picture)$" },
    float = true,
})
