-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

require("noice").setup({
    lsp = {
    signature = {
      auto_open = {
        enabled = false,
      },
    },
  },
})
