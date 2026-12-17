# Contributing

## Layout

```
colors/<name>.lua                  :colorscheme entry point
lua/<name>/init.lua                one line: builds the theme's setup/load
lua/<name>/theme.lua               palette and role mapping (the only per-theme code)
lua/lualine/themes/<name>.lua      lualine theme, built from the roles
lua/neovim_colorscheme/            shared engine, highlight groups and lualine builder
tests/run.lua                      headless checks for every theme
```

## Add a theme

Copy `colors/`, `lua/<name>/` and `lua/lualine/themes/` files from an existing theme, rename, write the palette and roles in `theme.lua`, and add the name to the list in `tests/run.lua`.

## Check your change

```sh
nvim --headless --clean --cmd "set rtp^=." -c "luafile tests/run.lua"
stylua --check .
```

The tests fail on invalid colors, missing roles, dangling highlight links and any deprecated Neovim API.
