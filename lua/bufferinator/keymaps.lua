local M = {}

--- Sets the key that opens the menu.
---@param opts table options with the defaults filled in
---@param menu_open_fn fun()
function M.setup_keymaps(opts, menu_open_fn)
  local key = opts.keymap or "<C-q>"
  vim.keymap.set("n", key, menu_open_fn, {
    noremap = true,
    silent = true,
    desc = "Open Bufferinator menu",
  })
end

return M
