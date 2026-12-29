"""Apply reviewed transformations to a fresh pinned upstream checkout."""
from pathlib import Path

import activity
import autostart
import compatibility
import entry
import layouts
import version
import xposed


def main():
    if not __debug__:
        raise RuntimeError("Patch verification requires Python assertions")
    project = Path(__file__).resolve().parents[1]
    root = Path("src")
    entry.apply(root, project)
    version.apply(root)
    layouts.apply(root, project)
    activity.apply(root, project)
    compatibility.apply(root)
    autostart.apply(root)
    xposed.apply(root)


if __name__ == "__main__":
    main()
