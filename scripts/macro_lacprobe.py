"""
macro_lacprobe.py - are the column compute lines LAC[0..3] a graded (analog) sum when two rows
disagree, or do they already collapse to an AND before the capacitor array?

Rows 0 and 1 are active with weight codes a (row 0) and b (row 1); rows 2 and 3 are off.
For each case it prints Vo_shared and the four LAC voltages at several times, next to the bit
pair that sits in each column (11 = both rows store 1, 10 / 01 = rows disagree, 00 = both 0).

Reuses the repairs from macro_sweep.py (cell body, name clashes, cell map). Same folder.
  python3 macro_lacprobe.py --netlist $F
"""
import argparse, os, re, subprocess, sys
import macro_sweep as ms

CASES = [(0, 0), (15, 15), (15, 0), (15, 8), (1, 15), (8, 8)]
TIMES = [6, 7, 9]
SIGNALS = [("Vo", 'v(vo_shared)'),
           ("LAC0", 'v("LAC[0]")'), ("LAC1", 'v("LAC[1]")'),
           ("LAC2", 'v("LAC[2]")'), ("LAC3", 'v("LAC[3]")')]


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

    lines = [".control", "run"]
    for si, (_, expr) in enumerate(SIGNALS):
        for ti, t in enumerate(TIMES):
            lines.append(f"meas tran s{si}t{ti} FIND {expr} AT={t}n")
    lines.append(".endc")
    ms.CONTROL = "\n".join(lines)

    results = {}
    for ca, cb in CASES:
        print(f"running rows 0/1 = {ca}/{cb} ...", flush=True)
        codes = [ca, cb, 0, 0]
        bits = {grid[r][c]: (codes[r] >> c) & 1 for r in range(4) for c in range(4)}
        text = ms.rewrite(template, bits, {0, 1}, tstop="10n")
        path = os.path.join(workdir, "_macro_lacprobe_run.spice")
        with open(path, "w") as f:
            f.write(text)
        try:
            r = subprocess.run([a.ngspice, "-b", path], capture_output=True, text=True,
                               cwd=workdir, timeout=900)
        finally:
            if os.path.exists(path):
                os.remove(path)
        out = r.stdout + "\n" + r.stderr
        if "non-existent node" in out:
            sys.exit("weight .ic lines hit non-existent nodes; cell body problem")
        vals = {m.group(1): float(m.group(2))
                for m in re.finditer(r"^\s*(s\d+t\d+)\s*=\s*([-+0-9.eE]+)", out, re.M)}
        if not vals:
            print("\n".join(out.splitlines()[-40:]))
            sys.exit("no measurements came back (see ngspice output above)")
        results[(ca, cb)] = vals

    for ti, t in enumerate(TIMES):
        print(f"\nat {t} ns   (column bit pairs are listed for columns 3,2,1,0 = MSB..LSB)")
        print("row0/row1   cols(3 2 1 0)   " + "  ".join(f"{n:>7s}" for n, _ in SIGNALS))
        for ca, cb in CASES:
            pairs = " ".join(f"{(ca >> j) & 1}{(cb >> j) & 1}" for j in (3, 2, 1, 0))
            row = "  ".join(f"{results[(ca, cb)].get(f's{si}t{ti}', float('nan')):7.3f}" for si in range(len(SIGNALS)))
            print(f"{ca:>4d}/{cb:<4d}   {pairs:13s}   {row}")


if __name__ == "__main__":
    main()
