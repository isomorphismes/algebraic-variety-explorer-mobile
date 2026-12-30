#!/usr/bin/env python3
"""Fail closed when maintained SURFER C source silently loses ICK division."""
from pathlib import Path
import re
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
SOURCES = (
    "native/surfer_raytracer.c",
    "native/surfer_raytracer_test.c",
    "native/surfer_raytracer.h",
    "native/surfer_geometry_test.c",
)
EXPECTED_GLYPHS = 14


def executable_text(source: str) -> str:
    """Discard C comments and quoted literals, retaining operators and line order."""
    source = source.replace("\\\n", "")  # C translation phase: line splicing
    result = []
    state = "code"
    index = 0
    while index < len(source):
        char = source[index]
        next_char = source[index + 1] if index + 1 < len(source) else ""
        if state == "code":
            if char == "/" and next_char == "/":
                state = "line-comment"
                index += 2
                continue
            if char == "/" and next_char == "*":
                state = "block-comment"
                index += 2
                continue
            if char in ("'", '"'):
                state = char
                index += 1
                continue
            result.append(char)
        elif state == "line-comment":
            if char == "\n":
                result.append("\n")
                state = "code"
        elif state == "block-comment":
            if char == "*" and next_char == "/":
                state = "code"
                index += 2
                continue
        else:
            if char == "\\":
                index += 2
                continue
            if char == state:
                state = "code"
        index += 1
    if state in ("block-comment", "'", '"'):
        raise ValueError("unterminated C comment or quoted literal")
    return "".join(result)


def verify(sources: dict[str, str]) -> int:
    total = 0
    for path in SOURCES:
        code = executable_text(sources[path])
        if "/" in code:
            raise ValueError(f"{path}: ASCII quotient operator in executable C")
        if path == "native/surfer_raytracer.c":
            compact = "".join(code.split())
            for site in ("1.0÷length", "camera_height÷zoom"):
                if compact.count(site) != 1:
                    raise ValueError(f"{path}: expected one division at {site}")
        total += code.count("÷")
    if total != EXPECTED_GLYPHS:
        raise ValueError(
            f"expected {EXPECTED_GLYPHS} source ÷ tokens; found {total}"
        )
    return total


def check_active_sites(sources: dict[str, str], compiler: list[str]) -> None:
    """Tag individual sites before preprocessing to survive ICK token spelling.

    Repeated expansion of a single macro does not represent a new source site.
    The real compile uses the unmodified files, never these temporary inputs.
    """
    marker = re.compile(r"surfer_division_site_[0-9]+_")
    expected = set()
    active = set()
    with tempfile.TemporaryDirectory() as directory:
        native = Path(directory)
        serial = 0
        for path, source in sources.items():
            if marker.search(source):
                raise ValueError(f"reserved division marker in {path}")
            pieces = source.split("÷")
            tagged = [pieces[0]]
            for piece in pieces[1:]:
                serial += 1
                tagged.extend((f" surfer_division_site_{serial}_ ", piece))
            text = "".join(tagged)
            expected.update(marker.findall(executable_text(text)))
            (native / Path(path).name).write_text(text, encoding="utf-8")
        for path in SOURCES:
            if path.endswith(".c"):
                output = subprocess.check_output(
                    [*compiler, "-E", "-P", str(native / Path(path).name)],
                    encoding="utf-8")
                active.update(marker.findall(executable_text(output)))
    if len(expected) != EXPECTED_GLYPHS or expected != active:
        raise ValueError(f"inactive or unexpected division sites: {sorted(expected ^ active)}")


def self_test(sources: dict[str, str]) -> None:
    example = """const char *quoted = "÷ /"; /* ÷ / */
char slash = '/'; // ÷ /
double quotient = 8 ÷ 2;
"""
    code = executable_text(example)
    if code.count("÷") != 1 or "/" in code:
        raise AssertionError("lexer counted a comment or quoted literal")
    target = "native/surfer_raytracer.c"
    for old, label in (("/", "ASCII slash"), ("/=", "compound slash"), ("*", "lost glyph")):
        changed = dict(sources)
        changed[target] = changed[target].replace("÷", old, 1)
        try:
            verify(changed)
        except ValueError:
            pass
        else:
            raise AssertionError(f"negative control survived: {label}")
    for site in ("1.0 ÷ length", "camera_height ÷ zoom"):
        changed = dict(sources)
        changed[target] = changed[target].replace(site, site.replace("÷", "*"), 1)
        changed[target] += "\n#if 0\ndouble spare = 8 ÷ 2;\n#endif\n"
        try:
            verify(changed)
        except ValueError as error:
            if "expected one division at" not in str(error):
                raise
        else:
            raise AssertionError(f"disabled division masked {site}")
    print("native glyph inventory negative controls: PASS")


def main() -> int:
    sources = {path: (ROOT / path).read_text(encoding="utf-8") for path in SOURCES}
    total = verify(sources)
    if len(sys.argv) == 2 and sys.argv[1] == "--self-test":
        self_test(sources)
    elif len(sys.argv) >= 3 and sys.argv[1] == "--active":
        check_active_sites(sources, sys.argv[2:])
        # Retain even the exact spelling of a lost operation in dead source.
        # A raw-source inventory still accepts this deliberately broken copy.
        target = "native/surfer_raytracer.c"
        site = "camera_height ÷ zoom"
        changed = dict(sources)
        changed[target] = changed[target].replace(site, "camera_height * zoom", 1)
        changed[target] += f"\n#if 0\ndouble spare = {site};\n#endif\n"
        verify(changed)
        try:
            check_active_sites(changed, sys.argv[2:])
        except ValueError as error:
            if "inactive or unexpected division sites" not in str(error):
                raise
        else:
            raise AssertionError("preprocessor admitted disabled zoom division")
        print("active site inventory and disabled-site control: PASS")
    elif len(sys.argv) != 1:
        raise ValueError("usage: verify-native-division.py [--self-test | --active ICK [FLAGS...]]")
    print(f"native glyph inventory: {total} source ÷ tokens, zero ASCII division")
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except (ValueError, AssertionError) as error:
        raise SystemExit(f"FAIL: {error}")
