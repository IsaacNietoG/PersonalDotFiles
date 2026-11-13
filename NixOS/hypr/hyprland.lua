hl.monitor({
    output = "HDMI-A-1",
    mode = "preferred",
    position = "auto-up",
    scale = 0.9,
})

hl.monitor({
    output = "",
    mode = "highres",
    position = "auto",
    scale = "auto",
})

local terminal = "alacritty"
local menu = "~/.config/rofi/launchers/type-1/launcher.sh"

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpaper")
end)

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
end)

hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
end)

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
