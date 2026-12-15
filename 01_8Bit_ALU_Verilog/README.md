# 8-Bit Arithmetic Logic Unit (ALU) in Verilog

A synthesizable, latch-free 8-bit combinational ALU supporting 8 arithmetic, bitwise logic, and shift operations with `Carry_Out` and `Zero_Flag` status indicators.

## Block Diagram
<img src="8-Bit%20ALU%20Block%20Diagram.png" width="500" alt="Block Diagram">

## Opcode Table
<img src="8-Bit%20ALU%20Opcode%20Table.png" width="500" alt="Opcode Table">

## Simulation Waveform
Verified using **Icarus Verilog** and **EPWave** on EDA Playground (testing overflow carry `255 + 1`, zero-flag `25 - 25`, and all logic/shift operations).

<img src="Waveform%20of%208-Bit%20ALU.png" width="800" alt="Simulation Waveform">

## Files
- [alu_8bit.v](alu_8bit.v) — RTL design module
- [alu_8bit_tb.v](alu_8bit_tb.v) — Testbench
