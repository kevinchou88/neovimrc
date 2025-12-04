return {
  {
    "tpope/vim-dadbod",
    dependencies = {
      "kristijanhusak/vim-dadbod-ui",
      "kristijanhusak/vim-dadbod-completion",
    },
    config = function()
      -- vim-dadbod-ui configuration
      vim.g.db_ui_use_nerd_fonts = 1
      vim.g.db_ui_show_database_icon = 1
      vim.g.db_ui_force_echo_notifications = 1
      vim.g.db_ui_win_position = "left"
      vim.g.db_ui_winwidth = 40

      -- Save queries in a dedicated folder
      vim.g.db_ui_save_location = vim.fn.stdpath("data") .. "/db_ui_queries"

      -- Execute query in visual mode or current paragraph
      vim.g.db_ui_execute_on_save = 0

      -- Keymaps
      vim.keymap.set("n", "<leader>db", ":DBUIToggle<CR>", { desc = "Toggle DBUI", silent = true })
      vim.keymap.set("n", "<leader>df", ":DBUIFindBuffer<CR>", { desc = "Find buffer in DBUI", silent = true })
      vim.keymap.set("n", "<leader>dr", ":DBUIRenameBuffer<CR>", { desc = "Rename DBUI buffer", silent = true })
      vim.keymap.set("n", "<leader>dq", ":DBUILastQueryInfo<CR>", { desc = "Last query info", silent = true })

      -- Query execution keymaps for SQL buffers
      vim.api.nvim_create_autocmd("FileType", {
        pattern = { "sql", "mysql", "plsql" },
        callback = function()
          vim.keymap.set("n", "<leader>e", "<Plug>(DBUI_ExecuteQuery)", { buffer = true, desc = "Execute query" })
          vim.keymap.set("v", "<leader>e", "<Plug>(DBUI_ExecuteQuery)", { buffer = true, desc = "Execute selection" })
        end,
      })
    end,
  },
}