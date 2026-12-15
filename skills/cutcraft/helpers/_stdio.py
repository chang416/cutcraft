"""Console encoding guard shared by the CutCraft helpers.

Helpers print Traditional Chinese status lines. On Windows consoles that use a
legacy code page (cp1252 on English Windows, cp950 on Taiwanese Windows) a
plain print() can raise UnicodeEncodeError and abort the edit midway. Agents
read helper output through pipes and decode it as UTF-8, so switch stdout and
stderr to UTF-8 whenever they are not already.
"""

from __future__ import annotations

import sys


def ensure_utf8_stdio() -> None:
    for stream in (sys.stdout, sys.stderr):
        encoding = (getattr(stream, "encoding", None) or "").lower().replace("-", "")
        if encoding != "utf8" and hasattr(stream, "reconfigure"):
            try:
                stream.reconfigure(encoding="utf-8", errors="replace")
            except Exception:
                pass
