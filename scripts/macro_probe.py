"""
macro_probe.py v2 - print internal signals over time for four settings, to see whether
the stored weights reach LAC[] and the capacitor array. Reuses rewrite() from macro_sweep.py.
  python3 macro_probe.py --netlist $F
"""
import argparse, os, re, subprocess, sys
import macro_sweep as ms

TIMES = [3, 6, 7, 9, 12, 17]
SIGNALS = [("vo_shared", 'v(vo_shared)'),
           ("x1.q", 'v(x1.q)'),
           ("XM[0]", 'v("XM[0]")'),
           ("LAC[0]", 'v("LAC[0]")'),
           ("LAC[1]", 'v("LAC[1]")'),
           ("LAC[2]", 'v("LAC[2]")'),
           ("LAC[3]", 'v("LAC[3]")')]
CASES = [("code0_4rows", 0, {0, 1, 2, 3}),
         ("code15_4rows", 15, {0, 1, 2, 3}),
         ("code1_4rows", 1, {0, 1, 2, 3}),
         ("code15_norows", 15, set())]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--netlist", required=True)
    ap.add_argument("--ngspice", default="ngspice")
    a = ap.parse_args()

    template = open(a.netlist).read()
    workdir = os.path.dirname(os.path.abspath(a.netlist))
    cells = [f"x{i}" for i in range(1, 17)]

    lines = [".control", "run"]
    for si, (_, expr) in enumerate(SIGNALS):
        for ti, t in enumerate(TIMES):
            lines.append(f"meas tran s{si}t{ti} FIND {expr} AT={t}n")
    lines.append(".endc")
    ms.CONTROL = "\n".join(lines)

    results = {}
    for name, code, active in CASES:
        print("running", name, "...", flush=True)
        bits = {cells[4 * r + c]: (code >> c) & 1 for r in range(4) for c in range(4)}
        text = ms.rewrite(template, bits, active, tstop="20n")
        path = os.path.join(workdir, "_macro_probe_run.spice")
        with open(path, "w") as f:
            f.write(text)
        try:
            r = subprocess.run([a.ngspice, "-b", path], capture_output=True, text=True,
                               cwd=workdir, timeout=1800)
        finally:
            if os.path.exists(path):
                os.remove(path)
        out = r.stdout + "\n" + r.stderr
        vals = {m.group(1): float(m.group(2))
                for m in re.finditer(r"^\s*(s\d+t\d+)\s*=\s*([-+0-9.eE]+)", out, re.M)}
        if not vals:
            print("\n".join(out.splitlines()[-40:]))
            sys.exit("no measurements came back (see ngspice output above)")
        missing = [f"{SIGNALS[si][0]}@{TIMES[ti]}n" for si in range(len(SIGNALS))
                   for ti in range(len(TIMES)) if f"s{si}t{ti}" not in vals]
        if missing:
            print("  (no value for:", ", ".join(missing[:10]), "...)" if len(missing) > 10 else ")")
        results[name] = vals

    for si, (sname, _) in enumerate(SIGNALS):
        print(f"\n{sname} (V)")
        print("t(ns)  " + "  ".join(f"{n:>14s}" for n, _, _ in CASES))
        for ti, t in enumerate(TIMES):
            print(f"{t:5d}  " + "  ".join(
                f"{results[n].get(f's{si}t{ti}', float('nan')):14.4f}" for n, _, _ in CASES))


if __name__ == "__main__":
    main()
