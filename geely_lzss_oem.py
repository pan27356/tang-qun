#!/usr/bin/env python3
"""
Geely OEM LZSS (Method #1) - faithful port of lzss_comp.c / lzss_decomp.c.

Reference: Geely Base Tech SWRS 4.7.3.1.5.1
  - Mark Nelson bit-stream LZSS
  - Window 1024, lookahead 17 (16 + BREAK_EVEN)
  - Binary search tree for match selection (byte-identical to host tool)

Usage:
  python geely_lzss_oem.py compress <input.bin> <output.lz>
  python geely_lzss_oem.py decompress <input.lz> <output.bin>
"""

from __future__ import annotations

import sys
from dataclasses import dataclass
from typing import List

INDEX_BIT_COUNT = 10
LENGTH_BIT_COUNT = 4
WINDOW_SIZE = 1 << INDEX_BIT_COUNT
BREAK_EVEN = (1 + INDEX_BIT_COUNT + LENGTH_BIT_COUNT) // 9
END_OF_STREAM = 0
RAW_LOOK_AHEAD_SIZE = 1 << LENGTH_BIT_COUNT
LOOK_AHEAD_SIZE = RAW_LOOK_AHEAD_SIZE + BREAK_EVEN
TREE_ROOT = WINDOW_SIZE
UNUSED = 0
END_OF_INPUT_STREAM = 256


def mod_window(a: int) -> int:
    return a & (WINDOW_SIZE - 1)


class BitWriter:
    """MSB-first bit output (Mark Nelson / Geely bitio)."""

    def __init__(self) -> None:
        self.buf = bytearray()
        self.rack = 0
        self.mask = 0x80

    def output_bit(self, bit_val: int) -> None:
        self.output_bits(bit_val, 1)

    def output_bits(self, data_value: int, number_of_bits: int) -> None:
        mask = 1 << (number_of_bits - 1)
        while mask:
            if data_value & mask:
                self.rack |= self.mask
            self.mask >>= 1
            if self.mask == 0:
                self.buf.append(self.rack)
                self.rack = 0
                self.mask = 0x80
            mask >>= 1

    def finish(self) -> bytes:
        if self.mask != 0x80:
            self.buf.append(self.rack)
        return bytes(self.buf)


class BitReader:
    def __init__(self, data: bytes) -> None:
        self.data = data
        self.idx = 0
        self.rack = 0
        self.mask = 0

    def _fill(self) -> bool:
        if self.idx >= len(self.data):
            return False
        self.rack = self.data[self.idx]
        self.idx += 1
        self.mask = 0x80
        return True

    def input_bits(self, number_of_bits: int) -> int:
        value = 0
        for _ in range(number_of_bits):
            if self.mask == 0:
                if not self._fill():
                    raise ValueError('unexpected end of compressed stream')
            if self.rack & self.mask:
                value = (value << 1) | 1
            else:
                value <<= 1
            self.mask >>= 1
        return value

    def input_bit(self) -> int:
        return self.input_bits(1)


@dataclass
class TreeNode:
    parent: int = UNUSED
    small_child: int = UNUSED
    large_child: int = UNUSED


