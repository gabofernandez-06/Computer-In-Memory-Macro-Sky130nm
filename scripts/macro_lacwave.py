import argparse, os, subprocess
import macro_sweep as ms

CASES = [(15, 15), (15, 8), (1, 15)]
SIGS = ['v(vo_shared)', 'v("LAC[0]")', 'v("LAC[1]")', 'v("LAC[2]")', 'v("LAC[3]")']
NAMES = ["Vo_shared", "LAC0", "LAC1", "LAC2", "LAC3"]

def read_csv(path):
    rows = []
    for line in open(path):
        p = line.split()
        try:
            rows.append([float(x) for x in p])
        except ValueError:
            continue
    return rows

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--netlist", required=True)
    ap.add_argument("--ngspice", default="ngspice")
    a = ap.parse_args()
    outdir = os.getcwd()
    workdir = os.path.dirname(os.path.abspath(a.netlist))
    donors = [os.path.join(workdir, f) for f in
              ("netlist_clean.spice", "mantissa_run.spice", "mantissa_sram_cell2.spice")]
    template = open(a.netlist).read()
    template = ms.stitch_cell(template, donors)
    template = ms.rename_clashes(template)
    grid = ms.cell_map(template, [f"x{i}" for i in range(1, 17)])

    for ca, cb in CASES:
        tag = f"lacwave_{ca}_{cb}"
        csv = os.path.join(outdir, tag + ".csv")
        ms.CONTROL = "\n".join([".control", "set wr_singlescale", "run",
                                f"wrdata {csv} " + " ".join(SIGS), ".endc"])
        codes = [ca, cb, 0, 0]
        bits = {grid[r][c]: (codes[r] >> c) & 1 for r in range(4) for c in range(4)}
        text = ms.rewrite(template, bits, {0, 1}, tstop="15n")
        net = os.path.join(outdir, tag + ".spice")
        open(net, "w").write(text)
        print(f"running {ca}/{cb} ...", flush=True)
        subprocess.run([a.ngspice, "-b", net], capture_output=True, text=True,
                       cwd=workdir, timeout=900)
        if not os.path.exists(csv):
            print("  no CSV written; run ngspice by hand on", net)
            continue
        try:
            import matplotlib
            matplotlib.use("Agg")
            import matplotlib.pyplot as plt
            d = read_csv(csv)
            t = [r[0] * 1e9 for r in d]
            plt.figure(figsize=(7, 4))
            for i, n in enumerate(NAMES):
                plt.plot(t, [r[1 + i] for r in d], label=n)
            plt.xlabel("time (ns)"); plt.ylabel("V"); plt.title(f"rows 0/1 = {ca}/{cb}")
            plt.legend(); plt.grid(True)
            plt.savefig(os.path.join(outdir, tag + ".png"), dpi=150)
            plt.close()
            print("  wrote", tag + ".png")
        except Exception as e:
            print("  CSV written; plot skipped:", e)

main()
