# Intelligent CPU Threat Detection and Simulation System

A console project written entirely in **x86 assembly language (MASM)** with the **Irvine32** library. It builds a virtual CPU, runs small assembly-style programs on it, and watches every instruction for suspicious behaviour.

Built for the Computer Organization and Assembly Language (COAL) course.

> **Note:** all threats in this project are simulated rule violations inside the virtual CPU. Nothing here attacks or modifies your real computer.

## Overview

The project has two layers:

- **The real CPU** runs our assembly program.
- **The virtual CPU** is built inside that program from variables and arrays: four registers (AX, BX, CX, DX), a block of virtual memory, virtual flags and a program counter.

A rule-based threat detector checks each virtual instruction after it executes. When a rule is broken, it records an alert with a type and a severity, and the final report summarizes everything.

## Features

- Virtual CPU with four general-purpose registers, flags (zero, carry, sign) and a program counter
- ALU with ADD, SUB, MUL, DIV, AND, OR and XOR, using real x86 instructions
- 256-cell virtual memory with bounds checking
- Fetch-decode-execute interpreter for encoded assembly-style programs
- Threat detection engine with five rules and three severity levels
- Security report on screen and saved to a log file
- Menu-driven console interface with colour-coded output
- Binary, hexadecimal and decimal display of values

## How it works

Each virtual instruction is stored as four numbers: opcode, destination, source, and source type.

```asm
program1  DWORD OP_MOV, REG_AX, 10,     SRC_IMM    ; MOV AX, 10
          DWORD OP_MOV, REG_BX, 5,      SRC_IMM    ; MOV BX, 5
          DWORD OP_ADD, REG_AX, REG_BX, SRC_REG    ; ADD AX, BX
          DWORD OP_SUB, REG_AX, 2,      SRC_IMM    ; SUB AX, 2
          DWORD OP_HLT, 0, 0, 0                    ; HLT
```

The interpreter repeats this cycle until it reaches `HLT` or a blocked threat:

1. **Fetch:** find the instruction record using the virtual program counter.
2. **Decode:** select the handler for the opcode.
3. **Execute:** call the ALU or memory procedure.
4. **Update:** advance the PC, count the instruction, and call the threat detector.

The ALU copies the real hardware flags into the virtual flags:

```asm
add   eax, ebx     ; real ALU operation
pushfd             ; push the real EFLAGS register
pop   edx          ; bit 0 = CF, bit 6 = ZF, bit 7 = SF
                   ; these bits become the virtual flags
```

Memory accesses are checked before the array is touched:

```asm
cmp   edx, MEMORY_SIZE   ; EDX = address being accessed
jae   InvalidAccess      ; unsigned compare also catches negative addresses
```

## Virtual instruction set

| Instruction | Operands | Description |
| --- | --- | --- |
| `MOV` | dest, src | Copy a value (register, immediate or memory) |
| `ADD` / `SUB` | reg, reg or value | Add or subtract |
| `MUL` / `DIV` | reg, reg or value | Multiply or divide |
| `AND` / `OR` / `XOR` | reg, reg or value | Bitwise operations |
| `CMP` | reg, reg or value | Compare and set flags only |
| `HLT` | none | Stop the program |

Any other opcode is treated as unauthorized and reported to the detector.

## Threat detection rules

| Rule | Threat type | Severity |
| --- | --- | --- |
| Memory address outside 0 to 255 | Invalid Memory Access | HIGH |
| Opcode not in the instruction set | Unauthorized Instruction | HIGH |
| Division by zero | Divide By Zero | MEDIUM |
| Same instruction repeated too many times in a row | Suspicious Pattern | MEDIUM |
| Instruction count above the limit | Resource Abuse | LOW |

## Project structure

```text
.
├── main.asm          menu and program entry
├── constants.inc     shared constants (opcodes, memory size, severity codes)
├── cpu.asm           virtual CPU and registers
├── alu.asm           ALU procedures
├── memory.asm        virtual memory
├── interpreter.asm   fetch-decode-execute
├── threat.asm        threat detection rules and log
├── report.asm        security report and log file
├── programs.asm      encoded normal and malicious test programs
├── logs/             generated security log
└── README.md
```

## Requirements

- Windows
- Visual Studio 2019 or 2022 with the **Desktop development with C++** workload (this includes MASM)
- The **Irvine32** library from the Irvine COAL textbook (for example installed in `C:\Irvine`)
- A **32-bit (x86 / Win32)** build target

## Build and run

1. Clone the repository:

   ```text
   git clone https://github.com/YOURUSERNAME/cpu-threat-detection-asm.git
   ```

2. Open the solution file in Visual Studio. If you create a new empty project instead, add all `.asm` files and enable MASM under **Build Dependencies → Build Customizations**.
3. Set the platform to **x86**.
4. Check these project settings (the paths depend on where Irvine32 is installed):
   - **Microsoft Macro Assembler → General → Include Paths:** the Irvine folder
   - **Linker → General → Additional Library Directories:** the Irvine folder
   - **Linker → Input → Additional Dependencies:** `Irvine32.lib; kernel32.lib; user32.lib`
   - **Linker → System → SubSystem:** Console
   - **Linker → Advanced → Image Has Safe Exception Handlers:** No
5. Build and run with **Ctrl + F5**.

Every `.asm` file starts with:

```asm
.386
.model flat, stdcall
INCLUDE Irvine32.inc
```

## Usage

```text
========================================
           MAIN MENU
========================================

1. Initialize CPU
2. View CPU Registers
3. Perform ALU Operations
4. Manage Memory
5. Execute Instructions
6. Run Threat Detection
7. View Security Report
8. Exit
```

A typical session: choose **1** to reset the CPU, **5** to run a test program, **6** to scan for threats, and **7** to view the report and save it to `logs/security_log.txt`.

## Test programs

| Program | What it does | Expected result |
| --- | --- | --- |
| Normal | Loads values, adds and subtracts, stores and loads from valid memory, halts | No threats |
| Malicious | Writes and reads outside memory, divides by zero, runs an unknown opcode, repeats an instruction | One alert per violation |

## Example output

```text
========================================
           SECURITY SCANNER
========================================

[OK] Register status: Normal
[OK] Instruction status: Normal
[!!] Memory access: Invalid address
[OK] CPU resource status: Normal

----------------------------------------
THREAT DETECTED
----------------------------------------

Threat Type: Invalid Memory Access
Severity: HIGH
Status: BLOCKED

========================================
```

<!-- Add screenshots of your own program here, for example:
![Main menu](docs/screenshots/menu.png)
-->

## COAL concepts demonstrated

| Topic | Where it appears |
| --- | --- |
| Number systems | Binary, hex and decimal display |
| Registers | Real x86 registers and the four virtual registers |
| ALU and flags | `ADD`, `SUB`, `MUL`, `DIV`, `AND`, `OR`, `XOR`, `PUSHFD` |
| Memory and addressing | `DWORD`, `DUP`, direct, indirect and indexed addressing |
| Control flow | `CMP`, `JMP`, conditional jumps, `LOOP`, jump table |
| Procedures and the stack | `CALL`, `RET`, `PUSH`, `POP`, `USES` |
| Instruction cycle | Fetch, decode, execute |
| File I/O | Log file with `CreateOutputFile`, `WriteToFile`, `CloseFile` |

## Project status

- [ ] Constants and CPU state
- [ ] ALU
- [ ] Virtual memory
- [ ] Interpreter
- [ ] Threat detection
- [ ] Report and log file
- [ ] Menu and test programs

## Author

**Haiqa Khalil**
UET · Computer organization and Assembly Language · 3rd Semster
Instructor: Sir Ali
