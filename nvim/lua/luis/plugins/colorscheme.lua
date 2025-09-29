-- return {
--   'ellisonleao/gruvbox.nvim',
--   config = function()
--      -- Load the colorscheme here
--      vim.o.termguicolors = true
--      vim.cmd([[colorscheme gruvbox]])
--      end,
--
--
--   }
--

-- return {
--   "folke/tokyonight.nvim",
--   lazy = false,
--   priority = 1000,
--   opts = {},
--
--   config = function ()
--     vim.o.termguicolors = true
--     vim.cmd([[colorscheme tokyonight-storm]])
--   end,
-- }
--
--


--New gruvbox configuration
-- ~/.config/nvim/lua/plugins/colors.lua
-- return {
--   { "ellisonleao/gruvbox.nvim", priority = 1000, opts = {
--       contrast = "hard",            -- "hard" | "soft" | ""
--       transparent_mode = false,
--       terminal_colors = true,
--     },
--     config = function(_, opts)
--       require("gruvbox").setup(opts)
--       vim.o.termguicolors = true
--       vim.o.background = "dark" -- or "light"
--       vim.cmd("colorscheme gruvbox")
--     end
--   },
-- }




-- --kanagawa theme
-- return{
--
-- -- Default options:
-- require('kanagawa').setup({
--     compile = false,             -- enable compiling the colorscheme
--     undercurl = true,            -- enable undercurls
--     commentStyle = { italic = true },
--     functionStyle = {},
--     keywordStyle = { italic = true},
--     statementStyle = { bold = true },
--     typeStyle = {},
--     transparent = false,         -- do not set background color
--     dimInactive = false,         -- dim inactive window `:h hl-NormalNC`
--     terminalColors = true,       -- define vim.g.terminal_color_{0,17}
--     colors = {                   -- add/modify theme and palette colors
--         palette = {},
--         theme = { wave = {}, lotus = {}, dragon = {}, all = {} },
--     },
--     overrides = function(colors) -- add/modify highlights
--         return {}
--     end,
--     theme = "wave",              -- Load "wave" theme
--     background = {               -- map the value of 'background' option to a theme
--         dark = "wave",           -- try "dragon" !
--         light = "lotus"
--     },
-- })
--
-- -- setup must be called before loading
-- vim.cmd("colorscheme kanagawa")
-- }


--kanagawa theme
-- return {
--   "thesimonho/kanagawa-paper.nvim",
--   lazy = false,
--   priority = 1000,
--   opts = {},
-- }
--


-- kanagawa-paperworking
--
-- return {
--   "thesimonho/kanagawa-paper.nvim",
--     lazy = false,
--     priority = 1000,
--     opts = {},
--   config = function()
--    -- Load the colorscheme here
--      vim.o.termguicolors = true
--      vim.cmd([[colorscheme kanagawa-paper]])
--      end,
--
--   }
--
--
--
-- return {
--   "thesimonho/kanagawa-paper.nvim",
--   config = function()
--      -- Load the colorscheme here
--       --
--      lazy = false,
--      priority = 1000,
--      opts = {},
--      vim.o.termguicolors = true
--      vim.cmd([[colorscheme gruvbox]])
--      end,
--
--
--   }

--
-- -- Using Lazy
-- return {
--   "navarasu/onedark.nvim",
--   priority = 1000, -- make sure to load this before all the other start plugins
--   config = function()
--     require('onedark').setup {
--       style = 'warmer'
--     }
--     -- Enable theme
--     require('onedark').load()
--   end
-- }
--
--
--
--
-- require('lualine').setup {
--   options = {
--     -- ... your lualine config
--     theme = 'nord'
--     -- ... your lualine config
--   }
-- }
-- i like it
-- return {
--   'rebelot/kanagawa.nvim',
--     priority = 1000,
--     opts = {},
--   config = function()
--    -- Load the colorscheme here
--      vim.o.termguicolors = true
--      vim.cmd([[colorscheme kanagawa-dragon]])
--      end,
--
--   }
--
--
    
--
--
return {
  {
    "luisiacc/gruvbox-baby",
    priority = 1000,           -- load before other UI plugins
    lazy = false,              -- so the colorscheme is ready at startup
    config = function()
      local repaint_map = {
        ["#d4879c"] = "125AFC"
      }
      -- options: set BEFORE colorscheme
      vim.g.gruvbox_baby_background_color = "medium" -- or "dark"
      vim.g.gruvbox_baby_transparent_mode = false     -- true to remove backgrounds
      vim.g.gruvbox_baby_telescope_theme = 1          -- themed Telescope

      -- example style tweaks
      vim.g.gruvbox_baby_function_style = "NONE"
      vim.g.gruvbox_baby_keyword_style  = "italic"

      -- must-have UI opts
      vim.o.termguicolors = true
      vim.o.background = "dark" -- or "light" if you prefer

      vim.cmd.colorscheme("gruvbox-baby")
    end,
  },

  -- (optional) Lualine: use the matching theme
  {
    "nvim-lualine/lualine.nvim",
    opts = { options = { theme = "gruvbox-baby" } },
  },
}
-- return {
--   {
--     "uloco/bluloco.nvim",
--     lazy = false,
--     priority = 1000,
--     dependencies = { "rktjmp/lush.nvim" },
--     config = function()
--       -- optional config: call BEFORE setting the colorscheme
--       require("bluloco").setup({
--         style = "auto",        -- "auto" | "dark" | "light"
--         transparent = false,   -- true to use terminal background
--         italics = false,       -- italics for keywords/comments/attrs
--         terminal = false,      -- keep your terminal's own colors in TUI
--         guicursor = true,      -- set a colorful cursor
--         rainbow_headings = false,
--       })
--
--       vim.opt.termguicolors = true
--       vim.cmd("colorscheme bluloco")  -- or :colorscheme bluloco-dark / bluloco-light
--     end,
--   },
--
--   -- (optional) lualine picks theme automatically
--   {
--     "nvim-lualine/lualine.nvim",
--     opts = { options = { theme = "auto" } },
--   },
-- }
--
