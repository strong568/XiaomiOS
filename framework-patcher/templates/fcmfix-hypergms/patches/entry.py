"""Expand explicit method groups without changing the Java class or line order."""
from pathlib import Path


def render(module: Path) -> str:
    template = module / "HyperGmsEntry.java"
    marker = "    // @include "
    seen = set()
    result = []
    for line in template.read_text(encoding="utf-8").splitlines(keepends=True):
        if not line.startswith(marker):
            result.append(line)
            continue
        part = (module / line[len(marker):].strip()).resolve()
        if not part.is_relative_to(module.resolve()) or not part.name.endswith(".java.inc"):
            raise ValueError(f"Invalid module include: {part}")
        if part in seen:
            raise ValueError(f"Duplicate module include: {part}")
        seen.add(part)
        result.append(part.read_text(encoding="utf-8"))
    if not seen:
        raise ValueError("Missing HyperGmsEntry method groups")
    return "".join(result)


def apply(root, project):
    target = root / "app/src/main/java/com/kooritea/fcmfix/hypergms/HyperGmsEntry.java"
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(render(project / "module"), encoding="utf-8")
