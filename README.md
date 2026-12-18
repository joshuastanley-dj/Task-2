# SWYNEX VLSI Internship - Task 2: Write Verilog

## Overview
This repository contains my submission for **Task 2 (Write Verilog)** of the **SWYNEX VLSI Internship**.

## Repository Contents
* `design.v` - Synthesizable Verilog RTL module (`gated_and_controller`).
* `testbench.v` - Self-checking Verilog testbench verifying normal, reset-override, disabled, and missing-input (`X`) test cases.
* `validation-template (1).csv` - Completed validation log comparing expected vs. observed outputs.
* `Screenshot 2026-12-18 190018.png` - Simulation log output screenshot from EDA Playground (Icarus Verilog 12.0).

## Objective & Approach
* **Goal:** Design, simulate, and verify a gated AND controller (`out_y = (!reset) & enable & input_a & input_b`) using the provided practice dataset.
* **Tools Used:** Verilog HDL, EDA Playground (Icarus Verilog 12.0), and GitHub.
* **Assumptions & Limitations:** Combinational active-high reset overrides `enable`; missing/uninitialized inputs (`1'bx`) propagate as `X` rather than being silently coerced to `0` or `1`.

## Conclusion
Task 2 Verilog implementation and validation have been completed and verified.
