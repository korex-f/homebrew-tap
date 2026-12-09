#!/usr/bin/env python3
"""Point Formula/qamus.rb at a qamus release.

usage: bump.py <version> <SHA256SUMS file> <formula>

Rewrites every release URL to <version> and the sha256 on the line after each
url from the release's SHA256SUMS. Fails if a tarball is missing from the sums.
"""
import re
import sys

version, sums_path, formula_path = sys.argv[1:4]
if not re.fullmatch(r"\d+\.\d+\.\d+", version):
    sys.exit(f"bad version: {version!r}")

sums = {}
for line in open(sums_path, encoding="utf-8"):
    parts = line.split()
    if len(parts) == 2 and re.fullmatch(r"[0-9a-f]{64}", parts[0]):
        sums[parts[1].lstrip("*")] = parts[0]

url_re = re.compile(
    r'(url "https://github\.com/korex-f/qamus/releases/download/)v[^/]+/qamus-[^-]+-([A-Za-z0-9_-]+)\.tar\.gz"'
)
lines = open(formula_path, encoding="utf-8").read().split("\n")
out, pending, count = [], None, 0
for line in lines:
    m = url_re.search(line)
    if m:
        target = m.group(2)
        name = f"qamus-{version}-{target}.tar.gz"
        if name not in sums:
            sys.exit(f"{name} is not in SHA256SUMS")
        line = url_re.sub(rf'\g<1>v{version}/{name}"', line)
        pending = sums[name]
        count += 1
    elif pending and line.strip().startswith("sha256 "):
        line = re.sub(r'sha256 "[0-9a-f]+"', f'sha256 "{pending}"', line)
        pending = None
    out.append(line)

if count != 4 or pending:
    sys.exit(f"expected 4 url/sha256 pairs, found {count}")
open(formula_path, "w", encoding="utf-8").write("\n".join(out))
print(f"qamus.rb -> {version}")
