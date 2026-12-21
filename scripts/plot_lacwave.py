import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
NAMES = ["Vo_shared", "LAC0", "LAC1", "LAC2", "LAC3"]
STY = ["-", "-", "--", "-.", ":"]
for tag in ["15_15", "15_8", "1_15"]:
    rows = []
    for line in open(f"lacwave_{tag}.csv"):
        try:
            rows.append([float(x) for x in line.split()])
        except ValueError:
            pass
    t = [r[0] * 1e9 for r in rows]
    fig, ax = plt.subplots(figsize=(9, 4.5))
    for i, n in enumerate(NAMES):
        ax.plot(t, [r[1 + i] for r in rows], STY[i], lw=2.2 if i == 0 else 1.8, label=n)
    for x, txt in [(5, "evaluation 5 ns"), (7, "sense amp on 7 ns"), (10, "reset 10 ns")]:
        ax.axvline(x, color="gray", lw=0.8, ls=":")
        ax.text(x, ax.get_ylim()[1], txt, rotation=90, va="top", ha="right", fontsize=8, color="gray")
    a, b = tag.split("_")
    ax.set_title(f"Rows 0/1 hold codes {a} / {b}")
    ax.set_xlabel("time (ns)")
    ax.set_ylabel("Voltage (V)")
    ax.grid(True, alpha=0.4)
    ax.legend(loc="center left", bbox_to_anchor=(1.01, 0.5))
    fig.tight_layout()
    fig.savefig(f"lacwave_{tag}_v2.png", dpi=150)
    print("wrote", f"lacwave_{tag}_v2.png")
