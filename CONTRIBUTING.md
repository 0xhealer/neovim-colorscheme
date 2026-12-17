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
- A push to `main` that touches `packages/` is mirrored to the standalone repos by `.github/workflows/mirror.yml`. It needs a `MIRROR_TOKEN` secret (a PAT with contents and workflows write access to the three repos). The mirror force-pushes, so don't commit to the standalone repos directly.
- `LICENSE` end years are updated every Jan 1 by `.github/workflows/license-year.yml`.
