# Results

All numbers come from the files in this folder and match the report.

## Part I, CLA4_REG

| Quantity | Schematic | Post-layout |
|---|---|---|
| Functional, CLA4 (512 vectors) | 512/512 | 512/512 |
| Functional, CLA4_REG (4608 transitions) | 4608/4608 | 4608/4608 |
| DFF clock to Q, rise / fall | 85.5 / 136.5 ps | 112.3 / 192.2 ps |
| DFF setup / hold | 13.7 / 10 ps | 26.3 / 5 ps |
| Critical vector from the brief, t_pd (example only) | 180.3 ps | 313.4 ps |
| My worst vector (Q9): A=1001, c0=1, B 1001 to 1011, t_pd | 529.9 ps (S2) | 875.3 ps (S2) |
| Worst case t_pd,max | 541.8 ps (b1 to s3) | 877.3 ps (b1 to s2) |
| fmax by formula 1/(t_pd + t_su + t_h) | 1.768 GHz | 1.101 GHz |
| fmax measured (minimum clock period) | 1.453 GHz (688 ps) | 0.938 GHz (1066 ps) |
| Average power at measured fmax | 2.345 mW | 2.531 mW |
| PDP = P_avg x t_pd,max | 1.271 pJ | 2.221 pJ |
| Leakage with the clock stopped | 6.62 nW | 27.0 nW |

430 transistors. Layout 1380 x 415 lambda. DRC 0 errors and LVS match for every cell and block.

## Part II, SIMD8 against BASE8

| Quantity | Schematic | Post-layout |
|---|---|---|
| Functional (424 checks) | 424/424 | 424/424 |
| Critical vector A=FF, B=00, Cin0 rising to S7: BASE8 / SIMD8 | 387.0 / 321.1 ps | 672.6 / 545.4 ps |
| Delay penalty on that vector | -65.9 ps (-17.0 %) | -127.2 ps (-18.9 %) |
| Worst delay: BASE8 / SIMD8 mode 0 / SIMD8 mode 1 | 691.6 / 624.5 / 453.5 ps | 1167.2 / 1037.5 / 755.4 ps |
| fmax by formula / with clock to Q added | 1.543 / 1.291 GHz | 0.936 / 0.796 GHz |
| Power at formula fmax: BASE8 / SIMD8 m0 / SIMD8 m1 | 1.143 / 1.194 / 1.068 mW | 1.306 / 1.358 / 1.220 mW |
| Power penalty | +4.4 % | +4.0 % |
| EDP, BASE8 / SIMD8 | 547 / 466 fJ ns | 1779 / 1461 fJ ns (-17.9 %) |

SIMD8 has 430 transistors and BASE8 412. Both layouts are 1638 x 420 lambda. The negative delay penalty comes from the gating cell, which buffers the carry into the upper CLA and replaces the carry inverter on the true rail.

## Part III, Verilog and FPGA

| Check | Result |
|---|---|
| tb_dff, tb_blocks, tb_cla4, tb_cla4_reg, tb_simd8, tb_simd8_reg | all pass (512 vectors, 524 and 5014 clocked vectors, 0 errors) |
| FPGA top check (tb_top) | 28 cycles, 0 errors |
| Yosys synth_xilinx, top_cla4 / top_simd8 | 30 / 63 LUTs, 35 / 51 flip-flops |
| Board | Boolean Board, Spartan-7 xc7s50csga324-1 |
