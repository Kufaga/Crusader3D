#!/usr/bin/env python3
"""CR3D-080: read-only requirement snapshot checker (v1.0, stdlib only)."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import sys
from copy import deepcopy

ROOT = Path(__file__).resolve().parents[2]
REGISTRY = ROOT / "docs/ProjectManagement/REQUIREMENTS_REGISTER.json"
BACKLOG = ROOT / "BACKLOG.md"
MATRIX = ROOT / "docs/ProjectManagement/DEPENDENCY_MATRIX.md"


def digest(text):
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def parse(backlog, matrix):
    matches = list(re.finditer(r"^### (CR3D-\d{3}) — (.+)$", backlog, re.M))
    rows = {}
    for i, m in enumerate(matches):
        ident, title = m.groups()
        if ident in rows:
            raise ValueError(f"duplicate Backlog {ident}")
        end = matches[i + 1].start() if i + 1 < len(matches) else len(backlog)
        block = backlog[m.end():end].split("\n## ", 1)[0]
        goal = re.search(r"\*\*(?:Цель|Результат):\*\*\s*(.+)", block)
        check = re.search(r"^\*\*Проверка:\*\*\s*(.+)", block, re.M)
        criteria = re.findall(r"^- \[[ xX]\] (.+)$", block, re.M)
        if not goal or not check or not criteria:
            raise ValueError(f"missing result, criteria or verification: {ident}")
        rows[ident] = {
            "requirement_id": "REQ-" + ident[-3:],
            "task_id": ident,
            "title": title.strip(),
            "requirement": goal.group(1).strip(),
            "criteria_count": len(criteria),
            "criteria_sha256": digest("\n".join(criteria)),
            "verification_id": "VER-" + ident[-3:],
            "verification": check.group(1).strip(),
        }
    mapping = {}
    for line in matrix.splitlines():
        if not re.match(r"^\| CR3D-\d{3} \|", line):
            continue
        cells = [x.strip() for x in line.strip("|").split("|")]
        ident, link, milestone, epic, stream, deps = cells
        number = re.search(r"\[#(\d+)\]", link)
        if ident in mapping or not number:
            raise ValueError(f"invalid or duplicate matrix row {ident}")
        mapping[ident] = {
            "issue": int(number.group(1)), "milestone": milestone,
            "epic": epic, "stream": stream,
            "dependencies": re.findall(r"\[(CR3D-\d{3})\]", deps),
        }
    if rows.keys() != mapping.keys():
        raise ValueError("orphan task or matrix entry")
    return [dict(rows[k], **mapping[k]) for k in sorted(rows)]


def validate(reg, backlog, matrix):
    expected = parse(backlog, matrix)
    actual = reg["requirements"]
    ids = {f"CR3D-{i:03d}" for i in range(1, 91)}
    if len(actual) != 90 or {r["task_id"] for r in actual} != ids:
        raise ValueError("expected 90 distinct CR3D IDs")
    for field in ("requirement_id", "verification_id", "issue"):
        if len({r[field] for r in actual}) != 90:
            raise ValueError(f"duplicate {field}")
    if actual != expected:
        raise ValueError("requirement, criterion, test or dependency drift: review Change Request")
    graph = {r["task_id"]: r["dependencies"] for r in actual}
    if sum(map(len, graph.values())) != reg["dependency_count"]:
        raise ValueError("dependency count mismatch")
    done = set()
    active = set()

    def visit(k):
        if k not in graph or k in active:
            raise ValueError("orphan dependency or cycle")
        if k in done:
            return
        active.add(k)
        for dep in graph[k]:
            visit(dep)
        active.remove(k)
        done.add(k)

    for k in graph:
        visit(k)
    cut = re.search(r"^## M0 —", backlog, re.M)
    end = re.search(r"^## M5 —", backlog, re.M)
    if not cut or not end:
        raise ValueError("M0–M4 protected section missing")
    if digest(backlog[cut.start():end.start()]) != reg["protected_m0_m4_sha256"]:
        raise ValueError("M0–M4 baseline changed: owner-approved CR required")
    if digest(backlog) != reg["backlog_sha256"]:
        raise ValueError("Backlog changed: reviewed re-baseline required")
    if digest(matrix) != reg["matrix_sha256"]:
        raise ValueError("dependency matrix changed: reviewed re-baseline required")
    return len(actual), sum(map(len, graph.values()))


def self_test(reg, backlog, matrix):
    cases = []
    bad = deepcopy(reg); bad["requirements"][1]["requirement_id"] = bad["requirements"][0]["requirement_id"]
    cases.append(("duplicate requirement ID", bad, backlog, matrix))
    bad = deepcopy(reg); del bad["requirements"][0]
    cases.append(("missing task", bad, backlog, matrix))
    bad = deepcopy(reg); bad["requirements"][0]["verification"] = "unapproved"
    cases.append(("verification drift", bad, backlog, matrix))
    # Synthetic change to an approved M0 criterion; even a matching generated
    # registry cannot bypass the independent frozen M0-M4 digest.
    changed = backlog.replace("- [ ] Все относительные ссылки разрешаются из чистого checkout.",
                              "- [ ] Синтетическое изменение критерия без допуска.", 1)
    if changed == backlog:
        raise AssertionError("synthetic control fixture did not match")
    bad = deepcopy(reg); bad["requirements"] = parse(changed, matrix); bad["backlog_sha256"] = digest(changed)
    cases.append(("unauthorized M0 criterion, even with updated registry", bad, changed, matrix))
    bad = deepcopy(reg); bad["requirements"][0]["dependencies"] = ["CR3D-090"]
    cases.append(("unapproved dependency drift", bad, backlog, matrix))
    for label, candidate, b, m in cases:
        try:
            validate(candidate, b, m)
        except ValueError as exc:
            print(f"PASS negative: {label}: {exc}")
        else:
            raise AssertionError(f"unexpected acceptance: {label}")
    print(f"PASS: {len(cases)} synthetic negative controls; no project files changed")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--self-test", action="store_true")
    args = parser.parse_args()
    reg = json.loads(REGISTRY.read_text(encoding="utf-8"))
    backlog = BACKLOG.read_text(encoding="utf-8")
    matrix = MATRIX.read_text(encoding="utf-8")
    count, edges = validate(reg, backlog, matrix)
    print(f"PASS: {count} requirements / task / verification IDs, {edges} dependencies; protected M0–M4 unchanged")
    if args.self_test:
        self_test(reg, backlog, matrix)


if __name__ == "__main__":
    try:
        main()
    except (ValueError, KeyError, OSError, AssertionError) as exc:
        print(f"FAIL: {exc}", file=sys.stderr)
        sys.exit(1)
# Version: v1.0
