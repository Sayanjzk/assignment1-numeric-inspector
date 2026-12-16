# Assignment 1: Numeric Data Inspector

## A. Project overview

This program shows how various numbers are stored and processed. It declares values of several sizes,loads them from memory into registers,copies them to new memory locations,and performs arithmetic. The results are inspected in the SASM debugger.The program also prints the six arithmetic results as an optional extra check.


## B. Environment and program structure

- **Environment:** Ubuntu, SASM IDE, NASM assembler, x64 mode.
- **`.data`:** variables with initial values.
- **`.bss`:** reserved memory for results without initial values.
- **`.text`:** instructions that execute.
- **`global main` and `main:`:** expose `main` to the linker and mark the entry point.

A register is a small storage location inside the CPU. A memory location is in RAM and has an address.

## C. Data Representation

My program uses four data sizes. A byte is 8 bits, a word is 16 bits, a doubleword is 32 bits, and a quadword is 64 bits. In NASM, I declared them with `db`, `dw`, `dd`, and `dq`.

The values in my program can be written in different number systems:

| Variable | Decimal | Hexadecimal | Binary |
|---|---:|---|---|
| `byte_value` | 42 | `0x2A` | `00101010` |
| `word_value` | 4660 | `0x1234` | `00010010 00110100` |
| `dword_value` | 305419896 | `0x12345678` | `00010010 00110100 01010110 01111000` |
| `first_number` | 125 | `0x7D` | `01111101` |
| `second_number` | 8 | `0x08` | `00001000` |

A signed number can be negative. My `signed_number` is `-37`. The computer stores negative integers using two's complement: it inverts the bits of the positive number and adds one. In 64 bits, `-37` is `0xFFFFFFFFFFFFFFDB`. The signed calculation in my program gives `-29`, which is `0xFFFFFFFFFFFFFFE3` in 64-bit hexadecimal.

My `qword_value` is `0x1122334455667788`. x86-64 uses little endian, so the lowest byte is stored first. In memory, its bytes appear in this order: `88 77 66 55 44 33 22 11`.

## D. Implementation and results

The program loads small values with `movzx`, the doubleword with `mov eax, ...`, and 64-bit values with `mov`. It uses `add`, `sub` and `imul` on registers. Before unsigned `div r9`, it clears `rdx`, so the dividend is `RDX:RAX = 0:125`. After division, `rax` contains the quotient and `rdx` the remainder. The same `add` instruction handles `-37 + 8` because signed values use two's complement.

| Memory variable | Expected | Actual observed | Verification |
| --- | ---: | ---: | --- |
| `stored_byte` | 42 | 42 | SASM memory panel and output |
| `stored_word` | 4660 | 4660 | SASM memory panel and output |
| `stored_dword` | 305419896 | 305419896 | SASM memory panel and output |
| `stored_qword` | `0x1122334455667788` | `0x1122334455667788` | SASM memory panel and output |
| `stored_first` | 125 | 125 | `r8 = 125`; SASM memory panel and output |
| `stored_second` | 8 | 8 | `r9 = 8`; SASM memory panel and output |
| `sum_result` | 133 | 133 | SASM memory panel and output |
| `sub_result` | 117 | 117 | SASM memory panel and output |
| `mul_result` | 1000 | 1000 | SASM memory panel and output |
| `div_quotient` | 15 | 15 | SASM memory panel and output |
| `div_remainder` | 5 | 5 | SASM memory panel, output, and `rdx` register |
| `signed_result` | -29 | -29 | SASM memory panel, output, and `rax` register |

The debugger stopped before the final `xor eax, eax`. The screenshots show `r8 = 125`, `r9 = 8`, `rdx = 5`, `rax = -29`, and the six results in the memory panel and output. The source values and their stored copies still need direct inspection in the memory panel.

![First five arithmetic results in memory](docs/screenshots/memory-results-top.png)

![Result in memory](docs/screenshots/memory-results-bottom.png)

![Arithmetic results and registers](docs/screenshots/registers-results.png)

![Input registers after the calculations](docs/screenshots/registers-inputs.png)

![Result in memory addition](docs/screenshots/memory-results-addition.png)

## E. How to assemble, run and inspect

1. Open SASM in Ubuntu and choose **NASM** and **x64** in **Settings → Build**.
2. Open `src/numeric_inspector.asm` and save it.
3. Use **Build and Run** (F9). Successful assembly prints 133, 117, 1000, 15, 5, and -29 on separate lines.
4. Put a breakpoint on `xor eax, eax` near the end and start debugging (F5).
5. Inspect `r8`, `r9`, `rax`, `rdx` and the result variables in the memory window. Record the actual values above and capture screenshots.

## F. Reflection

Before this assignment,i was scared of the syntax but after understanding something,i feel like programmer many years ago.The first useful idea was that a variable is stored in memory while arithmetic usually happens in registers.I also learned that `db`, `dw`, `dd` and `dq` choose the data size, and that brackets in NASM mean I am reading or writing memory. Loading a byte with `movzx` makes the remaining bits zero, which is different from just moving a full 64-bit value.

The hardest part was to get used to syntax. Compared with a high-level language, I had to state every transfer and calculation explicitly. Stepping through the instructions in SASM should help me connect each line of code with the register and memory values. 
