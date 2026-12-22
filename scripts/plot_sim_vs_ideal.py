import argparse
import csv
import math
from pathlib import Path
import matplotlib.pyplot as plt


def read_csv_rows(path: Path) -> list[dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f))


def to_floats(rows: list[dict[str, str]], col: str) -> list[float]:
    vals: list[float] = []
    for r in rows:
        raw = (r.get(col) or "").strip()
        try:
            vals.append(float(raw))
        except ValueError:
            vals.append(float("nan"))
    return vals


def count_nans(vals: list[float]) -> int:
    return sum(1 for v in vals if math.isnan(v))


def main() -> None:
    parser = argparse.ArgumentParser(description="Plot simulated vs. ideal CIM macro transfer.")
    parser.add_argument("--ideal", default="csv/ideal_cases.csv", type=Path)
    parser.add_argument("--sweep", default="csv/macro_sweep.csv", type=Path)
    parser.add_argument("--out", default="plots/sim_vs_ideal_transfer.png", type=Path)
    args = parser.parse_args()

    ideal_rows = read_csv_rows(args.ideal)
    sweep_rows = read_csv_rows(args.sweep)
    if not ideal_rows or not sweep_rows:
        raise ValueError("One or both CSV files are empty.")

    ideal_labels = [r.get("case", f"case_{i}") for i, r in enumerate(ideal_rows)]
    vo_ideal = to_floats(ideal_rows, "Vo_ideal_V")
    vo_sim = to_floats(ideal_rows, "Vo_simulated_V")
    ideal_err_mv = [
        (float("nan") if (math.isnan(s) or math.isnan(i)) else (s - i) * 1000.0)
        for s, i in zip(vo_sim, vo_ideal)
    ]

    sweep_labels = [
        f"#{i}: {r.get('experiment', 'exp')}"
        for i, r in enumerate(sweep_rows)
    ]
    sweep_ideal = to_floats(sweep_rows, "ideal_vo")
    sweep_sim = to_floats(sweep_rows, "vo_shared_7ns")
    sweep_err_mv = to_floats(sweep_rows, "error_mV")

    finite_errs = [abs(e) for e in ideal_err_mv if not math.isnan(e)]
    max_ideal_err = max(finite_errs) if finite_errs else float("nan")
    print(f"ideal_cases rows={len(ideal_rows)}, NaNs(ideal/sim)={count_nans(vo_ideal)}/{count_nans(vo_sim)}, max|err|={max_ideal_err:.6g} mV")
    print(f"macro_sweep rows={len(sweep_rows)}, NaNs(ideal/sim/err)={count_nans(sweep_ideal)}/{count_nans(sweep_sim)}/{count_nans(sweep_err_mv)}")

    fig, axes = plt.subplots(2, 2, figsize=(13.5, 8))
    ax_ic_v, ax_sw_v = axes[0]
    ax_ic_e, ax_sw_e = axes[1]

    # Top-left: ideal_cases voltage transfer
    x_ic = list(range(len(ideal_labels)))
    ax_ic_v.plot(x_ic, vo_ideal, marker="o", linestyle="--", label="Vo_ideal_V")
    ax_ic_v.plot(x_ic, vo_sim, marker="s", label="Vo_simulated_V")
    ax_ic_v.set_title("ideal_cases.csv: Voltage Transfer")
    ax_ic_v.set_ylabel("Voltage (V)")
    ax_ic_v.set_xticks(x_ic)
    ax_ic_v.set_xticklabels(ideal_labels, rotation=35, ha="right", fontsize=8)
    ax_ic_v.grid(True, alpha=0.3)
    ax_ic_v.legend()

    # Bottom-left: ideal_cases residual
    ax_ic_e.bar(x_ic, ideal_err_mv)
    ax_ic_e.axhline(0, linewidth=0.8)
    ax_ic_e.set_title(f"ideal_cases.csv Residual (max |err| = {max_ideal_err:.4g} mV)")
    ax_ic_e.set_ylabel("Error (mV)")
    ax_ic_e.set_xticks(x_ic)
    ax_ic_e.set_xticklabels(ideal_labels, rotation=35, ha="right", fontsize=8)
    ax_ic_e.grid(True, alpha=0.3)

    # Top-right: macro_sweep voltage vs experiment index
    x_sw = list(range(len(sweep_labels)))
    step = max(1, len(x_sw) // 8)
    ax_sw_v.plot(x_sw, sweep_ideal, marker="o", markersize=3, linestyle="--", label="ideal_vo")
    ax_sw_v.plot(x_sw, sweep_sim, marker="s", markersize=3, label="vo_shared_7ns")
    ax_sw_v.set_title("macro_sweep.csv: Sweep Voltage @ 7 ns")
    ax_sw_v.set_ylabel("Voltage (V)")
    ax_sw_v.set_xticks(x_sw[::step])
    ax_sw_v.set_xticklabels([sweep_labels[i] for i in x_sw[::step]], rotation=25, ha="right", fontsize=8)
    ax_sw_v.grid(True, alpha=0.3)
    ax_sw_v.legend()

    # Bottom-right: macro_sweep reported error_mV
    ax_sw_e.bar(x_sw, sweep_err_mv, width=0.8)
    ax_sw_e.axhline(0, linewidth=0.8)
    ax_sw_e.set_title("macro_sweep.csv: Reported error_mV")
    ax_sw_e.set_ylabel("Error (mV)")
    ax_sw_e.set_xlabel("Sweep Index (see csv/macro_sweep.csv for row_codes)")
    ax_sw_e.set_xticks(x_sw[::step])
    ax_sw_e.set_xticklabels([f"#{i}" for i in x_sw[::step]], fontsize=8)
    ax_sw_e.grid(True, alpha=0.3)

    fig.suptitle("4x4 Hybrid-Domain CIM Macro: Simulated vs. Ideal Transfer", fontsize=13)
    fig.text(
        0.01,
        0.01,
        "Note: Current SCA acts as a simplified placeholder in multi-row tests (bitwise-AND behavior, not analog sum); "
        "published lab ~1.51% MAC error / ~30 dB SINAD was not measured on this netlist.",
        fontsize=8,
    )
    fig.tight_layout(rect=[0, 0.04, 1, 0.95])

    args.out.parent.mkdir(parents=True, exist_ok=True)
    fig.savefig(args.out, dpi=200)
    print(f"Saved {args.out}")


if __name__ == "__main__":
    main()
