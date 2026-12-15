local wezterm = require 'wezterm'
local config = {}

config.default_prog = { 'D:\\msys64\\msys2_shell.cmd', '-defterm', '-no-start', '-ucrt64' }
config.line_height = 1.0
config.use_resize_increments = true
--config.front_end = "Software" -- 如果无效或原本就是 WebGpu，请改为 "OpenGL"
config.window_padding = {
  left = 4,
  right = 4,
  top = 0,
  bottom = 0,
}

config.front_end = "WebGpu" -- 如果无效或原本就是 WebGpu，请改为 "OpenGL"
-- ==========================================
-- 3. 窗口透明度与视觉外观
-- ==========================================
config.color_scheme = 'Catppuccin Mocha' -- 护眼深色主题，对比度适合 TUI 工具
config.window_background_opacity = 0.85   -- 背景不透明度（0.0 全透明 ~ 1.0 不透明）
-- Windows 11 原生背景模糊效果：可选 'Acrylic'（毛玻璃）、'Mica'（云母）或 'Tabbed'
-- config.win32_system_backdrop = 'Acrylic'

-- ==========================================
-- 4. 自定义常用快捷键
-- ==========================================
config.keys = {
  {
    key = 'Enter',
    mods = 'SHIFT',
    action = wezterm.action.SendString('\n'), --('\x1b[13;2u'),
  },
  -- 分屏操作（更符合直觉的快捷键）
  {
    key = 'd',
    mods = 'CTRL|SHIFT',
    action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' }, -- 左右分屏
  },
  {
    key = 'e',
    mods = 'CTRL|SHIFT',
    action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' },   -- 上下分屏
  },
  -- 关闭当前分屏窗格（无需确认）
  {
    key = 'w',
    mods = 'CTRL|SHIFT',
    action = wezterm.action.CloseCurrentPane { confirm = false },
  },
  -- 使用 Alt + 方向键在分屏窗格之间切换焦点
  { key = 'LeftArrow',  mods = 'ALT', action = wezterm.action.ActivatePaneDirection 'Left' },
  { key = 'RightArrow', mods = 'ALT', action = wezterm.action.ActivatePaneDirection 'Right' },
  { key = 'UpArrow',    mods = 'ALT', action = wezterm.action.ActivatePaneDirection 'Up' },
  { key = 'DownArrow',  mods = 'ALT', action = wezterm.action.ActivatePaneDirection 'Down' },

  -- 快速切换全屏
  --{ key = 'F11', mods = 'NONE', action = wezterm.action.ToggleFullScreen },
    -- 复制 / 粘贴（Linux 终端经典组合）
  { key = "C", mods = "CTRL|SHIFT", action = wezterm.action.CopyTo("Clipboard") },
  { key = "V", mods = "CTRL|SHIFT", action = wezterm.action.PasteFrom("Clipboard") },

  -- 标签页：新建、关闭、切换
  { key = "T", mods = "CTRL|SHIFT", action = wezterm.action.SpawnTab("CurrentPaneDomain") },
  { key = "W", mods = "CTRL|SHIFT", action = wezterm.action.CloseCurrentPane({ confirm = true }) },
  { key = "Tab", mods = "CTRL", action = wezterm.action.ActivateTabRelative(1) },
  { key = "Tab", mods = "CTRL|SHIFT", action = wezterm.action.ActivateTabRelative(-1) },

  -- 查找与字体缩放
  { key = "F", mods = "CTRL|SHIFT", action = wezterm.action.Search("CurrentSelectionOrEmptyString") },
  { key = "+", mods = "CTRL|SHIFT", action = wezterm.action.IncreaseFontSize },
  { key = "-", mods = "CTRL", action = wezterm.action.DecreaseFontSize },
  { key = "0", mods = "CTRL", action = wezterm.action.ResetFontSize },
}

-- Alt + 1~9 切换到第 1~9 个标签页
for i = 1, 9 do
  table.insert(config.keys, {
    key = tostring(i),
    mods = "ALT",
    action = wezterm.action.ActivateTab(i - 1),
  })
end

return config

