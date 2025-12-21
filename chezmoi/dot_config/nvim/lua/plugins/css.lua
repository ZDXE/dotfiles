return {
  {
    "catgoose/nvim-colorizer.lua",
    event = "BufReadPre",
    config = function()
      require("colorizer").setup({
        "*", -- Apply to all filetypes

        -- Hex color support
        RGB = true, -- #RGB
        RRGGBB = true, -- #RRGGBB
        RRGGBBAA = true, -- #RRGGBBAA
        AARRGGBB = true, -- #AARRGGBB

        -- CSS / web colors
        css = true, -- Enable CSS colors
        css_fn = true, -- Enable CSS functions: rgb(), rgba(), hsl(), hsla()
        rgb_fn = true, -- Highlight rgb() / rgba()
        hsl_fn = true, -- Highlight hsl() / hsla()

        -- Named colors
        names = true, -- "red", "blue", "rebeccapurple"

        -- Display options
        mode = "background", -- "background" | "foreground" | "virtualtext"
        virtualtext = "■",

        -- Tailwind / utility colors
        tailwind = true, -- Tailwind CSS class colors

        -- Performance / parsing
        always_update = true,
      })
    end,
  },
}
