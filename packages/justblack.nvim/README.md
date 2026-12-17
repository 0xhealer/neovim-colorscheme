# justblack.nvim

A dark Neovim colorscheme in Lua, based on the Just Black theme for VS Code.

## Requirements

- Neovim 0.11 or newer (developed and tested on 0.13)
- `termguicolors` enabled (Neovim 0.10+ enables it when your terminal supports it)

## Installation

[lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "0xhealer/justblack.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("justblack")
  end,
}
```

[vim-plug](https://github.com/junegunn/vim-plug):

```vim
Plug '0xhealer/justblack.nvim'
colorscheme justblack
```

## Configuration

Optional. Call `setup` before `:colorscheme`. These are the defaults:

```lua
require("justblack").setup({
  transparent = false,     -- no background, let the terminal show through
  terminal_colors = true,  -- colors for :terminal
  italic = { comments = true, keywords = false, functions = false, strings = false, variables = false }, -- or true/false for all
  on_highlights = function(hl, palette, name, roles) end, -- override any highlight group; `roles` is the same in every theme
})
```

## lualine

A matching [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) theme is included:

```lua
require("lualine").setup({ options = { theme = "justblack" } })
```

## Credits

- [Just Black](https://marketplace.visualstudio.com/items?itemName=nur.just-black) by Nur: the original design and color palette.

## License

[MIT](./LICENSE)
