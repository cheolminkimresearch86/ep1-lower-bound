#!/usr/bin/env python3
"""List the public mathlib modules imported by the 80 proofs and their interfaces."""
from pathlib import Path
import re

root = Path(__file__).resolve().parents[1]
pattern = re.compile(r'^public import (Mathlib(?:\.\w+)+)$', re.MULTILINE)
imports = set()
for source in root.glob('*.lean'):
    imports.update(pattern.findall(source.read_text(encoding='utf-8')))
if not imports:
    raise SystemExit('No mathlib imports found.')
print('\n'.join(sorted(imports)))
