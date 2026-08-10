return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",

  config = function()
    local ts = require("nvim-treesitter")

    ts.setup({
      install_dir = vim.fn.stdpath("data") .. "/site",
      auto_install = true,
      prefer_git = false, -- use prebuilt parsers when available
    })

    -- Install your preferred languages
    ts.install({
      "lua",
      "vim",
      "vimdoc",
      "bash",
      "javascript",
      "typescript",
      "json",
      "html",
      "css",
      "rust",
      "python",
    }):wait(300000)

    -- Safely enable Tree-sitter only when a parser exists
    vim.api.nvim_create_autocmd("FileType", {
      callback = function(ev)
        local ft = ev.match
        local lang = vim.treesitter.language.get_lang(ft)
        if not lang then
          return -- no parser for this filetype
        end

        -- Check if parser exists (binary or installed)
        local ok = pcall(vim.treesitter.language.add(lang, { force = false }))
        if not ok then
          return -- parser not installed or unsupported
        end

        -- Start Tree-sitter highlighting safely
        pcall(vim.treesitter.start, ev.buf, lang)
      end,
    })
  end,
}
