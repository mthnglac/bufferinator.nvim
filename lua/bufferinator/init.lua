--- bufferinator.nvim: close many buffers with one key and one number.

local menu = require("bufferinator.menu")
local keymaps = require("bufferinator.keymaps")
local commands = require("bufferinator.commands")

--- What `setup` takes. Everything is optional.
---@class bufferinator.Options
---@field keymap? string opens the menu, in normal mode (default: "<C-q>")
---@field disable_keymaps? boolean set no key, only the command (default: false)

local default_opts = {
	keymap = "<C-q>",
	disable_keymaps = false,
}

local M = {}

--- Sets the key that opens the menu, and defines `:BufferinatorMenu`. Call it once, from your config; without it
--- there is neither the key nor the command.
---
--- **Options**
--- - `keymap` = `"<C-q>"`: opens the menu, in normal mode.
--- - `disable_keymaps` = `false`: with `true` no key is set, only the command.
---
--- **The menu**
--- - `1` cancels, as do `q`, `<Esc>` and `<C-c>`
--- - `2` closes hidden buffers, those that no window shows
--- - `3` closes the current buffer
--- - `4` closes all buffers except the current one
--- - `5` closes all buffers
---
--- Buffers with unsaved changes always stay open, and a message names them.
---
--- ```lua
--- require("bufferinator").setup({ keymap = "<leader>b" })
---
--- -- or only the command, with a key of your own
--- require("bufferinator").setup({ disable_keymaps = true })
--- vim.keymap.set("n", "<leader>b", "<Cmd>BufferinatorMenu<CR>")
--- ```
---@param opts? bufferinator.Options
---@see bufferinator.actions for the same without the menu
function M.setup(opts)
	local options = vim.tbl_deep_extend("force", {}, default_opts, opts or {}) --[[@as table]]
	if not options.disable_keymaps then
		keymaps.setup_keymaps(options, menu.open)
	end
	commands.setup_commands()
end

return M
