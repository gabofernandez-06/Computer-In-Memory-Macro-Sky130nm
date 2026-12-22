import argparse
import csv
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

    # Panel 1: ideal_cases.csv (Vo_ideal_V vs Vo_simulated_V)
    ideal_labels = [r.get("case", f"case_{i}") for i, r in enumerate(ideal_rows)]
    vo_ideal = to_floats(ideal_rows, "Vo_ideal_V")
    vo_sim = to_floats(ideal_rows, "Vo_simulated_V")
    ideal_err_mv = [(s - i) * 1000.0 for s, i in zip(vo_sim, vo_ideal)]

    # Panel 2: macro_sweep.csv (ideal_vo vs vo_shared_7ns + error_mV)
    sweep_labels = [
        f"{r.get('experiment', f'exp_{i}')} ({r.get('row_codes', '')})"
        for i, r in enumerate(sweep_rows)
    ]
    sweep_ideal = to_floats(sweep_rows, "ideal_vo")
    sweep_sim = to_floats(sweep_rows, "vo_shared_7ns")
    sweep_err_mv = to_floats(sweep_rows, "error_mV")

    fig, axes = plt.subplots(2, 2, figsize=(13, 7.5))
    ax_ic_v, ax_sw_v = axes[0]
    ax_ic_e, ax_sw_e = axes[1]

    x_ic = list(range(len(ideal_labels)))
    ax_ic_v.plot(x_ic, vo_ideal, marker="o", linestyle="--", label="Vo_ideal_V")
    ax_ic_v.plot(x_ic, vo_sim, marker="s", label="Vo_simulated_V")
    ax_ic_v.set_title("ideal_cases.csv: Voltage Transfer")
    ax_ic_v.set_ylabel("Voltage (V)")
    ax_ic_v.set_xticks(x_ic)
    ax_ic_v.set_xticklabels(ideal_labels, rotation=30, ha="right", fontsize=8)
    ax_ic_v.grid(True, alpha=0.3)
    ax_ic_v.legend()

    ax_ic_e.bar(x_ic, ideal_err_mv)
    ax_ic_e.axhline(0, linewidth=0.8)
    ax_ic_e.set_title("ideal_cases.csv: Residual (Vo_simulated_V - Vo_ideal_V)")
    ax_ic_e.set_ylabel("Error (mV)")
    ax_ic_e.set_xticks(x_ic)
    ax_ic_e.set_xticklabels(ideal_labels, rotation=30, ha="right", fontsize=8)
    ax_ic_e.grid(True, alpha=0.3)

    x_sw = list(range(len(sweep_labels)))
    ax_sw_v.plot(x_sw, sweep_ideal, marker="o", linestyle="--", label="ideal_vo")
    ax_sw_v.plot(x_sw, sweep_sim, marker="s", label="vo_shared_7ns")
    ax_sw_v.set_title("macro_sweep.csv: Sweep Voltage @ 7 ns")
    ax_sw_v.set_ylabel("Voltage (V)")
    ax_sw_v.set_xticks(x_sw)
    ax_sw_v.set_xticklabels(sweep_labels, rotation=30, ha="right", fontsize=8)
    ax_sw_v.grid(True, alpha=0.3)
    ax_sw_v.legend()

    ax_sw_e.bar(x_sw, sweep_err_mv)
    ax_sw_e.axhline(0, linewidth=0.8)
    ax_sw_e.set_title("macro_sweep.csv: Reported error_mV")
    ax_sw_e.set_ylabel("Error (mV)")
    ax_sw_e.set_xticks(x_sw)
    ax_sw_e.set_xticklabels(sweep_labels, rotation=30, ha="right", fontsize=8)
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
