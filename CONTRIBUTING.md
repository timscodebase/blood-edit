# Contributing to Blood Edit

Thanks for contributing!

## Development Workflow

1. Make sure Blood `v0.0.22` is installed and on your `PATH` (or at `~/.blood/toolchains/v0.0.22/blood`).
2. Run checks and tests before submitting changes:
   ```sh
   blood check && blood test
   ```
3. Build and test the macOS app bundle:
   ```sh
   ./build-app.sh
   open BloodEdit.app
   ```

## Guidelines

- Keep core editing logic pure and testable in `buffer.blood`, `editor.blood`, `markdown.blood`, and `studio.blood`.
- Add unit tests to `editor_tests.blood` or `gui_tests.blood` for new behavior.
- Never commit compiled binaries (`blood-edit`), `BloodEdit.app/`, or `.blood/` cache directories.
