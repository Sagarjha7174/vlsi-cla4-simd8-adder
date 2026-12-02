# VLSI Design Course Project

Sagar Vishwakarma, 2025102027, IIIT Hyderabad, Monsoon 2026

A registered 4-bit carry look-ahead adder and a SIMD reconfigurable 8-bit adder in TSMC 180 nm CMOS, from schematic to MAGIC layout and post-layout simulation, plus a Verilog model run on a Spartan-7 FPGA.

- `SagarVishwakarma_2025102027.pdf`: the report
- `SagarVishwakarma_2025102027_code/`: netlists, testbenches, layouts, Verilog and FPGA files (see its `README.md`)
- `TSMC_180nm.txt`: the course model file used by the SPICE decks

Post-layout results: worst-case delay 877.3 ps, f_max 0.938 GHz measured (1.101 GHz by the course formula), PDP 2.221 pJ. The SIMD adder is 18.9 % faster than a plain 8-bit adder on the critical vector, with 4.0 % more power.
