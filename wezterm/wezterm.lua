local wezterm = require 'wezterm'
config.keys = require("keybinds").keys
config.key_tables = require("keybinds").key_tables

local config = {}

if wezterm.config_builder then
  config = wezterm.config_builder()
end

config.automatically_reload_config = true

config.use_ime = true

-- カラースキームの設定
config.color_scheme = 'Tokyo Night'

--背景透過
config.window_background_opacity = 0.75

-- 背景をぼかす
config.macos_window_background_blur = 20

--フォント設定
config.font = wezterm.font("Ricty Diminished", {weight="Regular", stretch="Normal", style="Normal"})

-- フォントサイズの設定
config.font_size = 16

-- 日本語入力でIMEを使用できるようにする
config.use_ime = true

-- ショートカットキー設定
local act = wezterm.action

-- タイトルバーを非表示
config.window_decorations = "RESIZE"
config.hide_tab_bar_if_only_one_tab = true

-- タブバーの透過
config.window_frame = {
  inactive_titlebar_bg = "none",
  active_titlebar_bg = "none",
}

-- タブバーを背景色に合わせる
config.window_background_gradient = {
  colors = { "#000000" },
}

-- タブ同士の境界線を非表示
config.colors = {
   tab_bar = {
     inactive_tab_edge = "none",
   },
 }

config.show_new_tab_button_in_tab_bar = false
config.show_close_tab_button_in_tabs = false


wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
   local background = "#5c6d74"
   local foreground = "#FFFFFF"
   local edge_background = "none"

   if tab.is_active then
     background = "#ae8b2d"
     foreground = "#FFFFFF"
   end
   local edge_foreground = background

   local title = "   " .. wezterm.truncate_right(tab.active_pane.title, max_width - 1) .. "   "

   return {
     { Background = { Color = background } },
     { Foreground = { Color = foreground } },
     { Text = title },
   }
 end)

config.keys = {
  -- Alt(Opt)+Shift+Fでフルスクリーン切り替え
  {
    key = 'f',
    mods = 'SHIFT|META',
    action = wezterm.action.ToggleFullScreen,
  },
  -- Ctrl+Shift+tで新しいタブを作成
  {
    key = 't',
    mods = 'SHIFT|CTRL',
    action = act.SpawnTab 'CurrentPaneDomain',
  },
  -- Ctrl+Shift+dで新しいペインを作成(画面を分割)
  {
    key = 'd',
    mods = 'SHIFT|CTRL',
    action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' },
  },
  -- return2回でタブ移動
  {
	  key = 'b',
	  mods = 'SHIFT|CTRL',
	  action = wezterm.action{ActivatePaneDirection="Down"}
  }
}

return config
