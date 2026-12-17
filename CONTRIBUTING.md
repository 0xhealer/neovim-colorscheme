# Contributing

## Layout

```
packages/<name>.nvim/    a complete, installable plugin (mirrored to 0xhealer/<name>.nvim)
  lua/<name>/theme.lua     palette and role mapping: the only hand-written Lua per theme
core/template/           canonical engine, lualine theme, tests, CI and config files
scripts/sync.sh          regenerates every package from the template (--check in CI)
scripts/test.sh          runs each package's headless tests
```

## Workflow

- Change a palette or a theme's README in `packages/<name>.nvim/`.
- Change shared behaviour in `core/template/`, then run `scripts/sync.sh`. Don't edit generated files inside a package; CI fails when they drift.
- Run `scripts/test.sh` (needs `nvim`) and `stylua --check .` before opening a PR.
- After CI passes on `main`, `.github/workflows/mirror.yml` mirrors each package to its standalone repo. It needs a `MIRROR_TOKEN` secret (a PAT with contents and workflows write access to the three repos). Pushes are fast-forward only. The first run replaces the old standalone history, so trigger it once by hand with `force = true`. Never commit to the standalone repos directly.
- `LICENSE` end years are updated every Jan 1 by `.github/workflows/license-year.yml`.
