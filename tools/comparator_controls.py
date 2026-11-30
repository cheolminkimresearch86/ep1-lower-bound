#!/usr/bin/env python3
"""Run three isolated, core-only controls with the pinned Lake Comparator."""
import argparse
from datetime import datetime, timezone
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys

PIN = '611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9'
TOOLCHAIN = 'leanprover/lean4:v4.36.0'
HEADER = 'module\npublic section\n'
CLAIM = 'theorem EP1Control.statement : (37 : Nat) = 37 := '
CASES = {
    'matching': (CLAIM + 'rfl\n', None),
    'wrong-number': ('theorem EP1Control.statement : (38 : Nat) = 38 := rfl\n',
                     'statement do not match'),
    'extra-axiom': ('axiom EP1Control.extra : False\n' + CLAIM + 'EP1Control.extra.elim\n',
                   'Illegal axiom detected'),
}


def run(out):
    lean = shutil.which('lean')
    if not lean or subprocess.check_output([lean, '--githash'], text=True).strip() != PIN:
        raise RuntimeError('put Lean 4.36.0 at the front of PATH')
    prefix = Path(subprocess.check_output([lean, '--print-prefix'], text=True).strip())
    for tool in ['lake', 'leanexport', 'leanchecker', 'nanoda_bin', 'con-ron']:
        if not os.access(prefix / 'bin' / tool, os.X_OK):
            raise RuntimeError(f'missing toolchain executable {tool}')
    out.mkdir(parents=True, exist_ok=False)
    env = os.environ.copy()
    env.pop('LEAN_PATH', None)
    env['PATH'] = str(prefix / 'bin') + os.pathsep + env['PATH']
    cfg = dict(challenge_module='Challenge', solution_module='Solution', theorem_names=['EP1Control.statement'],
               definition_names=[], permitted_axioms=['propext', 'Quot.sound', 'Classical.choice'],
               external_kernels={'nanoda': [str(prefix / 'bin/nanoda_bin')], 'con-ron': [str(prefix / 'bin/con-ron')]})
    rows = []
    for name,(body,reason) in CASES.items():
        case = out / name
        case.mkdir()
        (case / 'lean-toolchain').write_text(TOOLCHAIN + '\n')
        (case / 'lakefile.toml').write_text(
            'name = "CheckControl"\n\n[[lean_lib]]\nname = "Challenge"\n\n[[lean_lib]]\nname = "Solution"\n')
        (case / 'Challenge.lean').write_text(HEADER + CLAIM + 'by sorry\n')
        (case / 'Solution.lean').write_text(HEADER + body)
        (case / 'comparator-local.json').write_text(json.dumps(cfg, indent=2)+'\n')
        lake = str(prefix / 'bin/lake')
        # The 4.36 comparator requires a committed or pre-created manifest,
        # including for a project that depends only on Lean core.
        setup = subprocess.run([lake, 'update'], cwd=case, env=env, capture_output=True, text=True)
        (case / 'prepare-manifest.log').write_text(setup.stdout + setup.stderr)
        if setup.returncode or not (case / 'lake-manifest.json').is_file():
            raise RuntimeError(f'{name}: could not prepare the core-only manifest')
        command = [lake, 'comparator', '--config', 'comparator-local.json']
        result = subprocess.run(command, cwd=case, env=env, stdout=subprocess.PIPE,
                                stderr=subprocess.STDOUT, text=True)
        (case / 'comparator.log').write_text(result.stdout)
        if reason:
            if result.returncode != 1 or reason.lower() not in result.stdout.lower():
                raise RuntimeError(f'{name}: expected the specific semantic rejection {reason!r}; see {case}/comparator.log')
        else:
            if result.returncode != 0:
                raise RuntimeError(f'{name}: matching pair did not pass; see {case}/comparator.log')
            for marker in ['Lean default kernel accepts the solution', 'nanoda kernel accepts the solution', 'con-ron kernel accepts the solution']:
                if marker.lower() not in result.stdout.lower():
                    raise RuntimeError(f'{name}: missing acceptance marker {marker}')
        rows.append(dict(control=name, returncode=result.returncode, required_rejection=reason))
    report = {'lean_commit': PIN, 'utc': datetime.now(timezone.utc).isoformat(), 'controls': rows,
              'scope': 'tiny core-only Comparator fixtures, independent of the EP1 proof build'}
    (out / 'results.json').write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('output', type=Path, help='new directory for all fixtures and transcripts')
    args=parser.parse_args()
    run(args.output.resolve())
