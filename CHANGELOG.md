# Changelog

All notable changes to CutCraft are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses
[Semantic Versioning](https://semver.org/).

## [0.5.0] - 2026-12-15

Windows support. Every helper test now runs on Windows in CI, including a real
FFmpeg subtitle burn.

### Fixed
- **Subtitles failed to render on Windows.** The `subtitles=` filter path was
  quoted but not escaped for FFmpeg's two unescaping passes, so
  `C:\Users\me\master.srt` reached libass as `C:Usersmemaster.srt`. Paths are
  now converted to forward slashes and escaped per the ffmpeg-filters
  "filtergraph escaping" rules, which also fixes folders containing `'`, `[`,
  `]`, `,` or `;` on every platform.
- **CJK captions fell back to Helvetica on Windows.** Font resolution relied on
  fontconfig (`fc-match`), which Windows does not ship. Without fontconfig,
  CutCraft now reads family names from the system font folders with Pillow
  (already a dependency) and passes the matching folder to libass.
- `check_environment.py` no longer reports fontconfig as a missing core
  requirement on Windows; it checks for an installed CJK caption font instead.
- `list_fonts.py` works without `fc-list`.
- Helpers crashed with `UnicodeEncodeError` on consoles using a legacy code
  page (for example cp1252 on English Windows) as soon as they printed a
  Chinese status line. Every helper now switches stdout/stderr to UTF-8 at
  startup.

### Added
- `scripts/install-windows.ps1`: links the skill for Claude Code and Codex with
  directory junctions (no administrator rights needed). Refuses to overwrite a
  real folder.
- Microsoft JhengHei as a fallback caption font.
- Integration test that burns subtitles from a path containing spaces,
  apostrophes, brackets and Chinese characters.
- Windows job in CI, version-consistency check between `pyproject.toml`,
  `.codex-plugin/plugin.json` and this changelog, and a tag-driven release
  workflow that attaches the skill folder as a zip.
- `CHANGELOG.md`, `CONTRIBUTING.md`, `AGENTS.md`, issue and pull request
  templates.

### Changed
- README install steps use the real repository URL and cover Windows.

## [0.4.0] - 2026-08-14

First public release.

- Full workflow: footage intelligence, creative approval, transcript-led
  precision cuts, captions, transitions, effects, music/SFX and quality control.
- One obvious final output, with every editable decision retained in the
  project workspace.
- Direct Claude Code invocation with `/cutcraft`, plus Codex support with
  `$cutcraft:cutcraft`.
- Projects are created under `~/Documents/Codex/CutCraft/`.

[0.5.0]: https://github.com/chang416/cutcraft/compare/v0.4.0...v0.5.0
[0.4.0]: https://github.com/chang416/cutcraft/releases/tag/v0.4.0
