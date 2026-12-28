-- Highlight when yanking (copying) text
-- Try it with `yap` in normal mode
-- See: `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('olawale-highlight-yank', { clear = true }),
  callback = function() vim.hl.hl_op() end,
})

vim.api.nvim_create_user_command('FormatDisable', function(args)
  if args.bang then
    vim.b.disable_autoformat = true -- FormatDisable! will disable formatting just for this buffer
  else
    vim.b.disable_autoformat = nil
    vim.g.disable_autoformat = true
  end
end, {
  desc = 'Disable autoformat-on-save',
  bang = true,
})

vim.api.nvim_create_user_command('FormatEnable', function(args)
  if args.bang then
    vim.b.disable_autoformat = nil
  else
    vim.b.disable_autoformat = nil
    vim.g.disable_autoformat = false
  end
end, { desc = 'Re-enable autoformat-on-save', bang = true })

vim.api.nvim_create_user_command('LinterInfo', function()
  local lint = require 'lint'
  local ft = vim.bo.filetype
  local linters = lint.linters_by_ft[ft] or {}

  if #linters > 0 then
    print('Linters for ' .. ft .. ': ' .. table.concat(linters, ', '))
  else
    print('No linters configured for ' .. ft)
  end
end, { desc = 'Show active linters for filetyp' })

-- Set local settings for terminal buffers
vim.api.nvim_create_autocmd('TermOpen', {
  group = vim.api.nvim_create_augroup('custom-term-open', {}),
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.scrolloff = 0

    vim.bo.filetype = 'terminal'
  end,
})
