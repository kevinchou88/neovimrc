return {
  "akinsho/toggleterm.nvim",
  version = "*",
  config = function()
    require("toggleterm").setup({
      size = 20,
      open_mapping = [[<c-`>]],
      hide_numbers = true,
      shade_terminals = true,
      shading_factor = 2,
      start_in_insert = true,
      insert_mappings = true,
      persist_size = true,
      direction = "float",
      close_on_exit = true,
      shell = vim.o.shell,
      float_opts = {
        border = "curved",
        winblend = 0,
      },
    })

    -- Normal mode: toggle terminals (using different IDs for independence)
    vim.keymap.set("n", "<leader>tt", "<cmd>1ToggleTerm direction=float<CR>", { desc = "Toggle floating terminal" })
    vim.keymap.set("n", "<leader>th", "<cmd>2ToggleTerm direction=horizontal<CR>", { desc = "Toggle horizontal terminal" })

    -- Terminal mode: toggle terminals and navigation
    vim.keymap.set("t", "<C-`>", [[<C-\><C-n><cmd>ToggleTerm<CR>]], { desc = "Toggle current terminal" })
    vim.keymap.set("t", "<leader>tt", [[<C-\><C-n><cmd>1ToggleTerm direction=float<CR>]], { desc = "Toggle floating terminal" })
    vim.keymap.set("t", "<leader>th", [[<C-\><C-n><cmd>2ToggleTerm direction=horizontal<CR>]], { desc = "Toggle horizontal terminal" })
    vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode to normal mode" })
  end,
}
