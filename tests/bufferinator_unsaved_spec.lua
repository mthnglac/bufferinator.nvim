local actions = require("bufferinator.actions")

describe("Bufferinator and work in progress", function()
  local messages, original_notify

  --- A buffer in the current window; with unsaved changes if asked for.
  local function open(name, unsaved)
    vim.cmd.edit(vim.fn.tempname() .. "-" .. name)
    if unsaved then
      vim.api.nvim_buf_set_lines(0, 0, -1, false, { "work" })
    end
    return vim.api.nvim_get_current_buf()
  end

  before_each(function()
    vim.o.hidden, vim.o.swapfile = true, false
    vim.cmd("silent! tabonly | silent! only | silent! %bwipeout!")
    messages, original_notify = {}, vim.notify
    vim.notify = function(message)
      table.insert(messages, message)
    end
  end)

  after_each(function()
    vim.notify = original_notify
  end)

  for _, name in ipairs({ "close_hidden_buffers", "close_other_buffers", "close_all_buffers" }) do
    it(name .. " keeps buffers with unsaved changes and names them", function()
      local unsaved, saved = open("unsaved.txt", true), open("saved.txt")
      open("current.txt")
      actions[name]()
      assert.is_true(vim.api.nvim_buf_is_loaded(unsaved))
      assert.are.same({ "work" }, vim.api.nvim_buf_get_lines(unsaved, 0, -1, false))
      assert.is_false(vim.api.nvim_buf_is_loaded(saved))
      assert.truthy(messages[1]:find("unsaved.txt", 1, true))
    end)
  end

  it("keeps the current buffer when it has unsaved changes, without an error", function()
    local unsaved = open("unsaved.txt", true)
    actions.close_current_buffer()
    assert.is_true(vim.api.nvim_buf_is_loaded(unsaved))
    assert.truthy(messages[1]:find("unsaved.txt", 1, true))
  end)

  it("does not count a buffer in another tab as hidden", function()
    local other_tab = open("other_tab.txt")
    vim.cmd.tabnew()
    open("current.txt")
    actions.close_hidden_buffers()
    assert.is_true(vim.api.nvim_buf_is_loaded(other_tab))
  end)

  it("gives the menu a name for tablines and statuslines", function()
    require("bufferinator.menu").open()
    assert.are.equal("menu", vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":t"))
    vim.cmd.close()
  end)
end)
