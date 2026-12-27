# ⚡ Basic Logic Gates — Arty Z7-20

\<p align="center">
&#x20; \<b>Fundamental Digital Logic Implemented on FPGA\</b>
&#x20; \<br>
&#x20; A compact VHDL project demonstrating four basic combinational logic gates
&#x20; on the Digilent Arty Z7-20 development board.
\</p>

\<p align="center">
&#x20; \<img src="[https://img.shields.io/badge/HDL-VHDL-blue?style=for-the-badge](https://img.shields.io/badge/HDL-VHDL-blue?style=for-the-badge)" />
&#x20; \<img src="[https://img.shields.io/badge/FPGA-Xilinx%20Zynq--7000-orange?style=for-the-badge](https://img.shields.io/badge/FPGA-Xilinx%20Zynq--7000-orange?style=for-the-badge)" />
&#x20; \<img src="[https://img.shields.io/badge/BOARD-Arty%20Z7--20-green?style=for-the-badge](https://img.shields.io/badge/BOARD-Arty%20Z7--20-green?style=for-the-badge)" />
&#x20; \<img src="[https://img.shields.io/badge/TOOL-Vivado-red?style=for-the-badge](https://img.shields.io/badge/TOOL-Vivado-red?style=for-the-badge)" />
\</p>

---

## ◈ Navigation

[Overview](#-overview) ·
[Architecture](#-logic-architecture) ·
[Truth Table](#-truth-table) ·
[Hardware](#-hardware-configuration) ·
[Getting Started](#-getting-started) ·
[Project Structure](#-project-structure)

---

## ◈ Overview

The goal of this project is to implement and test four fundamental Boolean operations using a physical FPGA development board.

Two onboard switches provide binary input signals. Four LEDs display the results of the implemented logic functions.

### Implemented Logic Gates

| Gate | Boolean Expression | Output |
| :--: | :----------------: | :----: |
|  OR  |      `A OR B`      |  LED0  |
|  AND |      `A AND B`     |  LED1  |
|  XOR |      `A XOR B`     |  LED2  |
|  NOT |       `NOT A`      |  LED3  |

\<p align="center">
&#x20; \<b>2 Inputs → 4 Logic Functions → 4 LED Outputs\</b>
\</p>

## ◈ Logic Architecture

The design is purely combinational. Every output is calculated directly from the input signals without a clock.

```mermaid
flowchart TB
    A["SW0 · Input A"]
    B["SW1 · Input B"]

    A --> OR["OR Gate"]
    B --> OR

    A --> AND["AND Gate"]
    B --> AND

    A --> XOR["XOR Gate"]
    B --> XOR

    A --> NOT["NOT Gate"]

    OR --> L0["LED0"]
    AND --> L1["LED1"]
    XOR --> L2["LED2"]
    NOT --> L3["LED3"]
```

### VHDL Implementation

The logic is described using concurrent signal assignments:

```vhdl
or_o  <= a or b;
and_o <= a and b;
xor_o <= a xor b;
not_o <= not a;
```

No clock signal or sequential process is required.

## ◈ Truth Table

The following table presents all possible input combinations and expected output values.

|  A  |  B  |  OR | AND | XOR | NOT A |
| :-: | :-: | :-: | :-: | :-: | :---: |
|  0  |  0  |  0  |  0  |  0  |   1   |
|  0  |  1  |  1  |  0  |  1  |   1   |
|  1  |  0  |  1  |  0  |  1  |   0   |
|  1  |  1  |  1  |  1  |  0  |   0   |

## ◈ Hardware Configuration

| Parameter                     | Specification       |
| ----------------------------- | ------------------- |
| Development Board             | Digilent Arty Z7-20 |
| FPGA Device                   | XC7Z020-1CLG400C    |
| FPGA Family                   | Xilinx Zynq-7000    |
| Hardware Description Language | VHDL                |
| Development Environment       | Xilinx Vivado       |
| I/O Standard                  | LVCMOS33            |

### Pin Assignment

| Signal  | FPGA Pin | Board Component |
| ------- | :------: | --------------- |
| `a`     |    M20   | SW0             |
| `b`     |    M19   | SW1             |
| `or_o`  |    R14   | LED0            |
| `and_o` |    P14   | LED1            |
| `xor_o` |    N16   | LED2            |
| `not_o` |    M14   | LED3            |

All pin assignments are defined in `Arty_Z7.xdc`.

## ◈ Getting Started

### Requirements

- Xilinx Vivado Design Suite
- Digilent Arty Z7-20 FPGA board
- USB data cable

### Build Instructions

**1. Clone the repository**

```bash
git clone https://github.com/raptor9923/Basic-Gates-Arty-Z7-20.git
```

**2. Open the project**

Open `project_1.xpr` in Xilinx Vivado.

**3. Generate the FPGA bitstream**

Run the following steps in Vivado:

1. Run Synthesis.
2. Run Implementation.
3. Generate Bitstream.

**4. Program the FPGA**

1. Connect the Arty Z7-20 board via USB.
2. Open Hardware Manager.
3. Select Open Target → Auto Connect.
4. Select Program Device.
5. Load the generated `.bit` file.

**5. Test the design**

Change SW0 and SW1 and observe the output LEDs.

The results should match the truth table above.

## ◈ Project Structure

```text
Basic-Gates-Arty-Z7-20/
│
├── project_1.xpr
├── README.md
├── .gitignore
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

## ◈ Key Design Characteristics

- Combinational logic implementation.
- Four independent Boolean functions.
- Two physical switch inputs.
- Four physical LED outputs.
- No clock or reset required.
- Pin assignments defined using XDC constraints.

---

\<p align="center">   \<b>Built with VHDL · Tested on Digilent Arty Z7-20\</b>   \<br>   \<sub>FPGA · Digital Logic · Hardware Design\</sub> \</p>
