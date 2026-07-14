#!/usr/bin/env python3
"""
Geely OEM LZSS wrapper.

For byte-identical output with the host compression tool, this module
delegates to geely_lzss_oem.py (faithful port of lzss_comp.c / lzss_decomp.c).

Usage:
  python geely_lzss.py compress <input.bin> <output.lz>
  python geely_lzss.py decompress <input.lz> <output.bin>
"""

import sys

from geely_lzss_oem import compress, decompress, main as oem_main

__all__ = ['compress', 'decompress']

if __name__ == '__main__':
    oem_main()
