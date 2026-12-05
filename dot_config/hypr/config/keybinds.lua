local mainMod  = "SUPER"
local terminal = "footclient"
local menu     = "${HOME}/.local/bin/wmenu-run-color"
local wmenu    = "${HOME}/.local/bin/wmenu-color"

hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(menu))

hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exit())
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + E", 
    hl.dsp.window.fullscreen({
        mode = "maximized",
        action = "toggle",
    })
)
hl.bind(mainMod .. " + SHIFT + E",
    hl.dsp.window.fullscreen({
        mode = "fullscreen",
        action = "toggle",
    })
)
--
hl.bind(mainMod .. " + CONTROL + SPACE", hl.dsp.exec_cmd("fcitx5-remote -t"))

-- 焦点切换
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + H",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J",  hl.dsp.focus({ direction = "down" }))


-- 移动窗口
hl.bind(mainMod .. " + SHIFT + left",
    hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right",
    hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up",
    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down",
    hl.dsp.window.move({ direction = "down" }))

hl.bind(mainMod .. " + SHIFT + H",
    hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + L",
    hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + K",
    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + J",
    hl.dsp.window.move({ direction = "down" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- 工作区切换
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end


-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))
-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- To switch between windows in a floating workspace:
hl.bind("SUPER + Tab", function()
    -- Change focus to another window
    hl.dispatch(hl.dsp.window.cycle_next())
    -- Bring it to the top
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end)
--
hl.bind(mainMod .. " + Y", hl.dsp.exec_cmd("${HOME}/.local/bin/shoot"))
hl.bind(mainMod .. " + SHIFT + Y", hl.dsp.exec_cmd("${HOME}/.local/bin/shoot --geo"))
hl.bind(mainMod .. " + CONTROL + Y", hl.dsp.exec_cmd("${HOME}/.local/bin/shoot --all"))
--
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("${HOME}/.local/bin/clip"))
hl.bind(mainMod .. " + CONTROL + C", hl.dsp.exec_cmd("${HOME}/.local/bin/clip --wipe"))
--
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("${HOME}/.local/bin/address"))
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.exec_cmd("${HOME}/.local/bin/address --record"))
hl.bind(mainMod .. " + CONTROL + A", hl.dsp.exec_cmd("${HOME}/.local/bin/address --multi"))
--
hl.bind(mainMod .. " + CONTROL + SPACE", hl.dsp.exec_cmd("${HOME}/.local/bin/lsmus"))
hl.bind(mainMod .. " + CONTROL + P", hl.dsp.exec_cmd("mpc prev"))
hl.bind(mainMod .. " + CONTROL + N", hl.dsp.exec_cmd("mpc next"))
--
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("dunstctl history-pop"))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("dunstctl close"))
hl.bind(mainMod .. " + SHIFT + CONTROL + N", hl.dsp.exec_cmd("dunstctl close-all"))
--
hl.bind(mainMod .. " + CONTROL + S", hl.dsp.exec_cmd("${HOME}/.local/bin/wsk"))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("pgrep gammastep && killall gammastep || gammastep -O 5000"))
--
hl.bind(mainMod .. " + Minus", hl.dsp.exec_cmd("${HOME}/.local/bin/audio sink --minus10"))
hl.bind(mainMod .. " + Equal", hl.dsp.exec_cmd("${HOME}/.local/bin/audio sink --plus10"))
hl.bind(mainMod .. " + SHIFT + Minus", hl.dsp.exec_cmd("${HOME}/.local/bin/audio sink --minus"))
hl.bind(mainMod .. " + SHIFT + Equal", hl.dsp.exec_cmd("${HOME}/.local/bin/audio sink --plus"))
hl.bind(mainMod .. " + Backspace", hl.dsp.exec_cmd("${HOME}/.local/bin/audio sink --mute"))

hl.bind(mainMod .. " + CONTROL + Minus", hl.dsp.exec_cmd("${HOME}/.local/bin/audio source --minus10"))
hl.bind(mainMod .. " + CONTROL + Equal", hl.dsp.exec_cmd("${HOME}/.local/bin/audio source --plus10"))
hl.bind(mainMod .. " + CONTROL + SHIFT + Minus", hl.dsp.exec_cmd("${HOME}/.local/bin/audio source --minus"))
hl.bind(mainMod .. " + CONTROL + SHIFT + Equal", hl.dsp.exec_cmd("${HOME}/.local/bin/audio source --plus"))
hl.bind(mainMod .. " + CONTROL + Backspace", hl.dsp.exec_cmd("${HOME}/.local/bin/audio source --mute"))
hl.bind(mainMod .. " + Bracketleft", hl.dsp.exec_cmd("${HOME}/.local/bin/bright --minus10"))
hl.bind(mainMod .. " + Bracketright", hl.dsp.exec_cmd("${HOME}/.local/bin/bright --plus10"))
hl.bind(mainMod .. " + SHIFT + Bracketleft", hl.dsp.exec_cmd("${HOME}/.local/bin/bright --minus"))
hl.bind(mainMod .. " + SHIFT + Bracketright", hl.dsp.exec_cmd("${HOME}/.local/bin/bright --plus"))
hl.bind(mainMod .. " + SHIFT + Bracketleft", hl.dsp.exec_cmd("${HOME}/.local/bin/bright --minus"))
