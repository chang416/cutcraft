# Notes for coding agents

- The installable skill is `skills/cutcraft/`. `SKILL.md` is the agent-facing
  contract; helpers live in `skills/cutcraft/helpers/` and are plain Python 3.10+.
- Run `python -m unittest discover -s tests -v` before proposing a change.
  FFmpeg-dependent tests skip when FFmpeg is missing; do not delete them.
- Cross-platform: Windows has no fontconfig. Use `render._font_path` /
  `render.resolve_subtitle_font` for fonts and `render._escape_filter_value`
  for any value placed inside an FFmpeg filtergraph.
- Never add code that uploads media, reads API keys from the repository, or
  writes outside the project workspace without the user's approval. See
  `SECURITY.md`.
- Version lives in three files (`pyproject.toml`, `.codex-plugin/plugin.json`,
  `uv.lock`) plus a `CHANGELOG.md` heading. CI fails if they disagree.
