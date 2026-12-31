# Blood Edit

A fast, lightweight native macOS code & Markdown editor built entirely in [Blood](https://github.com/anomalyco/blood) (`~1.8 MB` binary, zero web view or Electron runtime), inspired by [afomera/fullbleed](https://github.com/afomera/fullbleed).

## Features

- **Native macOS GUI** powered by Blood's `ui`, `ui.app`, and `ui.desktop` packages (Retina-ready `BloodEdit.app`)
- **Three Editing Modes** (`Source`, `Split`, `Preview`) switchable from the toolbar or via `Cmd+1`, `Cmd+2`, `Cmd+3`
- **Multi-Tab Workspace** with dirty indicators (`•`), tab switching, close buttons, and `+` new tab
- **Collapsible Sidebar** (`Cmd+\`) with:
  - **Files** browser for the active directory (click to open, refresh)
  - **Outline** view extracted live from Markdown headings (click any heading to jump straight to it)
- **Interactive Source Editor** with line-number gutter, bookmarks, active-line highlight, cursor, syntax highlighting, Undo/Redo, Duplicate Line, Trim Whitespace, click-to-place cursor, and wheel/trackpad scrolling
- **Live Markdown Preview** supporting headings (`H1`–`H6`), paragraphs, fenced code blocks with syntax highlighting, blockquotes, GFM callouts (`NOTE`, `TIP`, `IMPORTANT`, `WARNING`, `CAUTION`), bullet & numbered lists, task items (`☐` / `☑`), and horizontal rules
- **Find & Replace Bar** (`Cmd+F`) with match count, Prev/Next navigation, and Replace All
- **Native macOS Open & Save Dialogs** via `ui.desktop`
- **Dark & Light Themes** toggleable from the toolbar
- **Legacy TUI** preserved in `tui_app.blood` and covered by unit tests

## Keyboard Shortcuts

| Shortcut | Action |
|---|---|
| `Cmd+N` | New tab |
| `Cmd+O` | Open file (native dialog) |
| `Cmd+S` | Save file |
| `Cmd+Shift+S` | Save As (native dialog) |
| `Cmd+F` | Toggle Find & Replace bar |
| `Cmd+Z` / `Cmd+Shift+Z` | Undo / Redo |
| `Cmd+A` / `Cmd+C` / `Cmd+X` / `Cmd+V` | Select All / Copy / Cut / Paste |
| `Cmd+D` | Duplicate current line |
| `Cmd+B` | Toggle bookmark on current line |
| `Cmd+1` / `Cmd+2` / `Cmd+3` | Switch to Source / Split / Preview |
| `Cmd+\` | Toggle sidebar |
| `Cmd+Q` | Quit |
| `Opt+Up` / `Opt+Down` | Move current line up / down |
| `Opt+Left` / `Opt+Right` | Move by word |

## Requirements

- macOS 13.0+ (arm64 / Apple Silicon recommended)
- [Blood toolchain](https://github.com/anomalyco/blood) `v0.0.22` (with Clang 16+ from Xcode Command Line Tools)

## Quick Start

```sh
# Check, run all tests, compile native binary, and assemble BloodEdit.app
./build-app.sh

# Launch the macOS app
open BloodEdit.app

# Or open a specific file from the terminal
./blood-edit path/to/file.md
```

### Manual Commands

```sh
blood check
blood test
blood build blood_edit.main -o blood-edit
```

## Project Structure

```text
blood-edit/
├── main.blood           # Native macOS GUI entry point (ui.app.run)
├── gui.blood            # Toolbar, tabs, sidebar, source editor, preview & status bar
├── studio.blood         # WorkspaceState (tabs, file browser, outline jumps, save/open)
├── markdown.blood       # Block-level Markdown parser & heading outline extractor
├── theme.blood          # Dark & Light color palettes and syntax token mapping
├── buffer.blood         # Line-oriented UTF-8 text buffer and document stats
├── editor.blood         # Core editor state (undo/redo, selection, search, bookmarks, I/O)
├── highlight.blood      # Lightweight syntax highlighter
├── tui_app.blood        # Preserved terminal UI implementation (run_tui)
├── editor_tests.blood   # Core buffer, editor, highlighter, and TUI tests
├── gui_tests.blood      # Markdown, workspace, and GUI state/update tests
├── package.blood        # Blood package manifest (v0.2.0)
├── package.lock         # Locked dependency graph
├── assets/Info.plist    # macOS bundle metadata template
└── build-app.sh         # Builds native binary and assembles BloodEdit.app
```

## Inspiration

Inspired by [afomera/fullbleed](https://github.com/afomera/fullbleed), a lightweight native Markdown editor written in Blood.

## License

MIT — see [LICENSE](LICENSE).
