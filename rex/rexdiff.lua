-- "rexdiff install" wrote this file. To remove it, run "rexdiff uninstall".
--
-- These are your settings of rexdiff. For help, see the user guide:
-- https://github.com/rednafi/rexdiff/blob/master/.doc/user.md#12-change-the-settings
-- To change a setting, edit it, then run "rex config reload".
-- rexdiff does not change this file. The action is in rexdiff_toggle.lua.
local settings = {
  -- key = "shift+cmd+r", -- the key of the toggle, or false for none
  placement = "tab", -- split, zoomed, tab, or overlay
  -- direction = "right", -- of the split: right or down
  -- layout = "unified", -- or split
  file_list = "right",
  editor = "/opt/homebrew/bin/nvim +{line} {file}",
  -- diff_editor = "vimdiff {old} {new}", -- for E, if your editor has no diff mode
  editor_placement = "float", -- where e opens a terminal editor: right, down, or float
}

-- Focus the new tab when rexdiff opens in tab mode.
local orig_new_window = rex.session.new_window
rex.session.new_window = function(args)
  local res, err = orig_new_window(args)
  if err == nil and res and args and args.window_label == "rexdiff" then
    if res.window_id then
      rex.session.focus_window{ window_id = res.window_id }
    elseif res.block_ids and res.block_ids[1] then
      rex.session.focus_block{ block_id = res.block_ids[1] }
    end
  end
  return res, err
end

-- rexdiff_toggle.lua has the toggle action, and rexdiff writes it. If it
-- fails, the rest of Rex's config still loads, and the key shows why.
local ok, err = pcall(function() require("rexdiff_toggle")(settings) end)
if not ok then
  rex.action{ name = "rexdiff_toggle", title = "Toggle rexdiff",
    run = function() error("rexdiff: " .. tostring(err), 0) end }
  local key = type(settings) == "table" and settings.key
  if key == nil then key = "shift+cmd+r" end
  if key then rex.bind(key, "rexdiff_toggle") end
end
