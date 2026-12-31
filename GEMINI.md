# GEMINI.md

Repository guidance for Gemini / Antigravity agents working in `blood-edit`.

## Overview

`blood-edit` is a native macOS code & Markdown editor built in **Blood `v0.0.22`** using `ui`, `ui.app`, and `ui.desktop` (no Electron / WebView). It packages into `BloodEdit.app` (~1.8 MB).

## Toolchain & Commands

If `blood` is not on `PATH`, it is located at `~/.blood/toolchains/v0.0.22/blood`.

- Type-check: `blood check`
- Run tests: `blood test`
- Build binary: `blood build blood_edit.main -o blood-edit`
- Build `.app` bundle: `./build-app.sh`
- Language docs: `blood guide`, `blood guide ui`, `blood guide std`, `blood guide ffi`, `blood guide list`
- API lookup: `blood map --sig 'ui.*'`, `blood show <Symbol>`

Always run `blood check` and `blood test` after editing `.blood` files.

## Architecture Map

| File | Responsibility |
|---|---|
| `main.blood` | Entry point (`pub fn main() -> u8`); provides host/desktop services and runs `ui.app.run` |
| `gui.blood` | `GuiMsg`, `gui_draw`, `gui_update`, toolbar, tab bar, find bar, sidebar, source editor, live Markdown preview, status bar |
| `studio.blood` | `WorkspaceState`, `ViewMode`, `SidebarTab`, `DocTab`, `FileItem`, tab/file/outline management |
| `markdown.blood` | `parse_markdown`, `extract_outline`, `strip_inline_md` |
| `theme.blood` | `GuiPalette` (`palette_dark`, `palette_light`), `gui_token_color` |
| `buffer.blood` | `Buffer`, `Pos`, `DocStats`, UTF-8 helpers |
| `editor.blood` | `Editor` (undo/redo, clipboard, selection, search/replace, bookmarks, file I/O) |
| `highlight.blood` | `highlight_line`, `TokKind`, `Span` |
| `tui_app.blood` | Legacy TUI (`run_tui`, `AppState`, `Msg`, `draw`, `handle_event`) retained for `editor_tests.blood` |
| `editor_tests.blood` | Unit tests for buffer, editor, highlighter, and TUI |
| `gui_tests.blood` | Unit tests for Markdown parser, workspace state, and `gui_update` |
| `assets/Info.plist` | macOS `.app` bundle manifest template copied by `build-app.sh` |

## Blood v0.0.22 Traps to Remember

- Do **not** name a source file `workspace.blood` — it is reserved for Blood workspace manifests. (This is why workspace state lives in `studio.blood`.)
- Do **not** put `@derive(Clone)` on structs/enums — non-linear types derive `Clone` automatically.
- Escape literal `$` inside strings as `$$` (otherwise Blood interpolates `$ident`).
- In `ui.View`, styled text is `v.text(key, text, style)` (not `v.text_styled`), rects are `v.rect(key, ui.Box { w, h, style })`, and spacers are `v.spacer(key, w, h)`.
- `ui.Color` uses `ui.Color.srgb(r, g, b, a)` (not `rgb`).
- `ui.Cmds` is constructed in tests via `ui.Cmds.new<GuiMsg>()`, not struct literal syntax.
- `for x in vec` borrows `x` — clone fields instead of `move x` when building a new `Vec`.
- `ui.desktop.Error` is an enum — match variants or `_`, not `{ .. }`.
- `v.on_input` takes `fn(move ui.InputEvent) -> ui.Reply<Msg>` and attaches to the just-closed node.
- Keep `BloodEdit.app/`, `/blood-edit`, and `.blood/` out of git commits.
