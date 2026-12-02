# Translate Popup

Open Google Translate in a floating window from the Omarchy bar. Opening it again focuses the existing window and moves it to the current workspace, including a visible scratchpad or Quake console. The page opens with automatic source detection and Vietnamese as the target language. It uses the official Google Translate website. Text is sent to Google when you enter it there.

## Install

Requires Omarchy 4 with Hyprland Lua support, Google Chrome as the default browser, Bash, jq, flock and GNU timeout. Tested with Google Chrome on Omarchy 4.5.

```bash
omarchy plugin add https://github.com/tomydng/omarchy-translate-popup.git --enable
```

Click the translate icon in the bar.

## Optional keyboard shortcuts

Add these bindings to `~/.config/hypr/bindings.lua` if the shortcuts are available on your machine. Reload Hyprland afterward with `hyprctl reload`.

```lua
o.bind("SUPER + ALT + T", "Translate Popup", "bash ~/.config/omarchy/plugins/tomydng.translate-popup/launch")
o.bind("ESCAPE", "Close Translate Popup", function()
  local window = hl.get_active_window()
  if window and window.class == "chrome-translate.google.com__-Default" then
    hl.dispatch(hl.dsp.window.close())
  end
end, { non_consuming = true })
```

## Remove

```bash
omarchy plugin remove tomydng.translate-popup
```

If you added the optional bindings, remove them from your configuration and reload Hyprland.

MIT licensed. Google Translate is a service of Google.
