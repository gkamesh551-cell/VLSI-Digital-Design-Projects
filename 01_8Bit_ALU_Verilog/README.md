# 8-Bit Arithmetic Logic Unit (ALU) in Verilog

A synthesizable, latch-free 8-bit combinational ALU supporting 8 arithmetic, bitwise logic, and shift operations with `Carry_Out` and `Zero_Flag` status indicators.

## Block Diagram
[<8-Bit ALU Block Diagram.png>]

## Opcode Table
[<8-Bit ALU Opcode Table.png>]

## Simulation Waveform
Verified using **Icarus Verilog** and **EPWave** on EDA Playground (testing overflow carry `255 + 1`, zero-flag `25 - 25`, and all logic/shift operations).

[<Waveform of 8-Bit ALU.png>]

## Files
- [alu_8bit.v](alu_8bit.v) — RTL design module
- [alu_8bit_tb.v](alu_8bit_tb.v) — Testbench
