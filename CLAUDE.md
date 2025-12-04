# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a Neovim configuration written in Lua. The configuration uses lazy.nvim as the plugin manager with a modular plugin structure.

## Configuration Architecture

### Entry Point and Loading Order

1. `init.lua` - Main entry point that:
   - Requires `vim-options` for basic editor settings
   - Requires `config.lazy` to bootstrap lazy.nvim and load plugins
   - Sets display options (line numbers, relative numbers, sign column)

2. `lua/vim-options.lua` - Sets core editor behavior:
   - Tab configuration (2 spaces, expand tabs)
   - Leader key set to space

3. `lua/config/lazy.lua` - Plugin manager setup:
   - Auto-bootstraps lazy.nvim if not installed
   - Sets leader key to space and local leader to backslash
   - Imports all plugins from `lua/plugins/` directory
   - Enables automatic plugin update checking

### Plugin Organization

All plugins are defined in `lua/plugins/` as individual Lua modules that return plugin specifications. Each plugin file should return a table (or array of tables) with lazy.nvim plugin specs.

Currently configured plugins:
- **catppuccin.lua** - Catppuccin colorscheme (high priority loading)
- **lualine.lua** - Status line with Dracula theme
- **neotree.lua** - File explorer (keymap: `<leader>n`)
- **telescope.lua** - Fuzzy finder with keymaps:
  - `<leader>ff` - Find files
  - `<leader>fg` - Live grep
- **treesitter.lua** - Syntax highlighting with extensive language support

## Adding New Plugins

Create a new file in `lua/plugins/` that returns a plugin specification:

```lua
return {
  "author/plugin-name",
  dependencies = { "dependency/plugin" },
  config = function()
    -- Plugin configuration
  end
}
```

The plugin will be automatically loaded by lazy.nvim's import mechanism.

## Key Configuration Patterns

- Leader key is space (`<leader>` = ` `)
- Keymaps are typically defined in the plugin's `config` function
- Tab width is consistently set to 2 spaces
- Display uses line numbers with relative numbering enabled
