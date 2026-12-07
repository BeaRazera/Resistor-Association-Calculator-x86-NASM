[ Português ](README.pt-BR.md) | **English**

# Resistor Association Calculator (x86 / NASM)

An interactive command-line program written in x86 Assembly using NASM syntax and Linux `int 0x80` system calls to compute series and parallel resistor associations, store the resulting equivalent resistance, and reuse it in follow-up calculations.

![Assembly](https://img.shields.io/badge/Assembly-NASM-blue?style=flat-square)
![Platform](https://img.shields.io/badge/Platform-Linux%20x86-lightgrey?style=flat-square)

## Features

- **Two-Resistor Input:** Prompts for the values of two resistors (`R1` and `R2`) and converts ASCII digits into numeric values.
- **Series & Parallel Selection:** Lets the user choose between series (`1`) or parallel (`2`) association.
- **Equivalent Resistance Calculation:** Computes $R_{eq} = R_1 + R_2$ for series and $R_{eq} = \frac{R_1 \cdot R_2}{R_1 + R_2}$ (integer division) for parallel, checking for a zero denominator.
- **Result Reuse Loop:** Stores the computed equivalent resistance (`req_guardado`) and asks whether to perform another operation (`S`/`s` or `N`/`n`). When confirmed, prompts for a new resistor value and returns to the association selection step.
- **Formatted Output:** Converts the numeric result into ASCII digits without leading zeros and displays it cleanly.

## Concepts Applied

- Linux system calls (`sys_read` / `eax = 3`, `sys_write` / `eax = 4`, `sys_exit` / `eax = 1`) via `int 0x80`.
- ASCII-to-integer parsing and integer-to-ASCII conversion using repeated division by `10`.
- Arithmetic instructions (`add`, `imul`, `div`) and division-by-zero validation.
- Memory allocation and state tracking across `.data` and `.bss`.
- Conditional jumps (`cmp`, `je`, `jne`, `jl`, `jg`, `jnz`) for selection, reuse flow, and error handling.

## How to Run

### Online (No Installation Required)
1. Open the [JDoodle Online NASM Compiler](https://www.jdoodle.com/compile-assembler-nasm-online).
2. Paste the Assembly source code into the editor and run it directly in the browser.

### Locally on Linux
Requires **NASM** and a 32-bit x86 linker (`ld`):
