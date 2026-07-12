#!/usr/bin/env bash
set -e
iverilog -g2012 -o cpu_sim ../src/alu4.v ../src/register_file.v ../src/processor4.v ../tb/processor4_tb.v
vvp cpu_sim
echo "Open processor4.vcd using GTKWave."
