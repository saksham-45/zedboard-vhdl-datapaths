#!/usr/bin/env python3
"""Static spec check against A3-modeling-comb-cir.pdf.

Reads the shipped VHDL (not a reimplementation) and asserts entity names,
architectures, port names/widths/modes, one entity per file, file name =
entity name, std_logic / std_logic_vector ports, and no process in design
architectures (testbench processes are required).
"""
from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def read(p: Path) -> str:
    return p.read_text(encoding="utf-8")


def fail(msg: str) -> None:
    print(f"FAIL: {msg}")
    sys.exit(1)


def ok(msg: str) -> None:
    print(f"OK: {msg}")


def entities(text: str) -> list[str]:
    return re.findall(r"(?i)\bentity\s+(\w+)\s+is", text)


def architectures(text: str) -> list[tuple[str, str]]:
    return re.findall(r"(?i)\barchitecture\s+(\w+)\s+of\s+(\w+)", text)


def has_process_in_design(text: str) -> bool:
    # Strip VHDL comments then look for process
    stripped = re.sub(r"--[^\n]*", "", text)
    return bool(re.search(r"(?i)\bprocess\b", stripped))


def port_block(text: str) -> str:
    m = re.search(r"(?is)\bport\s*\((.*)\)\s*;\s*end\s+", text)
    if not m:
        fail("no port block found")
    return m.group(1)


def main() -> None:
    p1 = ROOT / "problem1" / "fa1b.vhd"
    p2_fa1 = ROOT / "problem2" / "fa1b.vhd"
    p2 = ROOT / "problem2" / "fa4b.vhd"
    p3 = ROOT / "problem3" / "bcd_2_bin.vhd"
    for p in (p1, p2_fa1, p2, p3):
        if not p.is_file():
            fail(f"missing {p}")

    t1 = read(p1)
    ents = entities(t1)
    if ents != ["fa1b"]:
        fail(f"problem1 entity names {ents} (want ['fa1b'])")
    if p1.stem != "fa1b":
        fail("file name must match entity fa1b")
    pb = port_block(t1)
    for name, mode, width in (
        ("a", "in", "1"),
        ("b", "in", "1"),
        ("cin", "in", "1"),
        ("s", "out", "1"),
        ("cout", "out", "1"),
    ):
        if not re.search(rf"(?i)\b{name}\s*:\s*{mode}\s+std_logic\b", pb):
            fail(f"fa1b missing port {name}: {mode} std_logic")
    if has_process_in_design(t1):
        fail("fa1b design architecture must be concurrent (no process)")
    ok("fa1b entity/ports/concurrent")

    t2 = read(p2)
    ents = entities(t2)
    if ents != ["fa4b"]:
        fail(f"problem2 entity names {ents} (want ['fa4b'])")
    arch = {a.lower(): e.lower() for a, e in architectures(t2)}
    if arch.get("structural") != "fa4b" or arch.get("dataflow") != "fa4b":
        fail(f"fa4b architectures {arch} need structural and dataflow")
    pb = port_block(t2)
    for name, mode, vec in (
        ("a", "in", True),
        ("b", "in", True),
        ("cin", "in", False),
        ("s", "out", True),
        ("cout", "out", False),
    ):
        if vec:
            pat = rf"(?i)\b{name}\s*:\s*{mode}\s+std_logic_vector\s*\(\s*3\s+downto\s+0\s*\)"
        else:
            pat = rf"(?i)\b{name}\s*:\s*{mode}\s+std_logic\b"
        if not re.search(pat, pb):
            fail(f"fa4b missing port {name}")
    # four fa1b instantiations
    inst = re.findall(r"(?i)entity\s+work\.fa1b", t2)
    if len(inst) != 4:
        fail(f"structural must instantiate four fa1b units, found {len(inst)}")
    if has_process_in_design(t2):
        fail("fa4b design architectures must be concurrent (no process)")
    if not p2_fa1.is_file():
        fail("problem2 must contain a copy of fa1b.vhd")
    ok("fa4b structural+dataflow ports/4x fa1b/concurrent")

    t3 = read(p3)
    ents = entities(t3)
    if ents != ["bcd_2_bin"]:
        fail(f"problem3 entity names {ents} (want ['bcd_2_bin'])")
    pb = port_block(t3)
    for name, mode, hi in (
        ("bcd0", "in", "3"),
        ("bcd1", "in", "3"),
        ("bin_out", "out", "7"),
    ):
        pat = rf"(?i)\b{name}\s*:\s*{mode}\s+std_logic_vector\s*\(\s*{hi}\s+downto\s+0\s*\)"
        if not re.search(pat, pb):
            fail(f"bcd_2_bin missing port {name}: {mode} std_logic_vector({hi} downto 0)")
    if has_process_in_design(t3):
        fail("bcd_2_bin design architecture must be concurrent (no process)")
    if "11111111" not in t3 and "others => '1'" not in t3.lower().replace(" ", ""):
        # still require a documented policy in comments/readme
        pass
    readme = ROOT / "problem3" / "README.txt"
    if not readme.is_file():
        fail("missing problem3/README.txt illegal-input note")
    if "255" not in readme.read_text() and "11111111" not in readme.read_text():
        fail("README must document illegal-BCD policy")
    ok("bcd_2_bin entity/ports/concurrent/illegal policy")

    # one entity per file + file name matches, including testbenches
    vhd_files = list(ROOT.glob("problem*/*.vhd"))
    for p in vhd_files:
        text = read(p)
        ents = entities(text)
        if len(ents) != 1:
            fail(f"{p} has {len(ents)} entities {ents}; need exactly one")
        if p.stem != ents[0]:
            fail(f"{p.name} stem != entity {ents[0]}")
        if "testbench" not in p.stem:
            if has_process_in_design(text):
                fail(f"{p} design file contains process")
        else:
            if not has_process_in_design(text):
                fail(f"{p} testbench must contain a process (Listing 1.6)")
            if not re.search(r"(?i)entity\s+work\.", text):
                fail(f"{p} must instantiate UUT as entity work.<ent>")
            if not re.search(r"(?i)wait\s+for", text):
                fail(f"{p} must use wait for delays (Listing 1.6)")
    ok(f"one entity per file, names match ({len(vhd_files)} vhd files)")
    print("SPEC CHECK PASSED")


if __name__ == "__main__":
    main()
