-- return {
--   "akinsho/bufferline.nvim",
--   dependencies = { "nvim-tree/nvim-web-devicons" },
--   version = "*",
--   opts = {
--     options = {
--       mode = "tabs",
--     },
--   },
-- }
--
--
--

return {
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        mode = "buffers",            -- show buffers (default)
        numbers = "none",            -- or "ordinal" / "buffer_id"
        diagnostics = "nvim_lsp",    -- show LSP counts
        separator_style = "slant",   -- "slant" | "padded_slant" | "thick" | "thin"
        show_buffer_close_icons = false,
        always_show_bufferline = true,
      },
    },
  },
}

