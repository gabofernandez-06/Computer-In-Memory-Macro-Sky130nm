"""
macro_qprobe.py - Zhiqiang's two small checks on the CURRENT netlist.

  (1) Do the stored bits Q / Q_bar survive when two active rows disagree on a column
      (LAC contention between the two cells)?
  (2) Does anything change if the SRAM wordlines are held low during compute?

Rows 0 and 1 are active with weight codes a (row 0) and b (row 1); rows 2 and 3 are off.
In each case two cells in the same column are watched: one that stores 1 and one that stores 0
(for 15/15 both store 1, as a no-contention reference). Q and Q_bar are sampled at several times.
Each case is run twice: wordlines pulsed as in the testbench, and wordlines held at 0 V.

Reuses the repairs from macro_sweep.py (cell body, name clashes, cell map). Same folder.
  python3 macro_qprobe.py --netlist $F --ngspice /foss/tools/ngspice/bin/ngspice
"""
import argparse, os, re, subprocess, sys
import macro_sweep as ms

CASES = [(15, 8)]
TIMES = [0.05, 0.2, 0.5, 1, 2, 4]   # ns
WL_RE = re.compile(r"^(VWL\d+\s+WL\[\d+\]\s+GND)\s+PULSE\(.*\)\s*$", re.M | re.I)


def watched(grid, ca, cb):
    """Return (column, instance storing 1, instance storing 0, label) for the first column where
    the two rows disagree; for identical codes return column 0 with both cells storing 1."""
    for c in range(4):
        b0, b1 = (ca >> c) & 1, (cb >> c) & 1
        if b0 != b1:
            hi, lo = (grid[0][c], grid[1][c]) if b0 else (grid[1][c], grid[0][c])
            return c, hi, lo, "stores 1 / stores 0"
    return 0, grid[0][0], grid[1][0], "both store 1"


def control(insts):
    lines = [".control", "run", "meas tran vo7 FIND v(vo_shared) AT=7n"]
    for k, inst in enumerate(insts):
        for ti, t in enumerate(TIMES):
            lines.append(f"meas tran q{k}t{ti} FIND v({inst}.q) AT={t}n")
            lines.append(f"meas tran qb{k}t{ti} FIND v({inst}.q_bar) AT={t}n")
    lines.append(".endc")
    return "\n".join(lines)


def run_ngspice(ngspice, workdir, text, tag):
    path = os.path.join(workdir, f"_macro_qprobe_{tag}.spice")
    with open(path, "w") as f:
        f.write(text)
    try:
        r = subprocess.run([ngspice, "-b", path], capture_output=True, text=True,
                           cwd=workdir, timeout=900)
    finally:
        if os.path.exists(path):
            os.remove(path)
    return r.stdout + "\n" + r.stderr


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--netlist", required=True)
    ap.add_argument("--ngspice", default="ngspice")
    ap.add_argument("--cell-from", action="append", default=None)
    a = ap.parse_args()

    workdir = os.path.dirname(os.path.abspath(a.netlist))
    donors = a.cell_from or [os.path.join(workdir, f) for f in
                             ("netlist_clean.spice", "mantissa_run.spice", "mantissa_sram_cell2.spice")]
    template = open(a.netlist).read()
    template = ms.stitch_cell(template, donors)
    template = ms.rename_clashes(template)
    grid = ms.cell_map(template, [f"x{i}" for i in range(1, 17)])

    for ca, cb in CASES:
        col, hi, lo, label = watched(grid, ca, cb)
        insts = [hi, lo]
        ms.CONTROL = control(insts)
        codes = [ca, cb, 0, 0]
        bits = {grid[r][c]: (codes[r] >> c) & 1 for r in range(4) for c in range(4)}
        for mode, wl_low in (("wordlines pulsed (as in testbench)", False), ("wordlines held low", True)):
            print(f"running rows 0/1 = {ca}/{cb}, {mode} ...", flush=True)
            text = ms.rewrite(template, bits, {0, 1}, tstop="12n")
            if wl_low:
                text, n = WL_RE.subn(r"\1 DC 0", text)
                if n != 4:
                    sys.exit(f"expected to replace 4 wordline sources, replaced {n}; check the VWL lines")
            out = run_ngspice(a.ngspice, workdir, text, f"{ca}_{cb}_{int(wl_low)}")
            if "non-existent node" in out:
                sys.exit("weight .ic lines hit non-existent nodes; cell body problem")
            vals = {m.group(1).lower(): float(m.group(2))
                    for m in re.finditer(r"^\s*(vo7|q\d+t\d+|qb\d+t\d+)\s*=\s*([-+0-9.eE]+)", out, re.M | re.I)}
            if not vals:
                print("\n".join(out.splitlines()[-40:]))
                sys.exit("no measurements came back (see ngspice output above)")
            nan = float("nan")
            print(f"\nrows 0/1 = {ca}/{cb}, {mode}")
            print(f"column {col}: {hi} {label.split(' / ')[0]}, {lo} {label.split(' / ')[-1]};  Vo_shared at 7 ns = {vals.get('vo7', nan):.3f} V")
            print(f"  time    {hi}.q  {hi}.q_bar    {lo}.q  {lo}.q_bar")
            for ti, t in enumerate(TIMES):
                row = [vals.get(f"q0t{ti}", nan), vals.get(f"qb0t{ti}", nan),
                       vals.get(f"q1t{ti}", nan), vals.get(f"qb1t{ti}", nan)]
                print(f"  {t:5g} ns  " + "   ".join(f"{v:7.3f}" for v in row))
            print()


if __name__ == "__main__":
    main()
