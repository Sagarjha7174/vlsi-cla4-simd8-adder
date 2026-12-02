# VLSI Design Course Project, code

Sagar Vishwakarma, 2025102027

Part I is a registered 4-bit carry look-ahead adder (CLA4_REG). Part II is a SIMD reconfigurable 8-bit adder (SIMD8), compared with a plain 8-bit adder (BASE8). Part III is the Verilog model and the FPGA build. Technology: TSMC 180 nm, VDD = 1.8 V, lambda = 0.09 um.

The model file `TSMC_180nm.txt` is one level up, next to the report. The SPICE decks reach it through `phase1/common.cir`, so keep the folders where they are. The layouts use the course MAGIC tech file `SCN6M_DEEP.09.tech27`.

| Folder | Contents |
|---|---|
| `phase1/` | Schematic netlists: `gates/` (INV, NAND2, NOR2, AOI21, AOI22, OAI21, TSPC DFF), `cells.cir`, `pg4.cir`, `carry4.cir`, `sum4.cir`, `cla4.cir`, `cla4_reg.cir`, `common.cir` |
| `phase1/characterization/` | Part I testbenches: 01 functional (512 vectors), 02 DFF setup and hold, 04 fmax, 05 power, 07 critical vector from the brief, 08 waveform decks for the report plots (blocks, flip-flop, my worst vector for Q9, supply power); `results/` holds the measured values, including the worst-case delay search over all 4608 transitions (`tpd_summary.txt`) |
| `phase1/postlayout/` | The extracted CLA4_REG (`post_extracted.cir`, `post_wrappers.cir`). The netlist files keep the schematic names, so the same testbenches run on the extracted circuit; their results are in `results/` |
| `phase2/` | `simd8.cir` (CGATE, SIMD8, BASE8), extracted SIMD8 and BASE8 in `post/`, post-layout functional, delay and power testbenches, measured values (schematic and post-layout) in `results/` |
| `layout/` | MAGIC layouts: `cells/` and `blocks/` (`.mag`), extracted netlists with parasitics in `extracted/`, LVS logs in `lvs/`, `drc_lvs_summary.txt` |
| `verilog/` | `rtl/` (one module per block), `tb/` (6 testbenches), `run_sim.sh` |
| `fpga/` | `top_cla4.v`, `top_simd8.v`, Boolean Board constraints `boolean_*.xdc`, `tb_top.v` |

## Running

- SPICE: `cd` into a testbench folder and run `ngspice -b <deck>.cir`. Example: `cd phase1/postlayout/characterization/07_spec_vector && ngspice -b tb_cla4_crit.cir`.
- Verilog: `cd verilog && ./run_sim.sh` (all 6 testbenches pass).
- FPGA top check: `cd fpga && iverilog -o t.vvp tb_top.v top_cla4.v top_simd8.v ../verilog/rtl/*.v && vvp t.vvp`.
- Vivado: create a project for part xc7s50csga324-1, add `fpga/top_cla4.v` (or `top_simd8.v`), the files in `verilog/rtl/` and the matching `boolean_*.xdc`, then run synthesis, implementation and bitstream.

`RESULTS.md` lists the final numbers, the same as in the report.
