\# Basic Logic Gates – Arty Z7-20



\## Project Overview



This project implements four basic logic gates using VHDL on the \*\*Digilent Arty Z7-20 FPGA development board\*\*.



The design demonstrates fundamental digital logic operations:



\- OR

\- AND

\- XOR

\- NOT



Two onboard switches are used as inputs, while four onboard LEDs display the outputs of the logic gates.



\## Hardware



\- \*\*FPGA Board:\*\* Digilent Arty Z7-20

\- \*\*FPGA Device:\*\* Xilinx Zynq-7000 XC7Z020-1CLG400C

\- \*\*Inputs:\*\* 2 onboard switches (SW0, SW1)

\- \*\*Outputs:\*\* 4 onboard LEDs (LED0–LED3)



\## Development Tools



\- Xilinx Vivado Design Suite

\- VHDL

\- Git

\- GitHub



\## Logic Functions



The design contains four combinational logic operations:



| Output | Logic Function | Description |

|---|---|---|

| `or\_o` | A OR B | Logical OR |

| `and\_o` | A AND B | Logical AND |

| `xor\_o` | A XOR B | Exclusive OR |

| `not\_o` | NOT A | Logical negation of input A |



All outputs are described using concurrent signal assignments in VHDL.



\## Pin Mapping



The following table shows the FPGA pin assignments defined in the XDC constraints file.



| Signal | FPGA Pin | Board Component |

|---|---|---|

| `a` | M20 | SW0 |

| `b` | M19 | SW1 |

| `or\_o` | R14 | LED0 |

| `and\_o` | P14 | LED1 |

| `xor\_o` | N16 | LED2 |

| `not\_o` | M14 | LED3 |



\*\*I/O Standard:\*\* LVCMOS33



\## Truth Table



The expected output values for all possible input combinations are shown below.



| SW0 (A) | SW1 (B) | LED0 (OR) | LED1 (AND) | LED2 (XOR) | LED3 (NOT A) |

|---:|---:|---:|---:|---:|---:|

| 0 | 0 | 0 | 0 | 0 | 1 |

| 0 | 1 | 1 | 0 | 1 | 1 |

| 1 | 0 | 1 | 0 | 1 | 0 |

| 1 | 1 | 1 | 1 | 0 | 0 |



\## Project Structure



```text

Basic-Gates-Arty-Z7-20/

│

├── .gitignore

├── README.md

├── project\_1.xpr

│

└── project\_1.srcs/

&#x20;   ├── constrs\_1/

&#x20;   │   └── new/

&#x20;   │       └── Arty\_Z7.xdc

&#x20;   │

&#x20;   └── sources\_1/

&#x20;       └── new/

&#x20;           └── Basic Gates.vhd

```



\## How to Run



1\. Clone or download this repository.

2\. Open Xilinx Vivado Design Suite.

3\. Open the project file `project\_1.xpr`.

4\. Verify the target FPGA device and XDC pin assignments.

5\. Run \*\*Synthesis\*\*.

6\. Run \*\*Implementation\*\*.

7\. Generate the \*\*Bitstream\*\*.

8\. Connect the Arty Z7-20 board to your computer using USB.

9\. Open \*\*Hardware Manager\*\* and select \*\*Auto Connect\*\*.

10\. Program the FPGA using the generated bitstream.

11\. Test the design using switches SW0 and SW1.

12\. Observe the results on LEDs LED0–LED3.



\## Expected Results



Changing the positions of SW0 and SW1 should immediately update the LED outputs according to the truth table.



The NOT output (`not\_o`) is the logical negation of input A only.



\## Repository



GitHub: https://github.com/raptor9923/Basic-Gates-Arty-Z7-20



\---



\*\*Project:\*\* Basic Logic Gates  

\*\*Platform:\*\* Digilent Arty Z7-20  

\*\*Language:\*\* VHDL  

\*\*FPGA Family:\*\* Xilinx Zynq-7000

