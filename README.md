# Computer-In-Memory-Macro-Sky130nm
# 4×4 Hybrid-Domain Compute-in-Memory (CIM) Mantissa Macro (SKY130A)

Transistor-level schematic and NGspice transient verification of a **4×4 hybrid-domain Compute-in-Memory (CIM) mantissa macro** designed in **Xschem** using the **SkyWater 130nm (`sky130A`) PDK** (1.8 V nominal core supply, run inside Docker `iic-osic-tools` on macOS).

* **Context:** GWU SUPER Undergraduate Research & Fall 2026 continuation (Hybrid-Domain Lab; Advisor: Prof. Weidong Cao, Collaborator: Zhiqiang Yi)
* **Companion Repo:** [NDAT Anomaly Detector](https://github.com/gabofernandez-06/ndat-anomaly-detector) (software/flow-capture and FP8 pipeline)

## Architecture & Sub-Blocks
1. **Bitcell (`mantissa_sram_cell2`):** 6T SRAM core (`W/L`: `0.42/0.15 µm` PMOS, `1.2/0.15 µm` NMOS pull-downs, `0.6/0.15 µm` access) with `XM`/`XMB`-gated compute path (`LAC`, `LAS`) isolated from `WL`/`BL`/`BLB` memory access.
2. **Precharge & Equalization:** 3-PMOS active-low `precharge` block (`1.0/0.15 µm`) restoring `BL`/`BLB` and equalizing `ΔV_BL` prior to evaluation.
3. **Switched-Capacitor Array (`switched_cap_array`):** Binary-weighted capacitive divider (`C1–C4`: `1, 2, 4, 8 fF` with `C5 = 1 fF` load) using ideal voltage-controlled switches (`SW1`: `RON = 0.01 Ω`, `ROFF = 10 GΩ`, `VT = 0.9 V`) driving `Vo_shared`.
4. **Latched Sense Amplifier (`latched_sense_amp_v3`):** Active-low `EN` (`clkb`) differential latch comparing `Vo_shared` against `sense_node` (`Vref = 0.85 V`) into dynamic outputs `out[0]` / `outB[0]`.
5. **Activation Control Latch (`ldatsch`):** Sky130 HD `mux2_2`, `and2_2`, and `dfxtp_2` per bit to gate/register `LAC`/`LAS` into `S0–S3`.
6. **Shift-and-Add Tree (`shift_and_add`):** Sky130 HD `xor2_1` / `and2_1` 4-bit ripple-carry accumulator for `prod[3:0]` → `sum[3:0]`.

## Key Simulated Metrics (SKY130 `tt`, 1.8 V)
* **SRAM Cell:** Write `'1'` delay `175.6 ps`, write `'0'` delay `71.6 ps`, read-disturb bump `≈ 180 mV`, retention `1.80 V`.
* **Precharge:** Restore time `52.77 ps` (`0 V` → `1.71 V`), settled `1.80 V`, residual offset `0.00 V`.
* **SCA (Standalone):** `LAC[3:0] = 0111` (`Con = 7 fF`) yields `1.57502 V` SPICE vs. `1.57500 V` analytical (`< 50 ps` 90% settling); reset discharges to `57.35 mV`.
* **LSA (Baseline Standalone):** `6.30 ns` sensing delay for `50 mV` ΔVin (`M13 = 1 µm`, `M16–M19 = 8 µm`); resized macro devices (`M13 = 4 µm`, `M1/M2/M16–M19 = 3 µm`) bring sensing into the `~1.7 ns` regime.
* **Shift-and-Add (Standalone):** Single-stage delay `73.47 ps`, worst-case ripple delay `261.66 ps` (`prod[3:0] = 0011` → `sum[3:0] = 0010`).
* **4×4 Row Activation Sweep (`t_eval = 7.0 ns`, `t_sense = 9.8 ns`, 80 ns window):**
  * Codes `15`, `8`, `1` (1-, 2-, and 4-row active): `Vo_shared` = `1.683 V`, `1.607 V`, `1.137 V` → `outb[0] ≈ 1.424–1.425 V` (PASS; `1.031–1.126 pJ`).
  * Code `0` (all zeros): `Vo_shared` = `0.634 V` → `out[0] = 1.401 V` (PASS; `1.454 pJ`).

## Verification Scope & Known Limitations
* **Array / Accumulation Caveats:** The SCA operates as a floating-node charge-sharing divider (with `Code 1` showing `237 mV` feedthrough offset), and in the current testbench netlist `LAC[3:0]` drives the array directly while `ldatsch` outputs (`S0–S3`) are clocked at `85 ns` and left unconnected from `shift_and_add`.
* **Multi-Row Summation Status:** Treat the current switched-capacitor array as an early/simplified placeholder rather than a verified multi-row analog MAC accumulator—do **not** claim verified multi-row arithmetic summation or attribute the lab's published `~1.51%` MAC error / `~30 dB` SINAD to this netlist.
* **Netlist / Waveform Drift:** Check `mantissa_macro_4x4_tb.sch` vs. the exported `.spice` deck before re-running (the embedded `VXM2/VXM3` and `.ic` lines in the doc snapshot differ slightly from the all-rows-active `code.sym` block, and `lacwave_1_15_v2.png` / `lacwave_15_15_v2.png` capture `Rows 0/1` hold sweeps).

## Suggested Repo Layout
```text
├── docs/                 # 4x4 6T CIM Macro report, timing notes, and caveats
├── schematics/           # Xschem .sch / .sym files (cell, SCA, LSA, ldatsch, adder, tb)
├── netlists/             # NGspice decks and CSV waveform exports (lacwave_*.csv)
└── waveforms/            # Transient plots (SCA, LSA, sum[3:0], lacwave_*_v2.png)
```[cite: 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36]

### Quick Cleanup Before Pushing
* **Drop raw `.sch` text dumps from `README.md`**, keeping them in `schematics/` so GitHub renders the docs cleanly.
* **Normalize `VLDAT_clk` / `VLDAT_CLK` casing** and verify `x17` pin ordering (`LAC[0], LAC[2], LAC[3], LAC[1]`) matches your bus labels so anyone reproducing the deck gets a clean run.
* **Pin a short "Open Issues" checklist** right below the caveats (`S0–S3` hookup, `Code 1` feedthrough, post-layout extraction) so reviewers immediately see your next engineering steps[cite: 23, 26, 27, 32, 35, 36].

## Schematic Snapshots (`plots/`)

| Block | Schematic |
| :--- | :--- |
| **4×4 CIM Macro (Top)** | ![4x4 Macro Schematic](plots/macro_4x4_schematic.png) |
| **6T+ Compute Bitcell (`mantissa_sram_cell2`)** | ![SRAM Cell Schematic](plots/sram_cell_schematic.png) |
| **Latched Sense Amplifier (`latched_sense_amp_v3`)** | ![LSA Schematic](plots/lsa_schematic.png) |

## Reference Documentation (`docs/`)

* [`docs/4x4_6T_CIM_Macro_9_28_2026.pdf`](docs/4x4_6T_CIM_Macro_9_28_2026.pdf) — Sept 28, 2026 architecture and block-level simulation report (snapshot; later netlist/sweep updates in this repo are not all reflected in the PDF).
