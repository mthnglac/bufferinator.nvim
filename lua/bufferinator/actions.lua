--- Bufferinator buffer actions
-- @module bufferinator.actions

local M = {}

local function notify(message, level)
  vim.notify(message, level or vim.log.levels.INFO, { title = "bufferinator" })
end

--- Whether closing the buffer would lose work. Terminals and plugin windows can be "modified" too, but there
-- is nothing to save in them.
local function is_unsaved(buf)
  return vim.bo[buf].modified and vim.tbl_contains({ "", "acwrite" }, vim.bo[buf].buftype)
end

local function name_of(buf)
  local name = vim.api.nvim_buf_get_name(buf)
  return name == "" and "[No Name]" or vim.fn.fnamemodify(name, ":t")
end

--- Closes the loaded buffers that `matches` returns true for. Buffers with unsaved changes stay open.
local function close(matches, message)
  local kept = {}
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    -- Closing one buffer can take others with it, so each has to be checked again.
    if vim.api.nvim_buf_is_valid(buf) and vim.api.nvim_buf_is_loaded(buf) and matches(buf) then
      if is_unsaved(buf) then
        table.insert(kept, name_of(buf))
      else
        vim.api.nvim_buf_delete(buf, { force = true })
      end
    end
  end
  if #kept > 0 then
    notify("Not saved, so still open: " .. table.concat(kept, ", "), vim.log.levels.WARN)
  else
    notify(message)
  end
end

--- Close all buffers that no window shows, in any tab page.
function M.close_hidden_buffers()
  close(function(buf)
    return #vim.fn.win_findbuf(buf) == 0
  end, "Hidden buffers closed")
end

--- Close all buffers except the current one.
function M.close_other_buffers()
  local current_buf = vim.api.nvim_get_current_buf()
  close(function(buf)
    return buf ~= current_buf
  end, "Other buffers closed")
end

--- Close all buffers, including the current one.
function M.close_all_buffers()
  close(function()
    return true
  end, "All buffers closed")
end

--- Close the current buffer.
function M.close_current_buffer()
  local buf = vim.api.nvim_get_current_buf()
  if is_unsaved(buf) then
    notify("Not saved, so still open: " .. name_of(buf), vim.log.levels.WARN)
    return
  end
  vim.cmd("bd")
  notify("Current buffer closed")
end

return M
