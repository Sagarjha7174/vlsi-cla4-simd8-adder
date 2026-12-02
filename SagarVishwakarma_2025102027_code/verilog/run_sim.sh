#!/bin/bash
set -e
cd "$(dirname "$0")"
mkdir -p sim waves
RTL="rtl/dff.v rtl/pg4.v rtl/carry4.v rtl/sum4.v rtl/cla4.v rtl/cla4_reg.v rtl/cgate.v rtl/simd8.v rtl/base8.v rtl/simd8_reg.v"
for tb in tb_dff tb_blocks tb_cla4 tb_cla4_reg tb_simd8 tb_simd8_reg; do
    iverilog -g2005 -Wall -o sim/$tb.vvp $RTL tb/$tb.v
    vvp -n sim/$tb.vvp | tee sim/$tb.log
    echo
done
echo "summary"; grep -h -e "PASS" -e "FAIL" sim/*.log
