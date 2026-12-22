return {
  {
    "nvim-telescope/telescope.nvim",
    version = "*",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope-ui-select.nvim",
      {
        "nvim-telescope/telescope-live-grep-args.nvim",
      },
    },
    config = function()
      local telescope = require("telescope")
      local builtin = require("telescope.builtin")
      local actions = require("telescope.actions")

      telescope.setup({
        pickers = {
          find_files = {
            hidden = true,
          },
        },
        defaults = {
          file_ignore_patterns = { ".git/", "node_modules" },
          layout_strategy = "horizontal",
          path_display = { "filename_first", "smart" },
          mappings = {
            n = {
              ["<c-d>"] = actions.delete_buffer,
            },
            i = {
              ["<c-d>"] = actions.delete_buffer,
            },
          },
        },
        extensions = {
          ["ui-select"] = {
            require("telescope.themes").get_dropdown({}),
          },
        },
      })

      -- load extensions after setup and before mapping them
      telescope.load_extension("live_grep_args")
      telescope.load_extension("git_worktree")
      telescope.load_extension("ui-select")

      local silent = { silent = true }
      vim.keymap.set("n", "<leader>pf", builtin.find_files)
      -- vim.keymap.set("n", "<leader>fg", builtin.live_grep)
      vim.keymap.set("n", "<leader>pb", builtin.buffers)
      vim.keymap.set("n", "<leader>ph", builtin.help_tags)
      -- vim.keymap.set("n", "<leader>/", builtin.current_buffer_fuzzy_find)
      vim.keymap.set("n", "<leader>ps", telescope.extensions.live_grep_args.live_grep_args, { noremap = true })
      vim.keymap.set("n", "<leader>pr", telescope.extensions.git_worktree.git_worktree, silent)
      vim.keymap.set("n", "<leader>pR", telescope.extensions.git_worktree.create_git_worktree, silent)
      vim.keymap.set("n", "<leader>pm", builtin.marks, silent)
      vim.keymap.set("n", "<leader>px", builtin.registers, silent)
    end,
  },
}
