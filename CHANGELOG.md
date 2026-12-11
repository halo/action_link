## [2.1.0] - 2026-12-11

- Replace IcoMoon workflow with raw `icons/*.svg` → `bin/icons` (`fantasticon`) WOFF2 font pipeline
- Add `circle: false` option for uncircled ("naked") icons across all link types
- Support symbol/string `icon:` overrides and omit leading space when rendering icon-only links

## [2.0.0] - 2026-12-10

- Remove `ActionPolicy` support and the `policy_library` option (Pundit is now used directly)
- Add `ActionLink::Compare` link type with compare icon

## [1.1.7] - 2026-11-06

- Add `multiple` option to `ActionLink::New` with plus-plus icon

## [1.1.6] - 2026-09-25

- Add a Create link type for links that create a record right away

## [1.1.5] - 2026-08-04

- Make VS Code snippet symlinking atomic so concurrent app boots no longer race into `Errno::EEXIST`

## [1.1.3] - 2026-05-26

- Fix auto-symlink for vscode snippets

## [1.1.0] - 2026-04-28

- Attempt to fix warnings in rails boot

## [1.0.2] - 2026-03-31

- Remove too invasive CSS default styling for links

## [1.0.1] - 2026-01-27

- Fix <a title> for non-breaking spaces

## [1.0.0] - 2025-05-11

- Add more link types

## [0.1.0] - 2023-08-24

- Initial release
