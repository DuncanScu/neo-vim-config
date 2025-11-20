return {
  "neovim/nvim-lspconfig",
  config = function()
    local lspconfig = require("lspconfig")
    local capabilities = require("cmp_nvim_lsp").default_capabilities()
    
    local on_attach = function(client, bufnr)
      local opts = { buffer = bufnr, remap = false }
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
      vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
      vim.keymap.set("n", "<D-.>", vim.lsp.buf.code_action, opts)
      vim.keymap.set("n", "rn", vim.lsp.buf.rename, opts)
      
      -- Enable inlay hints if supported
      if client.server_capabilities.inlayHintProvider then
        vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
      end
    end
    
    -- TypeScript LSP
    lspconfig.ts_ls.setup({
      capabilities = capabilities,
      on_attach = on_attach,
    })
    
    -- Java LSP
    lspconfig.jdtls.setup({
      capabilities = capabilities,
      on_attach = on_attach,
    })
    
    -- Python LSP
    lspconfig.pyright.setup({
      capabilities = capabilities,
      on_attach = on_attach,
    })
  end,
}
