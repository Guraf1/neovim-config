-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`

-- Create a jdtls LSP autocmd for Java files (moved from autocmd.lua)
local jdtls_group = vim.api.nvim_create_augroup("jdtls_lsp", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  pattern = "java",
  group = jdtls_group,
  callback = function()
    require("config.jdtls").setup_jdtls()
  end,
})

-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
