#!/usr/bin/env python3
"""Write the Wisp Open golf card image to /output/entry.png.

Stdlib only. Validates the bundled entry.png (PNG signature, IHDR
dimensions 1024x1024, size at most 1 MiB, IEND trailer) before copying.
"""
import binascii
import hashlib
import os
import shutil
import struct
import sys

PNG_SIGNATURE = b"\x89PNG\r\n\x1a\n"
MAX_BYTES = 1024 * 1024
EXPECTED = (1024, 1024)


def validate(path):
    with open(path, "rb") as fh:
        data = fh.read()
    if len(data) > MAX_BYTES:
        raise ValueError(f"entry.png is {len(data)} bytes, over the 1 MiB gate")
    if not data.startswith(PNG_SIGNATURE):
        raise ValueError("entry.png does not start with the PNG signature")
    # First chunk must be IHDR: length(4) type(4) width(4) height(4)
    if data[12:16] != b"IHDR":
        raise ValueError("first PNG chunk is not IHDR")
    width, height = struct.unpack(">II", data[16:24])
    if (width, height) != EXPECTED:
        raise ValueError(f"entry.png is {width}x{height}, expected 1024x1024")
    # IHDR chunk CRC covers type+data (bytes 12..29); stored CRC follows.
    stored_crc, = struct.unpack(">I", data[29:33])
    if binascii.crc32(data[12:29]) & 0xFFFFFFFF != stored_crc:
        raise ValueError("entry.png IHDR CRC mismatch (corrupt header)")
    bit_depth, color_type = data[24], data[25]
    if bit_depth not in (8, 16) or color_type not in (0, 2, 3, 4, 6):
        raise ValueError(f"unexpected PNG bit depth {bit_depth} / color type {color_type}")
    if b"IEND" not in data[-16:]:
        raise ValueError("entry.png has no IEND trailer (truncated?)")
    return width, height, len(data)


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    src = os.path.join(here, "entry.png")
    width, height, size = validate(src)
    out_dir = "/output" if os.path.isdir("/output") or os.access("/", os.W_OK) else os.path.join(here, "output")
    try:
        os.makedirs(out_dir, exist_ok=True)
    except OSError:
        out_dir = os.path.join(here, "output")
        os.makedirs(out_dir, exist_ok=True)
    dest = os.path.join(out_dir, "entry.png")
    shutil.copyfile(src, dest)
    # Verify the copy landed whole: same size and same digest as the source.
    with open(src, "rb") as fh:
        src_digest = hashlib.sha256(fh.read()).hexdigest()
    with open(dest, "rb") as fh:
        dest_data = fh.read()
    if len(dest_data) != size or hashlib.sha256(dest_data).hexdigest() != src_digest:
        raise IOError(f"copy to {dest} did not verify (size/digest mismatch)")
    print(f"wrote {dest}: {width}x{height}, {size} bytes, sha256 {src_digest[:12]}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
