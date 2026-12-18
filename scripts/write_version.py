"""Writes ansible_specdoc/version.py from SPECDOC_VERSION (0.0.0 when unset)."""

import os
from pathlib import Path

from packaging.version import Version

# Version() rejects anything that is not a PEP 440 version, so a release tag
# cannot inject code or quotes into the file.
VERSION = Version(os.getenv("SPECDOC_VERSION", "0.0.0"))

(Path(__file__).parent.parent / "ansible_specdoc" / "version.py").write_text(
    '"""The version of this ansible-specdoc package."""\n\n'
    f'__version__ = "{VERSION}"\n',
    encoding="utf-8",
)
