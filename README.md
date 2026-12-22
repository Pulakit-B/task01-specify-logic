# Task 01: Specify Logic — Simulated Digital Controller

## 1. Overview
This project specifies the functional logic, truth table, and clock/reset assumptions for a simulated digital controller based on the supplied synthetic dataset (`practice-data.csv`). The specification is verified using behavioral simulation in Xilinx Vivado.

---

## 2. Repository Structure & Original-to-Output Workflow
The original supplied files are preserved unmodified in `original/`, while all derived specifications, RTL/testbench files, and simulation outputs are stored separately for reproducibility:

```text
.
├── original/
│   ├── practice-data.csv        # Untouched 16-row supplied input dataset
│   └── data-dictionary.csv      # Untouched field definitions
├── working/
│   ├── truth-table.md           # Full 16-row & condensed truth tables, Boolean equation, assumptions
│   ├── validation-template.csv  # Validation test log (expected vs. observed + evidence links)
│   ├── controller.v             # Behavioral Verilog RTL matching the specification
│   └── controller_tb.v          # Self-checking Verilog testbench for the 3 validation cases
├── evidence/
│   ├── waveform.png             # Vivado XSim behavioral simulation waveform (0–46 ns)
│   └── sim_log.txt              # Vivado Tcl console output for all 3 test cases
└── README.md                    # Project documentation and reproduction steps
