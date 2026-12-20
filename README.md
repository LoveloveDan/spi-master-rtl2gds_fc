# SPI Master — RTL-to-GDSII Physical Design Flow (Synopsys Fusion Compiler)

A complete **Back-End (RTL-to-GDSII)** ASIC physical implementation flow for a configurable **SPI Master** controller targeting **SAED 32nm (1p9m)** technology using **Synopsys Fusion Compiler (`X-2025.06-SP3`)**.

---

## Final Layout Preview

| Floorplan & Power Grid (`02_floorplan`) | Final Routed Layout (`06_final`) |
| :---: | :---: |
| ![Floorplan and Power Grid](images/02_floorplan_powergrid.jpg) | ![Final Routed Layout](images/06_final_layout.jpg) |

---

## Design Overview

- **Module:** `spi_master` (3-state FSM: `IDLE`, `TRANSFER`, `FINISH`)
- **Features:** Programmable 8-bit clock divider (`clk_div`), 8-bit full-duplex shift registers (`tx_data` / `rx_data`), asynchronous active-low reset (`rst_n`), standard 4-wire SPI interface (`sclk`, `mosi`, `miso`, `cs_n`)
- **I/O Ports:** 33 signal pins (`M3`/`M4`) + 2 power/ground ports (`VDD`/`VSS`)
- **Target Technology:** Synopsys SAED 32nm `1p9m` (Multi-Vt: `RVT`, `LVT`, `HVT`)
- **Timing Constraint:** `100 MHz` (`10.0 ns` period), Worst-Case Slow corner (`0.75 V`, `125 °C`, `Cmax`/`Cmin` TLU+)

---

## Physical Implementation Flow

The entire RTL-to-GDSII flow is automated across 6 modular Tcl scripts in [`scripts/`](scripts/):

| Stage | Script | Key Operations | Saved Block |
| :--- | :--- | :--- | :--- |
| **1. Setup & Init** | [`01_setup.tcl`](scripts/01_setup.tcl) | Load `.tf`, multi-Vt `.ndm`, `Cmax`/`Cmin` TLU+, elaborate RTL, load SDC, set PVT/RC specs, sanity checks | `01_init` |
| **2. Floorplan & PG** | [`02_floorplan.tcl`](scripts/02_floorplan.tcl) | `50 × 50 µm` core (`60 × 60 µm` die, `5 µm` offset), I/O pin placement (`M3`/`M4`), 3-tier Power Grid (`M7`/`M8` Ring, `M7`/`M6` Mesh, `M1` std-cell rails + `M1→M6` via stacks) | `02_floorplan` |
| **3. Synthesis & Place** | [`03_compile.tcl`](scripts/03_compile.tcl) | Unified RTL synthesis & physical placement (`compile_fusion`), PG net connection, legality & QoR reporting | `03_place` |
| **4. CTS** | [`04_cts.tcl`](scripts/04_cts.tcl) | Clock tree synthesis & routing on `M3–M6` (`clock_opt`), CRPR enabled, post-CTS setup & hold optimization | `04_cts` |
| **5. Route & Fillers** | [`05_route.tcl`](scripts/05_route.tcl) | Signal routing up to `M6` (`route_auto`), post-route optimization (`route_opt`), RVT filler cell insertion | `05_route` |
| **6. Signoff & Export** | [`06_export.tcl`](scripts/06_export.tcl) | Create physical `VDD`/`VSS` terminals on `M7` ring, run final DRC/LVS/PG checks, export GDSII/DEF/SPEF/Verilog/SDC | `06_final` |

---

## Final Post-Route Results (PPA & Signoff)

### Timing Summary (`100 MHz`, Slow Corner `0.75 V / 125 °C`)

| Path Group | Critical Path Delay | Setup Slack (WNS) | TNS | Setup Violations | Hold Violations |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **`clk` (Reg-to-Reg)** | `4.03 ns` | **`+5.35 ns`** | `0.00 ns` | `0` | `0` |
| **`in2reg`** | `4.53 ns` | **`+4.17 ns`** | `0.00 ns` | `0` | `0` |
| **`reg2out`** | `2.68 ns` | **`+5.13 ns`** | `0.00 ns` | `0` | `0` |

### Area, Clock, Power & Verification Summary

| Metric | Result |
| :--- | :--- |
| **Die / Core Size** | `60 × 60 µm` / `50 × 50 µm` (`2417.42 µm²` site area) |
| **Standard Cells** | `131` leaf cells (`85` combinational + `41` FFs + `5` ICG cells) |
| **Netlist Cell Area / Utilization** | `586.82 µm²` / `24.09%` (pre-filler) |
| **Clock Tree (`clk`)** | `41` sinks, max latency `0.43 ns`, clock wire length `249.23 µm`, `0` Trans/Cap DRC |
| **Total Routed Wire Length** | `2369.11 µm` (`162` nets) |
| **Total Power (`0.75 V`, `125 °C`)** | **`17.1 µW`** (`12.1 µW` dynamic + `4.99 µW` leakage) |
| **Routing DRC (`check_routes`)** | **`0` DRCs**, **`0` open nets** |
| **LVS (`check_lvs`)** | **`0` shorts**, **`0` open nets**, **`0` floating routes** |
| **PG Connectivity (`check_pg_connectivity`)** | **`0` floating wires / vias / std cells / terminals** (`VDD` & `VSS`) |

---

## Repository Structure

```text
spi-master-rtl2gds_fc/
├── rtl/            # Verilog RTL source (spi_master.v)
├── sdc/            # Synopsys Design Constraints (spi_master.sdc)
├── scripts/        # Modular Fusion Compiler Tcl scripts (01_setup.tcl -> 06_export.tcl)
├── reports/        # Stage-by-stage timing, power, clock, utilization, DRC & LVS reports
├── outputs/        # Final Back-End deliverables (GDSII, DEF, SPEF, Verilog Netlists, SDC)
├── images/         # Layout screenshots from Fusion Compiler GUI
├── .gitignore
└── README.md
```

---

## How to Run

> **Prerequisites:** Synopsys Fusion Compiler (`fc_shell`) and the SAED 32nm (`1p9m`) educational PDK (not included in this repository due to licensing).

1. Update the `PDK` path in [`scripts/01_setup.tcl`](scripts/01_setup.tcl) to point to your local SAED 32nm library directory.
2. Run the full 6-stage flow from a `work/` directory:

```bash
mkdir -p work && cd work
for s in 01_setup.tcl 02_floorplan.tcl 03_compile.tcl 04_cts.tcl 05_route.tcl 06_export.tcl; do
    fc_shell -batch -no_motd -file ../scripts/$s
done
```

3. Inspect the final routed layout in Fusion Compiler GUI:

```bash
fc_shell -gui -x "open_lib spi_master.dlib; open_block 06_final"
```
