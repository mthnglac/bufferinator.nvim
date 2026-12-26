local menu = require("bufferinator.menu")

local M = {}

--- Defines `:BufferinatorMenu`.
function M.setup_commands()
  vim.api.nvim_create_user_command("BufferinatorMenu", function()
    menu.open()
  end, { desc = "Open Bufferinator menu" })
end

return M
