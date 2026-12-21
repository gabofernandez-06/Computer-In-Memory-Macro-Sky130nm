"""
macro_sweep.py v2 - sweep the 4x4 CIM macro testbench in ngspice and tabulate simulated vs
ideal outputs. Run it where ngspice and the sky130 PDK live (your Docker container).

It never touches your Xschem files. It reads the NETLIST that Xschem exported (the .spice
file), repairs and edits a temporary COPY, runs `ngspice -b`, and parses .meas results.

Repairs made to the copy (each one is printed):
  A. If the mantissa_sram_cell2 subcircuit is EMPTY (Xschem exported a shell with no devices),
     the 6T cell body is taken from a donor file (netlist_clean.spice, mantissa_run.spice or
     mantissa_sram_cell2.spice, in that order, or --cell-from) and inserted. Testbench cards
     (V sources, .lib, .tran, .control ...) are NOT copied. The donor's pin list must match.
  B. Non-SRAM instances that reuse an SRAM cell's name (x1..x14 appear twice) are renamed xo<N>.
  C. The row/column of every SRAM cell is read from the netlist (WL[r] and LAC[c] pins).
Edits made to the copy:
  1. weight .ic lines (which cells store a 1)
  2. row-activation sources VXMi / VXMBi (XM = 1.8 active, 0 inactive; XMB stays 0)
  3. .tran stop time (12 ns)
  4. the .control block (replaced by a minimal batch-safe one: no plots)

Safety check before the sweep: code 0 and code 15 (all rows on) are simulated first. The
script stops if ngspice reports "IC on non-existent node" or if both give the same Vo_shared.

Experiments
  codes : weight code 0..15 stored identically in all 4 rows; 1 row active vs 4 rows active.
          Compares Vo_shared at 7.0 ns with the ideal charge divider 1.8*C/(C+1) (C in fF).
  mix   : rows 0 and 1 active with DIFFERENT codes. Shows whether the macro adds the rows,
          picks one, or ORs them - i.e. whether it can do a multiply-accumulate across rows.
Weight code bit j is stored in column j (LAC[j], capacitor 2^j fF).

  python3 macro_sweep.py --netlist /path/to/your_testbench.spice [--mode check|codes|mix|all]
"""
import argparse, csv, math, os, re, subprocess, sys

VDD, C5 = 1.8, 1.0
CELL = "mantissa_sram_cell2"
CONTROL = """.control
run
meas tran vo_7 FIND v(vo_shared) AT=7.0n
meas tran outb0 FIND v("outb[0]") AT=9.8n
meas tran out0 FIND v("out[0]") AT=9.8n
.endc"""

SUBCKT_RE = re.compile(r"^(\.subckt\s+%s\b[^\n]*\n)(.*?)(^\.ends[^\n]*)" % CELL, re.M | re.S | re.I)
CELL_LINE_RE = re.compile(
    r"^(x\d+)\s+WL\[(\d)\]\s+(?:\S+\s+){4}LAC\[(\d)\]\s+\S+\s+%s\s*$" % CELL, re.M | re.I)


def ideal_vo(code):
    return VDD * code / (code + C5)


# ---------------------------------------------------------------- repairs
def n_devices(lines):
    return sum(1 for l in lines if l and l[0] in "XxMm")


def donor_body(path):
    """Return (header_ports, body_lines) of the cell subcircuit in a donor file, or None."""
    lines = open(path).read().splitlines()
    start = None
    for i, l in enumerate(lines):
        if re.match(r"^\*{0,2}\.subckt\s+%s\b" % CELL, l, re.I):
            start = i
            break
    if start is None:
        return None
    ports = re.sub(r"^\*{0,2}\.subckt\s+%s\s*" % CELL, "", lines[start], flags=re.I).split()
    body = []
    for l in lines[start + 1:]:
        if re.match(r"^\*{0,2}\.ends", l, re.I) or "begin user architecture code" in l.lower():
            break
        body.append(l)
    keep = [l for l in body if l and l[0] in "XxMmRrCcDdQqLlBb+*"]
    return ports, keep


