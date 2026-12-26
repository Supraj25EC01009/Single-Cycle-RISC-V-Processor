# Single-Cycle RISC-V Processor Using Verilog HDL

## Overview

This project implements a **32-bit Single-Cycle RISC-V Processor** using Verilog HDL. The processor is based on a subset of the RISC-V RV32I instruction set architecture (ISA), where each instruction is designed to execute within a single clock cycle.

The project focuses on understanding processor architecture, instruction execution, datapath design, control signal generation, and RTL simulation using Xilinx Vivado.

## Objectives

- Understand the internal architecture of a RISC-V processor.
- Design and implement a single-cycle datapath.
- Develop individual processor components using Verilog HDL.
- Implement instruction decoding and ALU control logic.
- Simulate and verify processor operations using Vivado.

## Architecture and Modules

The processor consists of the following major components:

| Module | Description |
|---|---|
| Instruction Fetch Unit | Fetches instructions using the program counter (PC). |
| Instruction Memory | Stores instructions and provides instruction data. |
| Control Unit | Decodes instructions and generates control signals. |
| Register File | Contains 32 general-purpose registers with x0 hardwired to zero. |
| ALU | Performs arithmetic, logical, and comparison operations. |
| Immediate Generator | Generates immediate values from instruction fields. |
| Data Memory | Supports memory read and write operations. |
| Datapath | Connects processor components and manages data flow. |

## Supported Instructions

The processor implements a subset of RV32I instructions, including:

**1. R-Type Instructions**
- ADD
- SUB
- SLL
- SLT
- SLTU
- XOR
- SRL
- SRA
- OR
- AND

**2. I-Type Instructions**
- ADDI
- SLLI
- SLTI
- SLTIU
- XORI
- SRLI
- SRAI
- ORI
- ANDI

**3. Load and Store Instructions**
- LW
- SW

**4. Branch Instructions**
- BEQ
- BNE
- BGE
- BLT

**5. Other Instructions**
- LUI
- JAL

## Technologies Used

- **Hardware Description Language:** Verilog HDL
- **IDE / Simulation Tool:** Xilinx Vivado
- **Architecture:** RISC-V (RV32I subset)
- **Design Type:** Single-Cycle Processor

## Verification and Simulation

The processor was tested through Verilog testbench simulation in Xilinx Vivado.

The following operations were checked:

- Arithmetic and logical instruction execution.
- ALU control signal generation.
- Register read and write operations.
- x0 register protection.
- Load and store memory operations.
- Conditional branch decisions, including taken and not-taken cases.
- LUI and JAL instruction behaviour.
- Program counter updates and reset behaviour.

## Learning Outcomes

Through this project, I gained practical experience in:

- RISC-V instruction set architecture.
- Single-cycle processor design.
- RTL design using Verilog HDL.
- Datapath and control unit implementation.
- ALU design and instruction decoding.
- Digital system simulation and debugging using Vivado.

## Future Improvements

- Extend support to additional RV32I instructions.
- Improve load/store support for different data widths.
- Implement additional jump and control-flow instructions.
- Enhance memory handling and instruction verification.

## Conclusion

This project demonstrates the design and simulation of a 32-bit single-cycle RISC-V processor using Verilog HDL. Implementing its major components provided hands-on experience with computer architecture, digital logic design, and hardware description languages.