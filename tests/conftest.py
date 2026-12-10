"""The Railway edition ships the same bot.py but no systemd installer and no
terminal menu (the platform manages the process). The tests for those files
are server-only, so they are skipped here instead of failing.

Lite-Bot (the server repo) has both files, so there they run normally.
"""
from pathlib import Path

import pytest

PROJECT = Path(__file__).resolve().parents[1]
SERVER_ONLY_FILES = ("install.sh", "litebot-menu.sh")
SERVER_ONLY_TESTS = {
    "test_terminal_menu.py",
    "test_installer.py",
    "test_admin_control.py",
}


def pytest_ignore_collect(collection_path, config):
    if (collection_path.name in SERVER_ONLY_TESTS
            and not all((PROJECT / name).exists() for name in SERVER_ONLY_FILES)):
        return True
    return None


def pytest_collection_modifyitems(config, items):
    if all((PROJECT / name).exists() for name in SERVER_ONLY_FILES):
        return
    skip = pytest.mark.skip(reason="server-only: needs install.sh / litebot-menu.sh")
    for item in items:
        if item.path.name in SERVER_ONLY_TESTS or "installer" in item.path.name or "terminal_menu" in item.path.name:
            item.add_marker(skip)
