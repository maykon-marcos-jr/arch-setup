-------------------------
------ MY PROGRAMS ------
-------------------------

-- Set programs that you use
terminal = "ghostty"
-- The file managers is yazi, run on the terminal
fileManager = terminal .. " -e yazi"
menu = "wofi"
browser = "firefox  --ProfileManager"
browser = "firefox -P Lax"

-- unmapping F11
-- bind = , F11, exec, true
hl.bind("F11", hl.dsp.no_op())
-- disable the Insert key to prevent accidental presses, as it is not used for anything else
-- bind( = , INSERT, exec, true
hl.bind("INSERT", hl.dsp.no_op())

-------------------------
------ KEYBINDINGS ------
-------------------------

-- See https://wiki.hypr.land/Configuring/Keywords/
local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/configuring/core/binds/ for more

local function close_or_shutdown()
    local windows = hl.get_windows()

    if #windows == 0 then
        hl.dispatch(hl.dsp.exec_cmd(
            "zenity --question --text='Shut Down?' && systemctl poweroff"
        ))
        return
    end

    hl.dispatch(hl.dsp.window.close())
end

-- hl.bind("ALT + F4", hl.dsp.exec_cmd("bash ~/.config/hypr/conf/scripts/quit.sh"))
hl.bind("ALT + F4", close_or_shutdown)
-- Lock screen
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd("hyprctl switchxkblayout current next"))
-- Launchers
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("pkill " .. menu .. " || " .. menu .. " &"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("gtk-launch calendar-notion"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("discord"))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd("gmail-tray"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("gtk-launch notion"))
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd("obsidian"))
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("swaync-client -t -sw"))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("code"))
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd("pkill wl-kbptr || wl-kbptr -o modes=tile,split &"))
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd("pkill wl-kbptr || wl-kbptr &"))
hl.bind("ALT + W", hl.dsp.exec_cmd("zapfast"))
-- Toggle fullscreen
hl.bind(mainMod .. " + F11", hl.dsp.window.fullscreen({
    mode = "fullscreen",
    action = "toggle"
}))
hl.bind(mainMod .. " + HOME", hl.dsp.window.fullscreen({
    mode = "fullscreen",
    action = "toggle"
}))
-- Toggle waybar
hl.bind(mainMod .. " + SHIFT + HOME", hl.dsp.exec_cmd("pkill -HUP -f waybar_peek"))
hl.bind(mainMod .. " + SHIFT + F11", hl.dsp.exec_cmd("pkill -HUP -f waybar_peek"))


-- adding alt+tab functionality
hl.bind("ALT + Tab", hl.dsp.window.cycle_next())
-- Toggle split/stacking layout with mainMod + X
-- hl.bind(mainMod .. " + X", hl.dsp.exec_cmd("layoutmsg, togglesplit"))
-- Maximize with mainMod + M
hl.bind(mainMod .. " + M", hl.dsp.window.fullscreen({
    mode = "maximized",
    action = "toggle"
}))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + Left", hl.dsp.focus({direction = "l"}))
hl.bind(mainMod .. " + Right", hl.dsp.focus({direction = "r"}))
hl.bind(mainMod .. " + Up", hl.dsp.focus({direction = "u"}))
hl.bind(mainMod .. " + Down", hl.dsp.focus({direction = "d"}))

-- move windows with mainMod + SHIFT + arrow keys
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.move({ direction = "d" }))

-- Switch workspaces with mainMod + S/W
hl.bind(mainMod .. " + W", hl.dsp.focus({workspace = "r-1"}))
hl.bind(mainMod .. " + S", hl.dsp.focus({workspace = "r+1"}))

-- Move focused window to different workspace with mainMod + SHIFT + S/W
hl.bind(mainMod .. " + SHIFT + Page_up", hl.dsp.window.move({ workspace = "r-1" }))
hl.bind(mainMod .. " + SHIFT + Page_down", hl.dsp.window.move({ workspace = "r+1" }))

-- Set repeatable hl.bind(s for resizing the active window.
hl.bind(mainMod .. " + SHIFT + ALT + right", hl.dsp.window.resize({ x = "+5", y = "0", relative = true }), {repeating = true})
hl.bind(mainMod .. " + SHIFT + ALT + left", hl.dsp.window.resize({ x = "-5", y = "0", relative = true }), {repeating = true})
hl.bind(mainMod .. " + SHIFT + ALT + down", hl.dsp.window.resize({ x = "0", y = "+5", relative = true }), {repeating = true})
hl.bind(mainMod .. " + SHIFT + ALT + up", hl.dsp.window.resize({ x = "0", y = "-5", relative = true }), {repeating = true})

hl.bind(mainMod .. "+ F1", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), {locked = true, repeating = true})
hl.bind(mainMod .. "+ F2", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), {locked = true, repeating = true})
hl.bind(mainMod .. "+ F3", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), {locked = true, repeating = true})
hl.bind(mainMod .. "+ F4", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), {locked = true, repeating = true})
hl.bind("F4", hl.dsp.exec_cmd("playerctl play-pause"), {locked = true})
hl.bind(mainMod .. "+ F5", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), {locked = true, repeating = true})
hl.bind(mainMod .. "+ F6", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), {locked = true, repeating = true})

-- printscreen to take a screenshot of the entire screen
hl.bind(mainMod .. "+ Print", hl.dsp.exec_cmd("hyprshot -m region -o ~/Pictures"))


