return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = { "typescript", "javascript", "tsx", "json", "html", "css", "java" },
      auto_install = true,
      highlight = { enable = true },
      indent = { enable = true },
    })
  end,
}
