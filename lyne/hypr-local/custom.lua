-- Personal overrides carried over from the illogical-impulse setup (2026-11-24).
-- Loaded by hyprland.lua via local/*.lua; not tracked by git.

hl.on("hyprland.start", function ()
    hl.exec_cmd("$HOME/.config/hypr/local/scripts/bt-audio-switch.sh")
    hl.exec_cmd("$HOME/.config/hypr/local/scripts/dual-wallpaper.sh")
end)



-- Keep blur off for media/heavy windows
hl.window_rule({ match = { class = "^(discord|vesktop|Spotify|mpv|vlc|gamescope)$" }, no_blur = true })

-- Slight transparency for editor windows
hl.window_rule({ match = { class = "^(code|Code|zed|Zed|dev\\.zed\\.Zed)$" }, opacity = "0.96 0.92" })

-- EasyEffects in service mode (it was started by the old shell's autostart)
hl.on("hyprland.start", function ()
    hl.exec_cmd("easyeffects --hide-window --service-mode")
end)

-- Screen recording (wf-recorder; saved in ~/Videos). Press again to stop.
hl.bind("SUPER + SHIFT + R", hl.dsp.exec_cmd("$HOME/.config/hypr/local/scripts/record.sh"), { locked = true, description = "Record region" })
hl.bind("CTRL + ALT + R", hl.dsp.exec_cmd("$HOME/.config/hypr/local/scripts/record.sh --fullscreen"), { locked = true, description = "Record screen" })
hl.bind("SUPER + SHIFT + ALT + R", hl.dsp.exec_cmd("$HOME/.config/hypr/local/scripts/record.sh --fullscreen --sound"), { locked = true, description = "Record screen with sound" })


