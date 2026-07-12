# 2:1 Multiplexer using Verilog HDL

## Description
This project implements a 2:1 Multiplexer (MUX) using Verilog HDL. A Multiplexer selects one of two input signals (A or B) based on the Select (Sel) signal and sends the selected input to the output (Y).

## Truth Table

| Sel | A | B | Y |
|-----|---|---|---|
| 0 | 0 | X | 0 |
| 0 | 1 | X | 1 |
| 1 | X | 0 | 0 |
| 1 | X | 1 | 1 |

**X = Don't Care**

## Tools Used
- Verilog HDL
- Visual Studio Code
- Icarus Verilog
- Surfer Waveform Viewer

## Files
- mux_2to1.v
- mux_2to1_tb.v
- mux_2to1.vcd
- waveform.png

## Result
The simulation successfully verified that the Multiplexer selected input A when Sel = 0 and input B when Sel = 1.![alt text](<Screenshot 2026-07-12 103030.png>)