def stitch_cell(text, donors):
    m = SUBCKT_RE.search(text)
    if not m:
        sys.exit(f"no '.subckt {CELL}' found in the netlist")
    inner = m.group(2).splitlines()
    if n_devices(inner) >= 8:
        print(f"[repair A] {CELL} already has a body ({n_devices(inner)} devices); nothing to stitch")
        return text
    header_ports = [p.lower() for p in re.sub(r"^\.subckt\s+%s\s*" % CELL, "", m.group(1).strip(), flags=re.I).split()]
    for path in donors:
        if not os.path.exists(path):
            continue
        d = donor_body(path)
        if d is None:
            continue
        ports, body = d
        if [p.lower() for p in ports] != header_ports:
            print(f"[repair A] skipping {path}: pin list differs ({' '.join(ports)})")
            continue
        if n_devices(body) < 8:
            print(f"[repair A] skipping {path}: its cell body has only {n_devices(body)} devices")
            continue
        print(f"[repair A] {CELL} was empty; inserted {n_devices(body)} devices from {path}")
        return text[:m.start(2)] + "\n".join(body) + "\n" + text[m.end(2):]
    sys.exit(f"{CELL} is empty in the netlist and no donor file had a usable body. "
             f"Tried: {', '.join(donors)}. Pass --cell-from FILE.")


def cell_map(text, fallback):
    found = {}
    for m in CELL_LINE_RE.finditer(text):
        found[(int(m.group(2)), int(m.group(3)))] = m.group(1).lower()
    if len(found) == 16 and len(set(found.values())) == 16:
        print("[repair C] cell -> (row, column) read from the netlist:")
        for r in range(4):
            print("           row %d: %s" % (r, "  ".join(f"col{c}={found[(r, c)]}" for c in range(4))))
        return [[found[(r, c)] for c in range(4)] for r in range(4)]
    print(f"[repair C] could not read a unique 4x4 cell map ({len(found)} found); using --cells row-major order")
    return [[fallback[4 * r + c] for c in range(4)] for r in range(4)]


def rename_clashes(text):
    cells = {m.group(1).lower() for m in CELL_LINE_RE.finditer(text)}
    out, renamed = [], []
    for line in text.split("\n"):
        m = re.match(r"^(x)(\d+)(\s)", line, re.I)
        if m and ("x" + m.group(2)).lower() in cells and not re.search(r"\b%s\s*$" % CELL, line, re.I):
            line = "xo" + m.group(2) + line[m.end(2):]
            renamed.append("x" + m.group(2))
        out.append(line)
    if renamed:
        print(f"[repair B] renamed {len(renamed)} non-SRAM instances that reused a cell name: "
              f"{' '.join(sorted(set(renamed), key=lambda s: int(s[1:])))} -> xo<N>")
    else:
        print("[repair B] no instance-name clashes")
    return "\n".join(out)


# ---------------------------------------------------------------- edits and run
def rewrite(text, bits, active, tstop="12n"):
    """bits: {cellname: 0/1}; active: set of row indices with XM = 1.8"""
    for name, b in bits.items():
        q, qb = (1.8, 0.0) if b else (0.0, 1.8)
        pat = re.compile(r"^\.ic\s+v\(%s\.q\)=\S+\s+v\(%s\.q_bar\)=\S+" % (name, name), re.M)
        text, n = pat.subn(".ic v(%s.q)=%s v(%s.q_bar)=%s" % (name, q, name, qb), text)
        if n != 1:
            sys.exit(f"expected exactly one '.ic v({name}.q)=... v({name}.q_bar)=...' line, found {n}")
    for r in range(4):
        xm = 1.8 if r in active else 0.0
        text, n1 = re.subn(r"^(VXM%d\s+XM\[%d\]\s+GND\s+)\S+" % (r, r), r"\g<1>%s" % xm, text, flags=re.M)
        text, n2 = re.subn(r"^(VXMB%d\s+XMB\[%d\]\s+GND\s+)\S+" % (r, r), r"\g<1>0.0", text, flags=re.M)
        if n1 != 1 or n2 != 1:
            sys.exit(f"could not find the VXM{r} / VXMB{r} source lines (found {n1}, {n2})")
    text, n = re.subn(r"^\.tran\s+.*$", ".tran 100p %s uic" % tstop, text, flags=re.M)
    if n != 1:
        sys.exit(f"expected one .tran line, found {n}")
    text, n = re.subn(r"^\.control.*?^\.endc", lambda m: CONTROL, text, flags=re.M | re.S)
    if n != 1:
        sys.exit(f"expected one .control ... .endc block, found {n}")
    return text


