#!/usr/bin/env python3
"""smali 调用一致性检查：防止 invoke-direct/virtual/static 与目标方法访问标志不符。

这类不一致不会被汇编器发现，但真机会抛 IncompatibleClassChangeError。
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SMALI = ROOT / 'smali'

DECL = re.compile(r'^\.method\s+(.+?)\s+([^\s(]+)(\([^)]*\)\S+)\s*$')
CLASS = re.compile(r'^\.class\s+.*?(L[^;\s]+;)')
CALL = re.compile(r'\binvoke-(direct|virtual|interface|static|super)(?:/range)?\s+\{[^}]*\},\s*(\S+?);->([^\s(]+)(\([^)]*\)\S+)')


def collect():
    decls = {}
    calls = []
    for path in SMALI.rglob('*.smali'):
        text = path.read_text(encoding='utf-8', errors='replace')
        m = CLASS.search(text)
        if not m:
            continue
        cls = m.group(1)
        for line in text.splitlines():
            dm = DECL.match(line.strip())
            if dm:
                acc, name, sig = dm.group(1), dm.group(2), dm.group(3)
                decls[(cls, name + sig)] = (acc, path.name)
                continue
            cm = CALL.search(line)
            if cm:
                op, tcls, tname, tsig = cm.groups()
                calls.append((op, tcls + ';', tname + tsig, path.name, line.strip()))
    return decls, calls


def main():
    decls, calls = collect()
    problems = []
    for op, tcls, key, src, line in calls:
        hit = decls.get((tcls, key))
        if not hit:
            continue
        acc = hit[0].lower()
        is_private = 'private' in acc
        is_static = ' static' in ' ' + acc
        is_ctor = key.startswith('<init>')
        if op == 'direct':
            if not (is_private or is_ctor):
                problems.append(f'{src}: invoke-direct 指向非 private 方法 {tcls}->{key} ({acc})')
        elif op in ('virtual', 'interface'):
            if is_private and not is_ctor:
                problems.append(f'{src}: invoke-{op} 指向 private 方法 {tcls}->{key}')
            if is_static:
                problems.append(f'{src}: invoke-{op} 指向 static 方法 {tcls}->{key}')
        elif op == 'static':
            if not is_static:
                problems.append(f'{src}: invoke-static 指向非 static 方法 {tcls}->{key} ({acc})')
    if problems:
        for p in problems:
            print('FAIL', p)
        print(f'{len(problems)} 处调用/访问标志不一致')
        return 1
    print(f'smali 调用一致性通过（{len(decls)} 个方法，{len(calls)} 个调用点）')
    return 0


if __name__ == '__main__':
    sys.exit(main())
