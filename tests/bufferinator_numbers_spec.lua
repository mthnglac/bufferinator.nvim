local menu = require("bufferinator.menu")

--- Which of three saved files are still open after a key in the menu: one that no window shows, one in a split
--- and the current one.
local function left_after(key)
  vim.cmd("silent! tabonly | silent! only | silent! %bwipeout!")
  local dir = vim.fn.tempname()
  local bufs = {}
  for _, name in ipairs({ "hidden", "split", "current" }) do
    vim.cmd.edit(dir .. "-" .. name)
    bufs[name] = vim.api.nvim_get_current_buf()
    if name == "split" then
      vim.cmd.split()
    end
  end
  menu.open()
  vim.api.nvim_feedkeys(vim.keycode(key), "mx", false)
  local left = {}
  for _, name in ipairs({ "hidden", "split", "current" }) do
    if vim.api.nvim_buf_is_loaded(bufs[name]) then
      table.insert(left, name)
    end
  end
  return table.concat(left, " ")
end

describe("Bufferinator menu keys", function()
  local original_notify

  before_each(function()
    vim.o.hidden, vim.o.swapfile = true, false
    original_notify = vim.notify
    vim.notify = function() end
  end)

  after_each(function()
    vim.notify = original_notify
  end)

  for key, expected in pairs({
    ["1"] = "hidden split current",
    ["2"] = "split current",
    ["3"] = "hidden split",
    ["4"] = "current",
    ["5"] = "",
    ["q"] = "hidden split current",
    ["<Esc>"] = "hidden split current",
    ["<C-c>"] = "hidden split current",
  }) do
    it(("%s leaves: %s"):format(key, expected == "" and "nothing" or expected), function()
      assert.are.equal(expected, left_after(key))
      for _, win in ipairs(vim.api.nvim_list_wins()) do
        assert.are.equal("", vim.api.nvim_win_get_config(win).relative, "the menu is still open")
      end
    end)
  end
end)
