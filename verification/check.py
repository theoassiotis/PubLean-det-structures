"""Check the determinantal source snapshot and its verification interfaces."""

import argparse
import hashlib
import json
from pathlib import Path
import re
import tomllib

from lean_lex import spans, token_hash, self_test

ROOT = Path(__file__).resolve().parents[1]
CHECKSUMS = 'verification/files.sha256'
ALLOWED_AXIOMS = {'propext', 'Classical.choice', 'Quot.sound'}
EXPECTED_NAMES = {'DetComparator.' + name for name in (
    'theorem17', 'theorem220', 'proposition222', 'proposition226',
    'integerGraph', 'infiniteArrayProcess', 'packedPathCorrelations',
)}
IGNORED = {'.lake', '.git', '__pycache__'}

if not __debug__:
    raise SystemExit('Run Python without optimization so the assertions execute.')


def load(name):
    return json.loads((ROOT / name).read_text(encoding='utf-8'))


def digest(data):
    return hashlib.sha256(data).hexdigest()


def payload():
    return {
        p.relative_to(ROOT).as_posix() for p in ROOT.rglob('*')
        if not IGNORED.intersection(p.relative_to(ROOT).parts) and (p.is_file() or p.is_symlink())
    }


def check_files():
    entries = {}
    for line in (ROOT / CHECKSUMS).read_text(encoding='utf-8').splitlines():
        expected, name = line.split('  ', 1)
        path = ROOT / name
        assert re.fullmatch('[0-9a-f]{64}', expected) and name not in entries, name
        assert path.resolve().is_relative_to(ROOT) and path.is_file(), name
        assert not path.is_symlink() and digest(path.read_bytes()) == expected, name
        entries[name] = expected
    expected_files = set(entries) | {CHECKSUMS}
    assert payload() == expected_files, sorted(payload() ^ expected_files)
    assert not (ROOT / '.github').exists()
    return expected_files


def check_sources(files, source):
    inventory = load('verification/lean-sources.json')
    assert set(inventory) == {name for name in files if name.endswith('.lean')}
    local_modules = {
        name.removesuffix('.lean').removeprefix('comparators/').replace('/', '.')
        for name in inventory if not name.startswith('verification/')
    }
    holes = []
    for rel, entry in inventory.items():
        text = (ROOT / rel).read_text(encoding='utf-8')
        assert token_hash(text) == entry['executable_token_sha256'], rel
        pieces = list(spans(text))
        holes.extend((rel, value) for kind, value in pieces
                     if kind == 'identifier' and value in {'sorry', 'admit', 'axiom'})
        code = ''.join('\n' * value.count('\n') if kind == 'comment' else value
                       for kind, value in pieces)
        for match in re.finditer(r'(?m)^(?:(?:public|private|meta)\s+)*import[ \t]+([^\n]+)', code):
            for module in match[1].split():
                assert module.startswith('Mathlib.') or module in local_modules, (rel, module)
    assert holes == [('comparators/Challenge.lean', 'sorry')] * 7, holes
    production = sorted(name for name in inventory
                        if name == 'DetStructures.lean' or name.startswith('DetStructures/'))
    records = ''.join(f"{inventory[name]['executable_token_sha256']}  {name}\n" for name in production)
    assert digest(records.encode()) == source['mathematical_source_sha256']
    return len(inventory), len(production)


def check_dependencies(source):
    packages = load('lake-manifest.json')['packages']
    for package in packages:
        assert package['type'] == 'git' and re.fullmatch('[0-9a-f]{40}', package['rev']), package
        assert re.match(r'https://github\.com/(leanprover|leanprover-community)/', package['url']), package
    assert [{key: item[key] for key in ('name', 'url', 'rev')} for item in packages] == source['external_packages']
    assert source['local_packages'] == []
    assert (ROOT / 'lean-toolchain').read_text().strip() == source['lean']
    config = tomllib.loads((ROOT / 'lakefile.toml').read_text(encoding='utf-8'))
    assert config['defaultTargets'] == ['DetStructures']
    assert [item['name'] for item in config['lean_lib']] == ['DetStructures', 'Challenge', 'Solution']
    assert all(item['srcDir'] == 'comparators' for item in config['lean_lib'][1:])
    assert config['require'] == [{key: packages[0][key] for key in ('name', 'rev')}
                                 | {'git': packages[0]['url']}]


def check_statements():
    ledger = load('verification/statements.json')
    assert {item['declaration'] for item in ledger['statements']} == EXPECTED_NAMES
    config = load('comparators/comparator.json')
    assert set(config['theorem_names']) == EXPECTED_NAMES and len(config['theorem_names']) == 7
    assert set(config['permitted_axioms']) == ALLOWED_AXIOMS
    assert not config.get('definition_names') and not config.get('external_kernels')
    assert (config['challenge_module'], config['solution_module']) == ('Challenge', 'Solution')
    for module in ('Challenge', 'Solution'):
        text = (ROOT / f'comparators/{module}.lean').read_text(encoding='utf-8')
        for statement in ledger['statements']:
            name = statement['declaration'].split('.')[-1]
            match = re.search(r'(?ms)^theorem ' + re.escape(name) + r'\b.*?(?= :=\n)', text)
            assert match and token_hash(match[0]) == statement['signature_token_sha256'], (module, name)
    return ledger


def check_axioms(path, ledger):
    text = Path(path).read_text(encoding='utf-8')
    reports = re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", text, re.S)
    assert not re.search(r'\berror(?:\(|:)|\bsorryAx\b', text)
    for name, raw in reports:
        assert {value.strip() for value in raw.split(',') if value.strip()} <= ALLOWED_AXIOMS, (name, raw)
    assert {name for name, _ in reports} == set(ledger['axiom_targets'])
    print(f'Axiom policy: {len(reports)} declared targets checked.')


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--axiom-log')
    opts = parser.parse_args()
    self_test()
    source = load('verification/source.json')
    files = check_files()
    count, production = check_sources(files, source)
    check_dependencies(source)
    ledger = check_statements()
    print(f'Source snapshot: {len(files) - 1} SHA-256 entries and the manifest checked.')
    print(f'Lean source contracts: {count}, including {production} production modules.')
    print('Local import closure, pinned public packages, seven matched signatures and challenge-only holes checked.')
    if opts.axiom_log:
        check_axioms(opts.axiom_log, ledger)


if __name__ == '__main__':
    main()
