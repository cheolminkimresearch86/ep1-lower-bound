#!/usr/bin/env python3
"""Run the pinned Palomar source, metadata, toolchain and configuration parsers."""
import argparse
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys
import tomllib

PIN = '952cc3697b3f335c6cc0c21932e55ee92921dd35'
PROJECT = Path(__file__).resolve().parents[1]


def preflight(verifier, project):
    git = ['git', '-C', str(verifier)]
    if subprocess.check_output([*git, 'rev-parse', 'HEAD'], text=True).strip() != PIN:
        raise ValueError('PalomarSubmission commit mismatch')
    if subprocess.check_output([*git, 'status', '--porcelain', '--untracked-files=normal'], text=True).strip():
        raise ValueError('PalomarSubmission checkout has local changes')
    sys.dont_write_bytecode = True
    sys.path.insert(0, str(verifier))
    from scripts import submission_contract, verify_submission
    from scripts.source_requirements import inspect_lean_sources

    toolchain = (project / 'lean-toolchain').read_text().strip()
    tag = verify_submission.supported_toolchain(toolchain)
    config = verify_submission.load_comparator_config(project / 'comparator.json')
    metadata = submission_contract.load_formalization_metadata(project / 'formalization.yaml')
    provenance = submission_contract.normalized_provenance(metadata)
    license_path = verify_submission.repository_license_file(project)
    report, issues = inspect_lean_sources(project)
    if issues:
        raise ValueError([str(issue) for issue in issues])
    if sum((project / name).exists() for name in ['lakefile.toml', 'lakefile.lean']) != 1:
        raise ValueError('expected exactly one Lake configuration')
    lakefile = tomllib.loads((project / 'lakefile.toml').read_text())
    lock = json.loads((project / 'lake-manifest.json').read_text())
    challenge = project / verify_submission.module_source_suffix(config['challenge_module'])
    solution = project / verify_submission.module_source_suffix(config['solution_module'])
    for path in [challenge, solution]:
        if path.is_symlink() or not path.is_file():
            raise ValueError(f'expected regular module source: {path.name}')
    size = challenge.stat().st_size
    lines = len(challenge.read_text(encoding='utf-8').splitlines())
    if size > verify_submission.MAX_CHALLENGE_BYTES or lines > verify_submission.MAX_CHALLENGE_LINES:
        raise ValueError('challenge exceeds the registry hard limit')

    return {'check': 'local static preflight', 'official_verifier': PIN, 'toolchain_tag': tag,
            'project': metadata['project']['name'], 'repository_role': provenance['repository_role'],
            'metadata_version': metadata['version'], 'declared_license': metadata['project']['license'],
            'license_filename': license_path.name, 'license_file_sha256': sha256(license_path.read_bytes()).hexdigest(),
            'source_check': report, 'compared_theorems': config['theorem_names'],
            'deliberate_definition_holes': config.get('definition_names', []), 'permitted_axioms': config['permitted_axioms'],
            'lake_project': lakefile['name'], 'locked_packages': len(lock['packages']),
            'challenge': {'bytes': size, 'lines': lines, 'preferred_dimensions': size <= 32768 and lines <= 300},
            'requires_separate_execution': ['compiler import closure', 'Lean kernel', 'Comparator', 'NanoDa', 'con-ron', 'registry adjudication']}


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('verifier', type=Path, help='unmodified pinned PalomarRegistry/PalomarSubmission checkout')
    args = parser.parse_args()
    print(json.dumps(preflight(args.verifier.resolve(), PROJECT), indent=2, ensure_ascii=False))
