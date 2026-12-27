# Basic Logic Gates | Arty Z7-20

Implementation of fundamental combinational logic gates in **VHDL** using the **Digilent Arty Z7-20 FPGA development board**.

<p align="center">
  <img src="https://img.shields.io/badge/Language-VHDL-blue?style=flat-square" />
  <img src="https://img.shields.io/badge/Tool-Vivado-orange?style=flat-square" />
  <img src="https://img.shields.io/badge/FPGA-XC7Z020-green?style=flat-square" />
  <img src="https://img.shields.io/badge/Board-Arty%20Z7--20-lightgrey?style=flat-square" />
</p>

---

## Overview

This project demonstrates four fundamental digital logic operations implemented as a combinational circuit:

| Gate | Boolean expression | FPGA output |
|:---:|:---:|:---:|
| OR  | \(A + B\) | LED0 |
| AND | \(A \cdot B\) | LED1 |
| XOR | \(A \oplus B\) | LED2 |
| NOT | \(\overline{A}\) | LED3 |

Two onboard switches provide the input signals, and four LEDs display the corresponding outputs in real time.

## Hardware & Tools

| Component | Specification |
|---|---|
| Development board | Digilent Arty Z7-20 |
| FPGA | Xilinx Zynq-7000 XC7Z020 |
| HDL | VHDL |
| Design tool | Xilinx Vivado |
| Inputs | SW0, SW1 |
| Outputs | LED0–LED3 |
| I/O standard | LVCMOS33 |

## Architecture

```text
          AR​​TY Z7-20
       ┌─────────────────┐
       │                 │
 SW0 ──┤ A           OR  ├── LED0
       │                 │
 SW1 ──┤ B           AND ├── LED1
       │                 │
       │             XOR ├── LED2
       │                 │
       │           NOT A ├── LED3
       │                 │
       └─────────────────┘
```

All logic functions are implemented using concurrent signal assignments, without clock signals or sequential processes.

## Truth Table

| SW0 (A) | SW1 (B) | OR | AND | XOR | NOT A |
|:---:|:---:|:---:|:---:|:---:|:---:|
| 0 | 0 | 0 | 0 | 0 | 1 |
| 0 | 1 | 1 | 0 | 1 | 1 |
| 1 | 0 | 1 | 0 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 |

## FPGA Pin Mapping

The following constraints are defined in `Arty_Z7.xdc`.

| Signal | FPGA Pin | Board I/O |
|---|:---:|:---:|
| `a` | M20 | SW0 |
| `b` | M19 | SW1 |
| `or_o` | R14 | LED0 |
| `and_o` | P14 | LED1 |
| `xor_o` | N16 | LED2 |
| `not_o` | M14 | LED3 |

## Project Structure

```text
Basic-Gates-Arty-Z7-20/
│
├── project_1.xpr
├── .gitignore
├── README.md
│
└── project_1.srcs/
    ├── constrs_1/
    │   └── new/
    │       └── Arty_Z7.xdc
    │
    └── sources_1/
        └── new/
            └── Basic Gates.vhd
```

## Getting Started

1. Clone this repository:

   ```bash
   git clone https://github.com/raptor9923/Basic-Gates-Arty-Z7-20.git
   ```

2. Open `project_1.xpr` in Xilinx Vivado.

3. Verify the selected FPGA device and pin constraints.

4. Run **Synthesis**.

5. Run **Implementation**.

6. Generate the **Bitstream**.

7. Connect the Arty Z7-20 board and open Vivado Hardware Manager.

8. Select **Open Target → Auto Connect**.

9. Program the FPGA with the generated bitstream.

10. Change SW0 and SW1 and observe the output LEDs.

## Implementation Notes

- The design is purely combinational.
- No clock signal is required.
- All outputs respond directly to changes in the input switches.
- The NOT operation is applied only to input A.

---

<p align="center">
  <b>Basic Logic Gates</b><br>
  VHDL · FPGA · Digilent Arty Z7-20
</p>