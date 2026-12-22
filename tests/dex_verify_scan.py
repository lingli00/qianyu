#!/usr/bin/env python3
"""DEX 指令级静态校验（不依赖设备）。

检查两类会导致类加载 VerifyError 的问题：
1. 指令里引用的 v 寄存器 >= 该方法声明的 registers；
2. invoke-*/range 的窗口宽度 != 目标方法参数宽度（非 static 含 this）。

用法: python3 tests/dex_verify_scan.py out/classes.dex
"""
import re
import subprocess
import sys


def parse_args_from_sig(sig):
    """从 '(ILjava/lang/String;IILjava/lang/String;)V' 数出参数占几个寄存器。"""
    body = sig[1:sig.rindex(')')]
    n = 0
    i = 0
    while i < len(body):
        c = body[i]
        if c == '[':
            i += 1
            while i < len(body) and body[i] == '[':
                i += 1
            if i < len(body) and body[i] == 'L':
                i = body.index(';', i) + 1
            else:
                i += 1
            n += 1
        elif c == 'L':
            i = body.index(';', i) + 1
            n += 1
        elif c in 'JD':
            i += 1
            n += 2
        else:
            i += 1
            n += 1
    return n


def is_static(dump_lines, idx):
    for j in range(idx, min(idx + 8, len(dump_lines))):
        if 'access' in dump_lines[j] and 'static' in dump_lines[j]:
            return True
    return False


def scan(path):
    out = subprocess.run(['dexdump', '-d', path], capture_output=True).stdout.decode('utf-8', 'replace')
    lines = out.splitlines()
    problems = []
    regs = None
    ins = None
    cur = None
    static = False
    for i, line in enumerate(lines):
        s = line.strip()
        m = re.match(r"name\s+:\s+'([^']+)'", s)
        if m:
            cur = m.group(1)
            regs = ins = None
            static = False
            continue
        m = re.match(r'registers\s+:\s+(\d+)', s)
        if m:
            regs = int(m.group(1))
            continue
        m = re.match(r'ins\s+:\s+(\d+)', s)
        if m:
            ins = int(m.group(1))
            continue
        if 'access' in s and 'static' in s.lower():
            static = True
            continue
        if regs is None or '|' not in line:
            continue
        m = re.search(r'\|[0-9a-f]+:\s+(\S+)\s+(.*)$', line)
        if not m:
            continue
        insn, rest = m.group(1), m.group(2)
        code = rest.split('//')[0]
        clean = re.sub(r'"[^"]*"', '""', code)
        used = [int(x) for x in re.findall(r'\bv(\d+)\b', clean)]
        if ins is not None:
            used += [regs - ins + int(x) for x in re.findall(r'\bp(\d+)\b', clean)]
        for r in used:
            if r >= regs:
                problems.append((cur, regs, ins, insn, f'寄存器 v{r} 越界', line.strip()))
        if '/range' in insn:
            rm = re.search(r'\{([^}]*)\}', clean)
            if not rm:
                continue
            body = rm.group(1)
            if '..' in body:
                nums = [int(x) for x in re.findall(r'v(\d+)', body)]
            else:
                nums = [int(x) for x in re.findall(r'v(\d+)', body)]
            if not nums:
                continue
            lo, hi = min(nums), max(nums)
            width = hi - lo + 1
            em = re.search(r':(\(.*\)\S+)$', clean.strip())
            if em:
                nargs = parse_args_from_sig(em.group(1))
                # 目标方法是否 static 未知：允许 nargs 或 nargs+1（含 this）
                if width not in (nargs, nargs + 1):
                    problems.append((cur, regs, ins, insn,
                                     f'range 宽度 {width} 不匹配参数 {nargs}', line.strip()))
            if hi >= regs:
                problems.append((cur, regs, ins, insn, f'range 上界 v{hi} 越界（registers={regs}）', line.strip()))
    return problems


if __name__ == '__main__':
    target = sys.argv[1] if len(sys.argv) > 1 else 'out/classes.dex'
    probs = scan(target)
    if probs:
        for p in probs:
            print(f'FAIL method={p[0]} registers={p[1]} ins={p[2]} insn={p[3]}: {p[4]}')
            print('   ', p[5])
        print(f'{len(probs)} 处指令级问题')
        sys.exit(1)
    print(f'DEX 指令级校验通过：{target}')
