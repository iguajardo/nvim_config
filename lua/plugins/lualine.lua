return {
  "nvim-lualine/lualine.nvim",
  config = function()
    local function setup_lualine(colorscheme_name)
      local current = colorscheme_name or vim.g.colors_name or vim.g.active_colorscheme
      require("lualine").setup({
        options = {
          theme = (current == "gray") and "dracula" or "auto",
        },
        sections = {
          lualine_b = {
            {
              function()
                local cwd = vim.fn.getcwd()
                return "  " .. vim.fn.fnamemodify(cwd, ":t")
              end
            },
            'branch',
          },
          lualine_c = {
            {
              'filename',
              path = 1
            },
          },
        }
      })
    end

    setup_lualine()

    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("LualineThemeSync", { clear = true }),
      callback = function(ev)
        setup_lualine(ev.match)
      end,
    })
  end
}
