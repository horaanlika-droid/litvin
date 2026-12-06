#!/usr/bin/env python3
"""Check completeness and dimensions of cinematic frame output."""
from pathlib import Path
import struct

ROOT = Path(__file__).resolve().parent
SOURCE = ROOT / "draft-frames-10fps"
OUTPUT = ROOT / "cinematic-frames-10fps"


def jpeg_size(path: Path) -> tuple[int, int] | None:
    """Read JPEG SOF dimensions without external imaging dependencies."""
    try:
        with path.open("rb") as fh:
            if fh.read(2) != b"\xff\xd8":
                return None
            while True:
                prefix = fh.read(1)
                if not prefix:
                    return None
                if prefix != b"\xff":
                    continue
                marker = fh.read(1)
                while marker == b"\xff":
                    marker = fh.read(1)
                if not marker:
                    return None
                code = marker[0]
                if code in (0xD8, 0xD9) or 0xD0 <= code <= 0xD7:
                    continue
                raw_len = fh.read(2)
                if len(raw_len) != 2:
                    return None
                length = struct.unpack(">H", raw_len)[0]
                if code in {0xC0, 0xC1, 0xC2, 0xC3, 0xC5, 0xC6, 0xC7, 0xC9, 0xCA, 0xCB, 0xCD, 0xCE, 0xCF}:
                    segment = fh.read(5)
                    if len(segment) != 5:
                        return None
                    height, width = struct.unpack(">HH", segment[1:5])
                    return width, height
                fh.seek(length - 2, 1)
    except OSError:
        return None


def main() -> int:
    expected = [SOURCE / f"frame_{i:04d}.jpg" for i in range(1, 195)]
    present = [p for p in expected if (OUTPUT / p.name).is_file()]
    missing = [p.name for p in expected if not (OUTPUT / p.name).is_file()]
    wrong_size = []
    for src in present:
        size = jpeg_size(OUTPUT / src.name)
        if size != (720, 1280):
            wrong_size.append(f"{src.name}: {size}")

    print(f"Ready: {len(present)}/194")
    if missing:
        print("Missing: " + ", ".join(missing))
    if wrong_size:
        print("Wrong dimensions:")
        print("\n".join(wrong_size))
    if not missing and not wrong_size:
        print("All frames are present at 720x1280.")
        return 0
    return 1


if __name__ == "__main__":
    raise SystemExit(main())
