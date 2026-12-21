#!/usr/bin/env python3
"""Exit 0 if the first version argument is newer than the second, else exit 1.

Handles release tags such as 16.0, 16.0.1, 16.1 and pre-releases such as
16.0-RC3 or 16.1.0-beta2. A final release is newer than its pre-releases.
"""

import re
import sys


def parse_version(value):
    value = value.strip()
    if value.startswith("v"):
        value = value[1:]
    release, sep, prerelease = value.partition("-")
    numbers = [int(part) for part in re.findall(r"\d+", release)]
    while len(numbers) < 3:
        numbers.append(0)
    prerelease_parts = []
    if sep:
        for part in re.split(r"[.-]", prerelease):
            if part.isdigit():
                prerelease_parts.append((0, int(part), ""))
            else:
                prerelease_parts.append((1, 0, part.lower()))
    return numbers, sep != "", prerelease_parts


def is_newer(candidate, current):
    cand_release, cand_pre, cand_pre_parts = parse_version(candidate)
    cur_release, cur_pre, cur_pre_parts = parse_version(current)
    if cand_release != cur_release:
        for a, b in zip(cand_release, cur_release):
            if a != b:
                return a > b
    if cand_pre != cur_pre:
        return not cand_pre
    return cand_pre_parts > cur_pre_parts


if __name__ == "__main__":
    if len(sys.argv) != 3:
        print("usage: version_gt.py NEW OLD", file=sys.stderr)
        sys.exit(2)
    sys.exit(0 if is_newer(sys.argv[1], sys.argv[2]) else 1)
