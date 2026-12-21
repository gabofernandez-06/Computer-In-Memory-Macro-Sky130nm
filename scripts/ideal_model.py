#!/usr/bin/env python3
"""
Ideal model for the 4x4 CIM macro task (Zhiqiang, Dec 4).

What this computes, BEFORE you run any SPICE:
  - the expected sum S of the active rows (each row holds a 4-bit value 0..15)
  - the expected 3-bit ADC code (top 3 bits of a 6-bit result, i.e. S // 8)
  - the ideal shared-node voltage for each test case
  - the expected effect of parasitic capacitance for each C_u in the sweep

MODEL (check it against your circuit and change the constants below if needed):
  - 4 rows, each with capacitors Cu, 2Cu, 4Cu, 8Cu on the shared node.
  - A capacitor is "selected" when its bit is 1: its bottom plate is driven to VDD.
  - An unselected capacitor's bottom plate is tied to ground, so it stays on the
    shared node and the TOTAL capacitance never changes with the code.
  - Total capacitance = 4 rows x 15 Cu = 60 Cu (+ parasitic Cp on the shared node).
  - Capacitive divider:  Vo = VDD * S * Cu / (60 * Cu + Cp)
    With Cp = 0 this is Vo = VDD * S / 60.

Run:  python3 ideal_model.py
Writes: ideal_cases.csv and csweep_template.csv in the current folder.
"""

import csv

# ---------------- things you may need to change ----------------
VDD = 1.8                 # supply (V)
N_ROWS = 4
ROW_MAX = 15              # 4-bit row value, 1+2+4+8 = 15 Cu per row
S_MAX = N_ROWS * ROW_MAX  # 60
ADC_BITS = 3              # ideal ADC keeps only the 3 MSBs of the 6-bit result
BIN_WIDTH = 8             # 6-bit result // 8  ->  3-bit code
CP_ASSUMED = 50e-15       # parasitic on the shared node (F): GUESS, replace with your own estimate
CU_SWEEP = [10e-15, 20e-15, 50e-15, 100e-15]   # example C_u values (F): pick your own
# ---------------------------------------------------------------

# Test cases: (name, [row0, row1, row2, row3]); a row value of 0 means that row is off.
# Normalized inputs are codes 8..15 (the 1.MMM significand); zero is treated separately.
CASES = []
for code in range(8, 16):
    CASES.append((f"single row, code {code}", [code, 0, 0, 0]))
CASES += [
    ("all rows off", [0, 0, 0, 0]),
    ("two rows, 8+8", [8, 8, 0, 0]),
    ("two rows, 15+15", [15, 15, 0, 0]),
    ("three rows, 8+8+8", [8, 8, 8, 0]),
    ("mixed, 15+8+0+0", [15, 8, 0, 0]),
    ("mixed, 8+9+10+11", [8, 9, 10, 11]),
    ("mixed, 12+0+15+9", [12, 0, 15, 9]),
    ("four rows, all 8", [8, 8, 8, 8]),
    ("four rows, all 15 (max)", [15, 15, 15, 15]),
]


def ideal_voltage(s, cu=1.0, cp=0.0):
    """Capacitive divider output for sum s (units of Cu)."""
    return VDD * s * cu / (S_MAX * cu + cp)


def adc3(s):
    """Ideal 3-bit ADC: top 3 bits of the 6-bit sum."""
    return s // BIN_WIDTH


def column_counts(rows):
    """For LDAT, one column at a time: how many rows have bit c set (c = 0..3)."""
    return [sum((r >> c) & 1 for r in rows) for c in range(4)]


def main():
    unit_step = VDD / S_MAX
    level_step = unit_step * BIN_WIDTH
    print(f"VDD = {VDD} V, max sum = {S_MAX}, total cap = {S_MAX} Cu")
    print(f"1 sum unit  = {unit_step*1000:.1f} mV")
    print(f"3-bit level spacing (8 units) = {level_step*1000:.1f} mV")
    print(f"half level spacing (settling tolerance) = {level_step*500:.1f} mV")
    edges = [f"{VDD*k*BIN_WIDTH/S_MAX:.3f}" for k in range(1, 8)]
    print("bin edges (V):", ", ".join(edges))
    print()

    hdr = ["case", "row0", "row1", "row2", "row3", "S", "S_over_60",
           "Vo_ideal_V", "adc3_code", "dist_to_edge_mV",
           "col0_count", "col1_count", "col2_count", "col3_count",
           "Vo_simulated_V", "adc3_simulated", "notes"]
    rows_out = []
    for name, rows in CASES:
        s = sum(rows)
        v = ideal_voltage(s)
        code = adc3(s)
        # distance (mV) from the nearest ADC bin edge: small means a risky test
        dist = min(abs(v - VDD * k * BIN_WIDTH / S_MAX) for k in range(0, 9)) * 1000
        cc = column_counts(rows)
        rows_out.append([name] + rows + [s, f"{s/S_MAX:.4f}", f"{v:.4f}", code,
                         f"{dist:.1f}"] + cc + ["", "", ""])
        warn = "  <-- on a bin edge, avoid for pass/fail" if dist < 1.0 else ""
        print(f"{name:26s} rows={rows!s:16s} S={s:2d}  Vo={v:.3f} V  code={code}{warn}")

    with open("ideal_cases.csv", "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(hdr)
        w.writerows(rows_out)

    print()
    print(f"Prediction for the C_u sweep with Cp = {CP_ASSUMED*1e15:.0f} fF (assumed):")
    print("  Cp/Cu shrinks the gain, so error at S=60 is VDD*Cp/(60*Cu+Cp).")
    sweep_hdr = ["Cu_fF", "total_cap_fF", "predicted_max_error_mV_from_Cp",
                 "ideal_level_spacing_mV", "max_voltage_error_mV_simulated",
                 "settling_time_ns_to_half_level_tol", "settling_time_ns_to_15mV",
                 "min_adjacent_spacing_mV_simulated", "notes"]
    sweep_out = []
    for cu in CU_SWEEP:
        total = S_MAX * cu
        err = (ideal_voltage(S_MAX) - ideal_voltage(S_MAX, cu, CP_ASSUMED)) * 1000
        print(f"  Cu = {cu*1e15:5.0f} fF  total = {total*1e15:6.0f} fF  "
              f"predicted gain error at max sum = {err:6.1f} mV")
        sweep_out.append([f"{cu*1e15:.0f}", f"{total*1e15:.0f}", f"{err:.1f}",
                          f"{level_step*1000:.1f}", "", "", "", "", ""])
    with open("csweep_template.csv", "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(sweep_hdr)
        w.writerows(sweep_out)

    reachable = sorted({sum(c) for c in
                        __import__("itertools").product([0] + list(range(8, 16)), repeat=N_ROWS)})
    low = [s for s in reachable if 0 < s < 8]
    print()
    print("Sums 1..7 reachable with normalized codes (8-15) or zero:", low or "none")
    print("Wrote ideal_cases.csv and csweep_template.csv")


if __name__ == "__main__":
    main()
