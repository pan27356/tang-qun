#!/usr/bin/env python3
"""LZSS compress - pairs with lzss_decompress.py / lzss_decompress_stream.c"""

import sys

N = 4096
F = 16
THRESHOLD = 2


def compress(data: bytes) -> bytes:
    in_len = len(data)
    if in_len == 0:
        return b''

    ring = bytearray(b' ' * (N + F - 1))
    r = N - F
    pos = 0
    filled = 0

    out = bytearray()
    code_buf = bytearray(17)
    code_buf[0] = 0
    code_buf_ptr = 1
    mask = 1

    def put_ring(c: int) -> None:
        nonlocal r
        ring[r] = c
        if r < F - 1:
            ring[r + N] = c
        r = (r + 1) & (N - 1)

    def find_match() -> tuple[int, int]:
        max_len = min(F, in_len - pos)
        if max_len <= THRESHOLD:
            return 0, 0

        best_pos = 0
        best_len = 0
        search = min(filled, N - 1)

        for i in range(1, search + 1):
            src = (r - i) & (N - 1)
            length = 0
            while (
                length < max_len
                and ring[(src + length) & (N - 1)] == data[pos + length]
            ):
                length += 1
            if length > best_len:
                best_len = length
                best_pos = src
                if best_len == F:
                    break

        return best_pos, best_len

    def flush_code_buf() -> None:
        nonlocal code_buf_ptr, mask
        out.extend(code_buf[:code_buf_ptr])
        code_buf[0] = 0
        code_buf_ptr = 1
        mask = 1

    while pos < in_len:
        c = data[pos]
        match_pos, match_len = find_match()

        if match_len <= THRESHOLD:
            code_buf[0] |= mask
            code_buf[code_buf_ptr] = c
            code_buf_ptr += 1
            put_ring(c)
            pos += 1
            filled += 1
        else:
            code_buf[code_buf_ptr] = match_pos & 0xFF
            code_buf_ptr += 1
            code_buf[code_buf_ptr] = ((match_pos >> 4) & 0xF0) | (match_len - (THRESHOLD + 1))
            code_buf_ptr += 1

            for _ in range(match_len):
                if pos >= in_len:
                    break
                c = data[pos]
                put_ring(c)
                pos += 1
                filled += 1

        mask = (mask << 1) & 0xFF
        if mask == 0:
            flush_code_buf()

    if code_buf_ptr > 1:
        if mask > 1:
            code_buf[0] |= (~(mask - 1)) & 0xFF
        flush_code_buf()

    return bytes(out)


def main():
    if len(sys.argv) != 3:
        print('Usage: lzss_compress.py <input.bin> <output.lz>')
        sys.exit(1)

    with open(sys.argv[1], 'rb') as f:
        data = f.read()

    comp = compress(data)

    with open(sys.argv[2], 'wb') as f:
        f.write(comp)

    print(f'Original:   {len(data)} bytes')
    print(f'Compressed: {len(comp)} bytes')
    if len(data) > 0:
        print(f'Ratio:      {len(comp) / len(data):.3f}')


if __name__ == '__main__':
    main()
