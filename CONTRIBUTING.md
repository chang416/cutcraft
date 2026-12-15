# Contributing to CutCraft

Thanks for helping. Bug reports with a reproducible command are the most useful
contribution; pull requests are welcome too.

## Reporting a bug

Use the **Bug report** issue template and include:

- your OS, Python version and `ffmpeg -version` first line,
- the output of `python skills/cutcraft/helpers/check_environment.py --json`,
- the helper command that failed and its full error output.

Do not attach private footage, transcripts or project folders. A short clip
generated with `ffmpeg -f lavfi -i testsrc=d=3` usually reproduces render bugs.

## Development setup

```bash
git clone https://github.com/chang416/cutcraft.git
cd cutcraft
uv sync              # or: python -m pip install -e .
python -m unittest discover -s tests -v
```

FFmpeg with libass must be on `PATH`. On Windows, `winget install Gyan.FFmpeg`
or `choco install ffmpeg` both work.

## Guidelines

- Helpers in `skills/cutcraft/helpers/` are run by an agent on the user's
  machine. Keep them deterministic, print what they changed, and fail closed
  (refuse and explain) instead of guessing.
- Anything that touches paths must work on Windows, macOS and Linux. Use
  `pathlib`, and escape filter arguments with `_escape_filter_value` in
  `render.py`.
- Add or update a test in `tests/` for every behavior change. Tests that need
  FFmpeg should skip cleanly when it is missing.
- Keep `pyproject.toml`, `.codex-plugin/plugin.json` and `CHANGELOG.md` on the
  same version; CI checks this.

## Releasing

1. Bump the version in `pyproject.toml`, `.codex-plugin/plugin.json` and
   `uv.lock`, and add a `CHANGELOG.md` section.
2. Tag `vX.Y.Z` and push the tag. The release workflow runs the tests and
   publishes the GitHub release with the skill archive.

## Automated review

Every pull request runs the test suite. When the maintainer has configured `OPENAI_API_KEY`, [Codex](https://github.com/openai/codex-action) also does a first-pass review using the rules in `AGENTS.md` and posts it as a PR comment. A maintainer still makes the final call.
