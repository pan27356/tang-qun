#!/usr/bin/env python3
"""LZSS decompress - matches lzss_decompress_stream.c logic."""

import sys

N = 4096
F = 16
THRESHOLD = 2


def decompress(data: bytes) -> bytes:
    if not data:
        return b''

    ring = bytearray(b' ' * (N + F - 1))
    r = N - F
    out = bytearray()

    src = 0
    in_len = len(data)
    flags = 0

    while True:
        if (flags & 0x100) == 0:
            if src >= in_len:
                break
            flags = data[src] | 0xFF00
            src += 1

        if flags & 1:
            if src >= in_len:
                break
            c = data[src]
            src += 1
            out.append(c)
            ring[r] = c
            if r < F - 1:
                ring[r + N] = c
            r = (r + 1) & (N - 1)
        else:
            if src + 2 > in_len:
                break
            i = data[src]
            j = data[src + 1]
            src += 2

            pos = i | ((j & 0xF0) << 4)
            length = (j & 0x0F) + THRESHOLD + 1

            for _ in range(length):
                c = ring[pos]
                out.append(c)
                ring[r] = c
                if r < F - 1:
                    ring[r + N] = c
                r = (r + 1) & (N - 1)
                pos = (pos + 1) & (N - 1)

        flags >>= 1

    return bytes(out)


def main():
    if len(sys.argv) != 3:
        print('Usage: lzss_decompress.py <input.lz> <output.bin>')
        sys.exit(1)

    with open(sys.argv[1], 'rb') as f:
        comp = f.read()

    try:
        raw = decompress(comp)
    except ValueError as exc:
        print(f'Error: {exc}')
        sys.exit(1)

    with open(sys.argv[2], 'wb') as f:
        f.write(raw)

    print(f'Compressed: {len(comp)} bytes')
    print(f'Original:   {len(raw)} bytes')


if __name__ == '__main__':
    main()