class LzssCompressor:
    """Port of lzss_comp.c tree-based compressor."""

    def __init__(self) -> None:
        self.window: List[int] = [0] * WINDOW_SIZE
        self.tree: List[TreeNode] = [TreeNode() for _ in range(WINDOW_SIZE + 1)]

    def init_tree(self, root_child: int) -> None:
        self.tree[TREE_ROOT].parent = UNUSED
        self.tree[TREE_ROOT].small_child = UNUSED
        self.tree[TREE_ROOT].large_child = root_child
        self.tree[root_child].parent = TREE_ROOT
        self.tree[root_child].large_child = UNUSED
        self.tree[root_child].small_child = UNUSED

    def contract_node(self, old_node: int, new_node: int) -> None:
        self.tree[new_node].parent = self.tree[old_node].parent
        parent = self.tree[old_node].parent
        if self.tree[parent].large_child == old_node:
            self.tree[parent].large_child = new_node
        else:
            self.tree[parent].small_child = new_node
        self.tree[old_node].parent = UNUSED
        self.tree[old_node].small_child = UNUSED
        self.tree[old_node].large_child = UNUSED

    def replace_node(self, old_node: int, new_node: int) -> None:
        parent = self.tree[old_node].parent
        if self.tree[parent].small_child == old_node:
            self.tree[parent].small_child = new_node
        else:
            self.tree[parent].large_child = new_node
        self.tree[new_node] = TreeNode(
            parent=self.tree[old_node].parent,
            small_child=self.tree[old_node].small_child,
            large_child=self.tree[old_node].large_child,
        )
        if self.tree[new_node].small_child != UNUSED:
            self.tree[self.tree[new_node].small_child].parent = new_node
        if self.tree[new_node].large_child != UNUSED:
            self.tree[self.tree[new_node].large_child].parent = new_node
        self.tree[old_node].parent = UNUSED
        self.tree[old_node].small_child = UNUSED
        self.tree[old_node].large_child = UNUSED

    def find_next_node(self, node: int) -> int:
        nxt = self.tree[node].small_child
        while self.tree[nxt].large_child != UNUSED:
            nxt = self.tree[nxt].large_child
        return nxt

    def delete_node(self, node: int) -> None:
        if node == UNUSED:
            return
        if self.tree[node].parent == UNUSED:
            return
        if self.tree[node].large_child == UNUSED:
            self.contract_node(node, self.tree[node].small_child)
        elif self.tree[node].small_child == UNUSED:
            self.contract_node(node, self.tree[node].large_child)
        else:
            repl_node = self.find_next_node(node)
            self.contract_node(repl_node, self.tree[repl_node].small_child)
            self.replace_node(node, repl_node)

    def add_node(self, new_node: int) -> tuple[int, int]:
        """Returns (match_len, match_pos)."""
        if new_node == END_OF_STREAM:
            return 0, 0

        test_node = self.tree[TREE_ROOT].large_child
        match_len = 0
        match_pos = 0
        match_done = False

        while not match_done:
            i = 0
            delta = 0
            while i < LOOK_AHEAD_SIZE and delta == 0:
                delta = (
                    self.window[mod_window(new_node + i)]
                    - self.window[mod_window(test_node + i)]
                )
                i += 1
            if delta != 0:
                i -= 1

            if i >= match_len:
                match_len = i
                match_pos = test_node
                if match_len >= LOOK_AHEAD_SIZE:
                    self.replace_node(test_node, new_node)
                    return match_len, match_pos

            if delta >= 0:
                child_ref = 'large_child'
            else:
                child_ref = 'small_child'

            child = getattr(self.tree[test_node], child_ref)
            if child == UNUSED:
                setattr(self.tree[test_node], child_ref, new_node)
                self.tree[new_node].parent = test_node
                self.tree[new_node].large_child = UNUSED
                self.tree[new_node].small_child = UNUSED
                return match_len, match_pos

            test_node = child

        return match_len, match_pos

    def compress_data(self, data: bytes) -> bytes:
        out_buf = BitWriter()
        src_idx = 0
        src_len = len(data)

        def input_byte() -> int:
            nonlocal src_idx
            if src_idx >= src_len:
                return END_OF_INPUT_STREAM
            val = data[src_idx]
            src_idx += 1
            return val

        win_pos = 1
        ahead_bytes = 0
        match_len = 0
        match_pos = 0
        eos_reached = False

        while ahead_bytes < LOOK_AHEAD_SIZE and not eos_reached:
            in_byte = input_byte()
            if in_byte == END_OF_INPUT_STREAM:
                eos_reached = True
            else:
                self.window[win_pos + ahead_bytes] = in_byte
                ahead_bytes += 1

        self.init_tree(win_pos)

        while ahead_bytes > 0:
            if match_len > ahead_bytes:
                match_len = ahead_bytes

            if match_len <= BREAK_EVEN:
                repl_cnt = 1
                out_buf.output_bit(1)
                out_buf.output_bits(self.window[win_pos], 8)
            else:
                out_buf.output_bit(0)
                out_buf.output_bits(match_pos, INDEX_BIT_COUNT)
                out_buf.output_bits(match_len - (BREAK_EVEN + 1), LENGTH_BIT_COUNT)
                repl_cnt = match_len

            for _ in range(repl_cnt):
                self.delete_node(mod_window(win_pos + LOOK_AHEAD_SIZE))
                in_byte = input_byte()
                if in_byte == END_OF_INPUT_STREAM:
                    ahead_bytes -= 1
                else:
                    self.window[mod_window(win_pos + LOOK_AHEAD_SIZE)] = in_byte

                win_pos = mod_window(win_pos + 1)
                if ahead_bytes != 0:
                    match_len, match_pos = self.add_node(win_pos)

        out_buf.output_bit(0)
        out_buf.output_bits(END_OF_STREAM, INDEX_BIT_COUNT)
        return out_buf.finish()


def expand_data(data: bytes) -> bytes:
    """Port of lzss_decomp.c LZSS_ExpandData."""
    window = [0] * WINDOW_SIZE
    win_pos = 1
    out = bytearray()
    br = BitReader(data)
    eos_reached = False

    while not eos_reached:
        if br.input_bit() == 1:
            out_byte = br.input_bits(8)
            out.append(out_byte)
            window[win_pos] = out_byte
            win_pos = mod_window(win_pos + 1)
        else:
            match_pos = br.input_bits(INDEX_BIT_COUNT)
            if match_pos == END_OF_STREAM:
                eos_reached = True
            else:
                match_len = br.input_bits(LENGTH_BIT_COUNT)
                match_len = match_len + (BREAK_EVEN + 1)
                for i in range(match_len):
                    out_byte = window[mod_window(match_pos + i)]
                    out.append(out_byte)
                    window[win_pos] = out_byte
                    win_pos = mod_window(win_pos + 1)

    return bytes(out)


def compress(data: bytes) -> bytes:
    return LzssCompressor().compress_data(data)


def decompress(data: bytes) -> bytes:
    return expand_data(data)


def main() -> None:
    if len(sys.argv) != 4:
        print('Usage:')
        print('  geely_lzss_oem.py compress <input.bin> <output.lz>')
        print('  geely_lzss_oem.py decompress <input.lz> <output.bin>')
        sys.exit(1)

    mode = sys.argv[1]
    in_path = sys.argv[2]
    out_path = sys.argv[3]

    with open(in_path, 'rb') as f:
        raw = f.read()

    if mode == 'compress':
        result = compress(raw)
    elif mode == 'decompress':
        result = decompress(raw)
    else:
        print('Mode must be compress or decompress')
        sys.exit(1)

    with open(out_path, 'wb') as f:
        f.write(result)

    print(f'{mode}: {len(raw)} bytes -> {len(result)} bytes')


if __name__ == '__main__':
    main()
