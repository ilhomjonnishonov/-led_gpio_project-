\# LED Blink \& GPIO Control — Vivado 2022.2 / Basys3



\## Project Overview

FPGA-based LED blink and GPIO button control implemented in Verilog HDL.

Designed and verified using Xilinx Vivado 2022.2 targeting the

Digilent Basys3 board (Artix-7 XC7A35T).



\## Features

\- Configurable LED blink frequency (default: 1 Hz)

\- 5-button GPIO input with hardware debouncing (20 ms)

\- Metastability protection (2-stage synchronizer)

\- Behavioral simulation testbench included



\## Hardware Requirements

\- Board: Digilent Basys3

\- FPGA: Xilinx Artix-7 (XC7A35T-1CPG236C)

\- Clock: 100 MHz onboard oscillator



\## File Structure

\- src/led\_blink.v       — LED blink with adjustable frequency

\- src/gpio\_control.v    — Debounced button-to-LED mapping

\- src/top.v             — Top-level integration module

\- constraints/\*.xdc     — Basys3 pin constraints

\- sim/tb\_led\_blink.v    — Simulation testbench



\## How to Run

1\. Open Vivado 2022.2, create RTL project targeting Basys3

2\. Add all .v files from src/ and testbench from sim/

3\. Add constraint file from constraints/

4\. Run Synthesis → Implementation → Generate Bitstream

5\. Program the device via Hardware Manager



\## Simulation

Run behavioral simulation in Vivado — observe LED toggling

in the waveform window (clk, rst, led signals).



\## Controls

\- BTNC: Reset

\- BTNU/BTNL/BTNR/BTND: LED on/off



\## Author

Electronics Engineer | PhD in Electronics Engineering

GitHub: github.com/ilhomjonnishonov



