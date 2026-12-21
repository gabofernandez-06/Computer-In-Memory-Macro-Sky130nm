"""
macro_percell.py - stage 1 of the rebuild: one switched-capacitor array PER ROW, no shared LAC.

Zhiqiang's intended design: each cell's product controls its own weighted capacitor and the
contributions add at Vo_shared. Your array already works that way for ONE set of LAC inputs
(LAC[j] closes switch j, which connects clk to weighted capacitor j). So this script:

  1. gives every cell its own LAC net (lac_r<row>_c<col>) instead of one shared net per column;
  2. replaces the single switched_cap_array instance by FOUR copies, one per row, all tied to
     Vo_shared (the capacitor weights 1:2:4:8 fF are unchanged);
  3. holds the four SRAM wordlines at 0 V during compute;
  4. drives inactive rows with XM = 0 V and XMB = 1.8 V, which pulls their LAC nets to ground.

The cells now drive only switch gates, not each other, so there is no contention and Q / Q_bar
should hold. Vo_shared should now follow the SUM of the active codes S, not their AND.
The array is still the placeholder one (switch off = capacitor floating), so the response is
hyperbolic, Vo = 1.8 * S / (S + 4), where 4 is the four rows' 1 fF ground capacitors. A linear
sum comes in stage 2 (fixed total capacitance). This stage only shows that the sum appears.

Reuses the repairs from macro_sweep.py (cell body, name clashes, cell map). Same folder.
  python3 macro_percell.py --netlist $F --ngspice /foss/tools/ngspice/bin/ngspice
"""
import argparse, os, re, subprocess, sys
import macro_sweep as ms

# (code row 0, code row 1, code row 2, code row 3), set of active rows
CASES = [((0, 0, 0, 0), {0, 1}),
         ((15, 0, 0, 0), {0, 1}),
         ((15, 8, 0, 0), {0, 1}),
         ((1, 15, 0, 0), {0, 1}),
         ((8, 8, 0, 0), {0, 1}),
         ((7, 9, 0, 0), {0, 1}),
         ((15, 15, 0, 0), {0, 1}),
         ((15, 15, 15, 15), {0, 1, 2, 3})]
TIMES = [0.05, 0.5, 2, 7]                   # ns, for the stored-bit check
VDD = 1.8
WL_RE = re.compile(r"^(VWL\d+\s+WL\[\d+\]\s+GND)\s+PULSE\(.*\)\s*$", re.M | re.I)
XMB_RE = re.compile(r"^(VXMB(\d+)\s+XMB\[\d+\]\s+GND)\s+\S+\s*$", re.M | re.I)
CELL_RE = re.compile(r"^(x\d+\s+WL\[(\d)\]\s+(?:\S+\s+){4})LAC\[(\d)\](\s+\S+\s+mantissa_sram_cell2)",
                     re.M | re.I)
ARRAY_RE = re.compile(r"^\S+\s+LAC\[\d\]\s+LAC\[\d\]\s+LAC\[\d\]\s+LAC\[\d\]\s+clk\s+Vo_shared\s+"
                      r"switched_cap_array\s*$", re.M | re.I)


def per_cell_lac(text):
    """Give every cell its own LAC net and replace the single array by one per row."""
    text, n_cells = CELL_RE.subn(lambda m: f"{m.group(1)}lac_r{m.group(2)}_c{m.group(3)}{m.group(4)}", text)
    if n_cells != 16:
        sys.exit(f"expected 16 cell lines, rewired {n_cells}; check the cell instance lines")
    # pin order of the existing array instance is LAC[0] LAC[2] LAC[3] LAC[1] clk Vo_shared
    arrays = "\n".join(f"xsca_r{r} lac_r{r}_c0 lac_r{r}_c2 lac_r{r}_c3 lac_r{r}_c1 clk Vo_shared switched_cap_array"
                       for r in range(4))
    text, n_arr = ARRAY_RE.subn(arrays, text)
    if n_arr != 1:
        sys.exit(f"expected to replace 1 switched_cap_array instance, replaced {n_arr}")
    return text


def watched(grid, ca, cb):
    for c in range(4):
        b0, b1 = (ca >> c) & 1, (cb >> c) & 1
        if b0 != b1:
            hi, lo = (grid[0][c], grid[1][c]) if b0 else (grid[1][c], grid[0][c])
            return hi, lo
    return grid[0][0], grid[1][0]


def control(insts):
    lines = [".control", "run", "meas tran vo7 FIND v(vo_shared) AT=7n"]
    for k, inst in enumerate(insts):
        for ti, t in enumerate(TIMES):
            lines.append(f"meas tran q{k}t{ti} FIND v({inst}.q) AT={t}n")
            lines.append(f"meas tran qb{k}t{ti} FIND v({inst}.q_bar) AT={t}n")
    lines.append(".endc")
    return "\n".join(lines)


def run_ngspice(ngspice, workdir, text, tag):
    path = os.path.join(workdir, f"_macro_percell_{tag}.spice")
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

    results = []
    nan = float("nan")
    for codes, active in CASES:
        S = sum(codes)
        hi, lo = watched(grid, codes[0], codes[1])
        ms.CONTROL = control([hi, lo])
        bits = {grid[r][c]: (codes[r] >> c) & 1 for r in range(4) for c in range(4)}
        label = "/".join(str(c) for c in codes)
        print(f"running codes {label}, active rows {sorted(active)} ...", flush=True)
        text = ms.rewrite(template, bits, set(active), tstop="12n")
        text = per_cell_lac(text)
        text, n = WL_RE.subn(r"\1 DC 0", text)
        if n != 4:
            sys.exit(f"expected to replace 4 wordline sources, replaced {n}")
        text, n = XMB_RE.subn(lambda m: m.group(0) if int(m.group(2)) in active else f"{m.group(1)} {VDD}", text)
        if n != 4:
            sys.exit(f"expected to find 4 XMB sources, found {n}")
        out = run_ngspice(a.ngspice, workdir, text, label.replace("/", "_"))
        if "non-existent node" in out:
            sys.exit("weight .ic lines hit non-existent nodes; cell body problem")
        vals = {m.group(1).lower(): float(m.group(2))
                for m in re.finditer(r"^\s*(vo7|q\d+t\d+|qb\d+t\d+)\s*=\s*([-+0-9.eE]+)", out, re.M | re.I)}
        if not vals:
            print("\n".join(out.splitlines()[-40:]))
            sys.exit("no measurements came back (see ngspice output above)")
        results.append((label, S, vals, hi, lo))

    print("\nPER-ROW ARRAYS, no shared LAC. Vo_shared at 7 ns vs the ideal placeholder response 1.8*S/(S+4)")
    print("codes (rows 0..3)    S    Vo(7ns)   ideal    diff(mV)")
    for label, S, vals, hi, lo in results:
        ideal = VDD * S / (S + 4.0)
        vo = vals.get("vo7", nan)
        print(f"{label:16s} {S:4d}   {vo:7.4f}  {ideal:7.4f}  {1000 * (vo - ideal):8.1f}")

    print("\nSTORED BITS of the two watched cells (the cell that stores 1, then the one that stores 0)")
    print("codes (rows 0..3)  cell : " + "   ".join(f"q@{t:g}ns" for t in TIMES))
    for label, S, vals, hi, lo in results:
        for k, inst in enumerate((hi, lo)):
            row = [vals.get(f"q{k}t{ti}", nan) for ti in range(len(TIMES))]
            print(f"{label:16s} {inst:>5s} : " + "   ".join(f"{v:7.3f}" for v in row))


if __name__ == "__main__":
    main()
