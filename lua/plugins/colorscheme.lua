return {
  "catppuccin/nvim",
  name = "catppuccin",
  lazy = false,
  priority = 1000,
  opts = {
    flavour = "macchiato",
    transparent_background = true,
    float = {
      transparent = true,
      solid = false,
    },
    integrations = {
      alpha = true,
      cmp = true,
      diffview = true,
      gitsigns = true,
      harpoon = true,
      mason = true,
      neogit = true,
      telescope = { enabled = true },
      treesitter = true,
      native_lsp = { enabled = true },
    },
  },
  config = function(_, opts)
    require("catppuccin").setup(opts)

    if vim.g.active_colorscheme ~= "gray" then
      vim.cmd.colorscheme("catppuccin-macchiato")
    end
  end,
}