-- Multimedia keys for volume
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), {locked = true, repeating = true})
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), {locked = true, repeating = true})
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), {locked = true, repeating = true})
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), {locked = true, repeating = true})
-- Multimedia keys for brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), {locked = true, repeating = true})
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), {locked = true, repeating = true})
-- Multimedia keys for media playback
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), {locked = true})
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), {locked = true})
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), {locked = true})
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), {locked = true})

-- Cursor movement
-- pos=$(hyprctl cursorpos)
-- x=${pos%,*}
-- y=${pos#*, }
-- hyprctl dispatch movecursor "$x" "$((y + 10))"
local function move_cursor_by(dx, dy)
    local pos = hl.get_cursor_pos()
    if not pos then
        return
    end

    hl.dispatch(hl.dsp.cursor.move({
        x = pos.x + dx,
        y = pos.y + dy,
    }))
end
hl.bind(mainMod .. "+ ALT + down", function()  move_cursor_by(0, 10) end, { repeating = true })
hl.bind(mainMod .. "+ ALT + up", function()  move_cursor_by(0, -10) end, { repeating = true })
hl.bind(mainMod .. "+ ALT + right", function()  move_cursor_by(10, 0) end, { repeating = true })
hl.bind(mainMod .. "+ ALT + left", function()  move_cursor_by(-10, 0) end, { repeating = true })
-- faster movement
hl.bind(mainMod .. "+ CTRL + down", function()  move_cursor_by(0, 75) end, { repeating = true })
hl.bind(mainMod .. "+ CTRL + up", function()  move_cursor_by(0, -75) end, { repeating = true })
hl.bind(mainMod .. "+ CTRL + right", function()  move_cursor_by(75, 0) end, { repeating = true })
hl.bind(mainMod .. "+ CTRL + left", function()  move_cursor_by(-75, 0) end, { repeating = true })

-- -- Scroll up and down
hl.bind(mainMod .. "+ Page_up", hl.dsp.exec_cmd("wlrctl pointer scroll -10 0"), {repeating = true})
hl.bind(mainMod .. "+ Page_down", hl.dsp.exec_cmd("wlrctl pointer scroll 10 0"), {repeating = true})

-- -- Scroll left and right
hl.bind(mainMod .. "+ SHIFT + w", hl.dsp.exec_cmd("wlrctl pointer scroll 0 -10"), {repeating = true})
hl.bind(mainMod .. "+ SHIFT + s", hl.dsp.exec_cmd("wlrctl pointer scroll 0 10"), {repeating = true})

-- Left button
hl.bind(mainMod .. "+ Return", hl.dsp.exec_cmd("wlrctl pointer click left"))
-- Right button
hl.bind(mainMod .. "+ KP_Enter", hl.dsp.exec_cmd("wlrctl pointer click right"))

-- ESC ESC goes into a "movement mode" submap, where it is possible to move the cursor with the arrow keys, and click with Return or KP_Enter. Pressing ESC again exits this mode.
hl.bind("CTRL + Escape", hl.dsp.submap("movement"))

hl.define_submap("movement", function()
    -- Set repeating binds for moving the cursor.
    hl.bind("s", function()  move_cursor_by(0, 10) end, { repeating = true })
    hl.bind("w", function()  move_cursor_by(0, -10) end, { repeating = true })
    hl.bind("d", function()  move_cursor_by(10, 0) end, { repeating = true })
    hl.bind("a", function()  move_cursor_by(-10, 0) end, { repeating = true })
    -- faster movement
    hl.bind("CTRL + s", function()  move_cursor_by(0, 100) end, { repeating = true })
    hl.bind("CTRL + w", function()  move_cursor_by(0, -100) end, { repeating = true })
    hl.bind("CTRL + d", function()  move_cursor_by(100, 0) end, { repeating = true })
    hl.bind("CTRL + a", function()  move_cursor_by(-100, 0) end, { repeating = true })

    -- Left button
    hl.bind("Return", hl.dsp.exec_cmd("wlrctl pointer click left"))
    -- Right button
    hl.bind("SHIFT + Return", hl.dsp.exec_cmd("wlrctl pointer click right"))

    -- Scrolling
    hl.bind("down", hl.dsp.exec_cmd("wlrctl pointer scroll 10 0"), {repeating = true})
    hl.bind("up", hl.dsp.exec_cmd("wlrctl pointer scroll -10 0"), {repeating = true})
    hl.bind("right", hl.dsp.exec_cmd("wlrctl pointer scroll 0 10"), {repeating = true})
    hl.bind("left", hl.dsp.exec_cmd("wlrctl pointer scroll 0 -10"), {repeating = true})
    -- Faster scrolling
    hl.bind("CTRL + down", hl.dsp.exec_cmd("wlrctl pointer scroll 100 0"), {repeating = true})
    hl.bind("CTRL + up", hl.dsp.exec_cmd("wlrctl pointer scroll -100 0"), {repeating = true})
    hl.bind("CTRL + right", hl.dsp.exec_cmd("wlrctl pointer scroll 0 100"), {repeating = true})
    hl.bind("CTRL + left", hl.dsp.exec_cmd("wlrctl pointer scroll 0 -100"), {repeating = true})

    -- Use `reset` to go back to the global submap
    hl.bind("Escape", hl.dsp.submap("reset"))

end)