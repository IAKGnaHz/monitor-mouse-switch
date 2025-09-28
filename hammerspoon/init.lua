-- Hammerspoon configuration for monitor-mouse-switch.
-- Default shortcut: ctrl + alt + cmd + m

local hotkeyMods = {"ctrl", "alt", "cmd"}
local hotkeyKey = "m"

local binaryCandidates = {
  hs.configdir .. "/toggle-mouse",
  hs.configdir .. "/bin/toggle-mouse",
  hs.configdir .. "/monitor-mouse-switch/toggle-mouse",
  os.getenv("HOME") .. "/monitor_mouse_switch/toggle-mouse",
  os.getenv("HOME") .. "/monitor-mouse-switch/toggle-mouse",
}

local function findBinary()
  for _, candidate in ipairs(binaryCandidates) do
    if candidate and hs.fs.attributes(candidate, "mode") then
      return candidate
    end
  end
  return nil
end

local function runToggle()
  local binary = findBinary()
  if not binary then
    hs.alert.show("toggle-mouse 未找到，请检查配置路径")
    return
  end

  hs.task.new(binary, function(exitCode)
    if exitCode ~= 0 then
      hs.alert.show("toggle-mouse 执行失败，代码 " .. tostring(exitCode))
    end
  end):start()
end

hs.hotkey.bind(hotkeyMods, hotkeyKey, runToggle)
hs.alert.show("鼠标切换快捷键已就绪 (⌃⌥⌘M)")
