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

--- Sets the key that opens the menu, and the `:BufferinatorMenu` command. Call it once, from your config.
---
--- ```lua
--- require("bufferinator").setup({ keymap = "<leader>b" })
--- ```
---@param opts? bufferinator.Options what is left out keeps its default
---@see bufferinator.menu.open
function M.setup(opts)
	local options = vim.tbl_deep_extend("force", {}, default_opts, opts or {}) --[[@as table]]
	if not options.disable_keymaps then
		keymaps.setup_keymaps(options, menu.open)
	end
	commands.setup_commands()
end

return M
