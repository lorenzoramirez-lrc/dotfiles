vim.deprecate = function() end
require("lorenzo")


local autosave = vim.api.nvim_create_augroup("AutoSave", {
  clear = true,
})

vim.api.nvim_create_autocmd({
  "InsertLeave",
  "BufLeave",
  "FocusLost",
}, {
  group = autosave,
  pattern = "*",
  callback = function(event)
    local buf = event.buf

    if not vim.api.nvim_buf_is_valid(buf)
      or not vim.api.nvim_buf_is_loaded(buf)
    then
      return
    end

    local bo = vim.bo[buf]

    if not bo.modifiable
      or bo.readonly
      or not bo.modified
      or bo.buftype ~= ""
      or vim.api.nvim_buf_get_name(buf) == ""
    then
      return
    end

    vim.api.nvim_buf_call(buf, function()
      local ok, err = pcall(vim.cmd, "silent update")

      if not ok then
        vim.notify(
          "AutoSave: " .. tostring(err),
          vim.log.levels.WARN
        )
      end
    end)
  end,
})