def run_once(text, ngspice, workdir):
    path = os.path.join(workdir, "_macro_sweep_run.spice")
    with open(path, "w") as f:
        f.write(text)
    try:
        r = subprocess.run([ngspice, "-b", path], capture_output=True, text=True, cwd=workdir, timeout=900)
    finally:
        if os.path.exists(path):
            os.remove(path)
    out = r.stdout + "\n" + r.stderr
    if "non-existent node" in out:
        bad = sorted({m.group(1) for m in re.finditer(r"IC on non-existent node - (\S+?),", out)})
        sys.exit("ngspice says the weight .ic lines hit nodes that do not exist: "
                 + ", ".join(bad[:8]) + " ... The cell body is probably still missing or uses other node names.")
    vals = {}
    for m in re.finditer(r"^\s*(vo_7|outb0|out0)\s*=\s*([-+0-9.eE]+)", out, re.M):
        vals[m.group(1)] = float(m.group(2))
    if len(vals) != 3:
        print("---- ngspice output (last 40 lines) ----")
        print("\n".join(out.splitlines()[-40:]))
        sys.exit("did not get vo_7, outb0 and out0 from ngspice (see output above)")
    return vals


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--netlist", required=True, help="Xschem-exported .spice netlist containing the code block")
    ap.add_argument("--ngspice", default="ngspice")
    ap.add_argument("--cell-from", action="append", default=None,
                    help="donor file for the SRAM cell body (may repeat). Default: netlist_clean.spice, "
                         "mantissa_run.spice, mantissa_sram_cell2.spice in the netlist's folder")
    ap.add_argument("--cells", default=",".join(f"x{i}" for i in range(1, 17)),
                    help="fallback only: 16 cell names, row-major, used if the netlist's cell lines cannot be parsed")
    ap.add_argument("--out", default="macro_sweep.csv")
    ap.add_argument("--mode", choices=["check", "codes", "mix", "all"], default="all")
    a = ap.parse_args()

    workdir = os.path.dirname(os.path.abspath(a.netlist))
    donors = a.cell_from or [os.path.join(workdir, f) for f in
                             ("netlist_clean.spice", "mantissa_run.spice", "mantissa_sram_cell2.spice")]
    fallback = a.cells.split(",")
    if len(fallback) != 16:
        sys.exit("--cells needs exactly 16 names")

    template = open(a.netlist).read()
    template = stitch_cell(template, donors)
    template = rename_clashes(template)
    grid = cell_map(template, fallback)

    def simulate(row_codes, active):
        bits = {grid[r][c]: (row_codes[r] >> c) & 1 for r in range(4) for c in range(4)}
        return run_once(rewrite(template, bits, active), a.ngspice, workdir)

    print("\nsafety check: all rows on, all weights 0 vs all weights 15 ...")
    z = simulate([0] * 4, {0, 1, 2, 3})
    f = simulate([15] * 4, {0, 1, 2, 3})
    print(f"  Vo_shared at 7.0 ns: code 0 -> {z['vo_7']:.4f} V   code 15 -> {f['vo_7']:.4f} V")
    if abs(z["vo_7"] - f["vo_7"]) < 1e-3:
        sys.exit("STOP: weights have no effect on Vo_shared at 7.0 ns, so the sweep would measure nothing. "
                 "Send me this output.")
    print("  weights change the output: OK")
    if a.mode == "check":
        return

    rows = []

    def record(exp, row_codes, active, v, ideal):
        dec = int(v["outb0"] > v["out0"])
        rows.append({"experiment": exp, "row_codes": "/".join(map(str, row_codes)),
                     "active_rows": "".join(map(str, sorted(active))), "vo_shared_7ns": v["vo_7"],
                     "ideal_vo": ideal, "error_mV": 1000 * (v["vo_7"] - ideal),
                     "outb0_9p8ns": v["outb0"], "out0_9p8ns": v["out0"], "decision_nonzero": dec})

    if a.mode in ("codes", "all"):
        print("running codes sweep ...")
        for code in range(16):
            for active in ({0}, {0, 1, 2, 3}):
                v = simulate([code] * 4, active)
                record("codes", [code] * 4, active, v, ideal_vo(code))
    if a.mode in ("mix", "all"):
        print("running mixed-row experiment ...")
        for ca in (0, 1, 8, 15):
            for cb in (0, 1, 8, 15):
                v = simulate([ca, cb, 0, 0], {0, 1})
                record("mix", [ca, cb, 0, 0], {0, 1}, v, float("nan"))

    with open(a.out, "w", newline="") as fh:
        w = csv.DictWriter(fh, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)

    codes_rows = [r for r in rows if r["experiment"] == "codes"]
    if codes_rows:
        print("\nCODES  (all rows hold the same code; Vo_shared sampled at 7.0 ns)")
        print("code  rows  Vo_sim    Vo_ideal  err(mV)  err/ideal   decision(nonzero)")
        for r in codes_rows:
            code = int(r["row_codes"].split("/")[0])
            rel = f"{abs(r['error_mV'])/1000/r['ideal_vo']:8.1%}" if r["ideal_vo"] > 0 else "    n/a "
            print(f"{code:4d}  {r['active_rows']:4s}  {r['vo_shared_7ns']:.4f}  {r['ideal_vo']:.4f}  "
                  f"{r['error_mV']:+8.1f}  {rel}   {r['decision_nonzero']}")
        full = ideal_vo(15)
        errs = [r["error_mV"] / 1000 for r in codes_rows if r["active_rows"] == "0123"]
        print(f"\nover the 16 codes (4 rows active): max |error| = {max(abs(e) for e in errs)*1000:.0f} mV "
              f"= {max(abs(e) for e in errs)/full:.1%} of the ideal full scale ({full:.3f} V); "
              f"RMS = {math.sqrt(sum(e*e for e in errs)/len(errs))*1000:.0f} mV "
              f"= {math.sqrt(sum(e*e for e in errs)/len(errs))/full:.1%}")
        wrong = [int(r["row_codes"].split("/")[0]) for r in codes_rows
                 if r["active_rows"] == "0123" and r["decision_nonzero"] != int(int(r["row_codes"].split("/")[0]) > 0)]
        print(f"sense-amp decisions wrong (zero vs non-zero) for codes: {wrong if wrong else 'none'}")
        one_hot = {c: next(r["vo_shared_7ns"] for r in codes_rows if r["row_codes"] == f"{c}/{c}/{c}/{c}" and r["active_rows"] == "0123")
                   for c in (1, 2, 4, 8)}
        ok = one_hot[1] < one_hot[2] < one_hot[4] < one_hot[8]
        print(f"mapping check (Vo for code 1 < 2 < 4 < 8): {'OK' if ok else 'FAIL - column-to-capacitor mapping is not what the script assumes'}")
        inv = [abs(next(r["vo_shared_7ns"] for r in codes_rows if r["row_codes"] == f"{c}/{c}/{c}/{c}" and r["active_rows"] == "0")
                   - next(r["vo_shared_7ns"] for r in codes_rows if r["row_codes"] == f"{c}/{c}/{c}/{c}" and r["active_rows"] == "0123"))
               for c in range(16)]
        print(f"1-row vs 4-row Vo_shared (identical rows): max difference {max(inv)*1000:.1f} mV")

    mix_rows = [r for r in rows if r["experiment"] == "mix"]
    if mix_rows:
        print("\nMIX  (rows 0 and 1 active, different codes)")
        print("row0  row1  Vo_sim   decision(nonzero)")
        for r in mix_rows:
            ca, cb = r["row_codes"].split("/")[:2]
            print(f"{ca:>4s}  {cb:>4s}  {r['vo_shared_7ns']:.4f}  {r['decision_nonzero']}")
    print(f"\nsaved {a.out}")


if __name__ == "__main__":
    main()
