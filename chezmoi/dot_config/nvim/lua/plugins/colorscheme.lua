return {
  {
    "tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      -- Main settings
      style = "storm", -- "storm", "night", "moon", "day"
      
      -- Enable global transparency
      transparent = true,
      
      -- Ensure terminal colors work
      terminal_colors = true,
      
      -- Transparency settings for specific elements
      styles = {
        comments = { italic = true },
        keywords = { italic = true },
        functions = {},
        variables = {},
        sidebars = "transparent",   -- Sidebars like NvimTree
        floats = "transparent",     -- Floating windows
      },
      
      -- Custom color palette adjustments for better transparency
      on_colors = function(colors)
        -- Optional: Adjust colors for better visibility with transparency
        colors.bg_dark = "#1a1b26"
        colors.bg_float = "#1a1b26"  -- Slightly darker for floats
      end,
      
      -- Custom highlight groups for full transparency
      on_highlights = function(hl, c)
        -- Add to on_highlights function for specific plugins:

        -- Noice.nvim
        hl.NoiceCmdlinePopup = { bg = "NONE" }
        hl.NoiceCmdlinePopupBorder = { bg = "NONE" }

        -- Neo-tree
        hl.NeoTreeNormal = { bg = "NONE" }
        hl.NeoTreeNormalNC = { bg = "NONE" }

        -- Lazy.nvim UI
        hl.LazyNormal = { bg = "NONE" }
        hl.LazyButton = { bg = "NONE" }

-- Dashboard
        hl.DashboardHeader = { bg = "NONE" }
        hl.DashboardFooter = { bg = "NONE" }
        hl.DashboardCenter = { bg = "NONE" }
        -- Background transparency
        hl.Normal = { fg = c.fg, bg = "NONE" }
        hl.NormalFloat = { fg = c.fg, bg = "NONE" }
        hl.NormalNC = { fg = c.fg, bg = "NONE" }
        
        -- Cursor line transparency
        hl.CursorLine = { bg = "NONE" }
        hl.CursorLineNr = { fg = c.yellow, bg = "NONE", bold = true }
        
        -- Line numbers
        hl.LineNr = { fg = c.blue, bg = "NONE" }
        hl.LineNrAbove = { fg = c.blue5, bg = "NONE" }
        hl.LineNrBelow = { fg = c.blue5, bg = "NONE" }
        
        -- Sign column (gutters)
        hl.SignColumn = { bg = "NONE" }
        hl.FoldColumn = { bg = "NONE" }
        
        -- UI "buttons" and borders transparency
        hl.FloatBorder = { fg = c.blue, bg = "NONE" }
        hl.Pmenu = { fg = c.fg, bg = "NONE" }           -- Popup menu
        hl.PmenuSel = { fg = c.bg, bg = c.blue }        -- Selected item (kept visible)
        hl.PmenuSbar = { bg = "NONE" }                  -- Scrollbar background
        hl.PmenuThumb = { bg = c.blue2 }                -- Scrollbar thumb
        
        -- Status line and tabline
        hl.StatusLine = { fg = c.fg, bg = "NONE" }
        hl.StatusLineNC = { fg = c.dark3, bg = "NONE" }
        hl.TabLine = { fg = c.dark3, bg = "NONE" }
        hl.TabLineSel = { fg = c.blue, bg = "NONE" }
        hl.TabLineFill = { bg = "NONE" }
        
        -- Sidebar elements
        hl.NvimTreeNormal = { fg = c.fg, bg = "NONE" }
        hl.NvimTreeNormalNC = { fg = c.fg, bg = "NONE" }
        hl.NvimTreeEndOfBuffer = { fg = c.bg_dark, bg = "NONE" }
        
        -- Telescope transparency
        hl.TelescopeBorder = { fg = c.blue, bg = "NONE" }
        hl.TelescopeNormal = { bg = "NONE" }
        hl.TelescopePromptNormal = { bg = "NONE" }
        hl.TelescopeResultsNormal = { bg = "NONE" }
        hl.TelescopePreviewNormal = { bg = "NONE" }
        
        -- WhichKey transparency
        hl.WhichKeyFloat = { bg = "NONE" }
        
        -- Notification transparency
        hl.NotifyBackground = { bg = "NONE" }
        
        -- LSP and diagnostic signs
        hl.DiagnosticSignError = { fg = c.red, bg = "NONE" }
        hl.DiagnosticSignWarn = { fg = c.yellow, bg = "NONE" }
        hl.DiagnosticSignInfo = { fg = c.blue, bg = "NONE" }
        hl.DiagnosticSignHint = { fg = c.cyan, bg = "NONE" }
        
        -- Visual mode selections (semi-transparent)
        hl.Visual = { bg = c.bg_visual, blend = 40 }
        hl.VisualNOS = { bg = c.bg_visual, blend = 40 }
        
        -- Search highlights (semi-transparent)
        hl.Search = { bg = c.yellow, fg = c.bg_dark, blend = 40 }
        hl.IncSearch = { bg = c.orange, fg = c.bg_dark, blend = 40 }
        hl.CurSearch = { bg = c.orange, fg = c.bg_dark, blend = 40 }
        
        -- Window separators
        hl.WinSeparator = { fg = c.blue, bg = "NONE" }
        hl.VertSplit = { fg = c.blue, bg = "NONE" }
        
        -- Make special characters transparent
        hl.SpecialKey = { fg = c.blue, bg = "NONE" }
        hl.NonText = { fg = c.dark3, bg = "NONE" }
        
        -- Indent guides
        hl.IndentBlanklineChar = { fg = c.dark3, bg = "NONE" }
        hl.IndentBlanklineContextChar = { fg = c.blue, bg = "NONE" }
        
        -- Git signs
        hl.GitSignsAdd = { fg = c.green, bg = "NONE" }
        hl.GitSignsChange = { fg = c.yellow, bg = "NONE" }
        hl.GitSignsDelete = { fg = c.red, bg = "NONE" }
        
        -- Bufferline plugin support (if using)
        hl.BufferLineBackground = { bg = "NONE" }
        hl.BufferLineBufferVisible = { bg = "NONE" }
        hl.BufferLineBufferSelected = { fg = c.blue, bg = "NONE", bold = true }
      end,
    },
    config = function(_, opts)
      require("tokyonight").setup(opts)
      vim.cmd.colorscheme("tokyonight")
      
      -- Additional transparency settings after colorscheme loads
      vim.api.nvim_create_autocmd("VimEnter", {
        callback = function()
          -- Ensure transparency in all UI elements
          vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
          vim.api.nvim_set_hl(0, "FloatBorder", { bg = "NONE" })
          vim.api.nvim_set_hl(0, "TelescopeNormal", { bg = "NONE" })
          
          -- Optional: Set transparent background for terminals
          vim.api.nvim_set_hl(0, "Terminal", { bg = "NONE" })
          vim.api.nvim_set_hl(0, "TerminalNormal", { bg = "NONE" })
        end,
      })
    end,
  }
}
