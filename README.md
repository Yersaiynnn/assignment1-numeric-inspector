# Assignment 1: Assembly Basics, Data Representation, and NASM Syntax

**Student:** Kerney Yersaiyn  
**Group:** IT-2604

## A. Project Overview

The main purpose of this assignment is to understand the basics of x86-64 assembly programming using NASM.

The Numeric Data Inspector is designed to demonstrate how data is stored in memory, transferred between registers and memory, and processed using assembly instructions.

At the current stage, I have configured the development environment and created a simple working assembly program that demonstrates basic data transfer operations.

## B. Environment and Program Structure

### Development Environment

I use the following tools for this assignment:

| Component | Description |
|---|---|
| Windows | Main operating system |
| WSL2 | Allows me to run Linux on Windows |
| Ubuntu | Linux development environment |
| SASM | IDE for writing, assembling, and debugging assembly programs |
| NASM | Assembler that supports Intel syntax |
| GCC | Used to link the program |
| GDB | Debugger for inspecting registers and memory |
| Git | Version control system |

The development environment is configured to use NASM and the x86-64 architecture.

### Program Structure

My initial assembly program contains three main sections:

- `.data` — stores initialized data.
- `.bss` — reserves memory for variables without explicitly defined initial values.
- `.text` — contains executable instructions.

The `global main` directive makes the main symbol available to the linker, while the `main:` label marks the beginning of the main function.

### Registers and Memory

Registers are small and fast storage locations inside the CPU. Memory is used to store program instructions, variables, and other data.

In my program, the RAX register is used to transfer a value from one memory location to another.

## C. Data Representation

### Data Declaration and Sizes

In this program, I declared seven variables using four different NASM data directives.

| Variable | Directive | Initial value | Bytes | Bits |
|---|---|---|---:|---:|
| byte_value | db | 0x2A | 1 | 8 |
| word_value | dw | 0x1234 | 2 | 16 |
| dword_value | dd | 0x12345678 | 4 | 32 |
| qword_value | dq | 0x1122334455667788 | 8 | 64 |
| first_number | dq | 125 | 8 | 64 |
| second_number | dq | 8 | 8 | 64 |
| signed_number | dq | -37 | 8 | 64 |

The difference between these directives is the amount of memory allocated for each value.

- `db` (Define Byte) defines 1 byte.
- `dw` (Define Word) defines 2 bytes.
- `dd` (Define Doubleword) defines 4 bytes.
- `dq` (Define Quadword) defines 8 bytes.

The declared variables occupy a total of 39 bytes.

### Variables and Constants

A variable occupies a memory location and its value can be changed during program execution if the memory is writable.

A constant defined using the `equ` directive does not require a separate memory location.

In this program, `MULTIPLIER equ 3` defines a constant with the value 3.

### Number Systems

Binary, decimal, and hexadecimal are different ways of representing numerical values.

- Binary uses base 2.
- Decimal uses base 10.
- Hexadecimal uses base 16.

For example, the value stored in `byte_value` can be represented as:

| Number system | Value |
|---|---|
| Decimal | 42 |
| Binary | 00101010 |
| Hexadecimal | 0x2A |

### Signed and Unsigned Integers

Unsigned integers represent non-negative numbers, while signed integers can represent negative and positive numbers.

Negative integers are represented using two's complement. The variable `signed_number` contains -37, which has the following 64-bit hexadecimal representation:

`0xFFFFFFFFFFFFFFDB`

### Little-Endian Byte Ordering

The x86-64 architecture uses little-endian byte ordering. This means that the least significant byte is stored at the lowest memory address.

The original value of `qword_value` is:

`0x1122334455667788`

The expected order of its bytes in memory, from the lowest to the highest address, is:

`88 77 66 55 44 33 22 11`

The byte order in memory does not change the numerical value itself.## C. Data Representation

The initial program uses a 64-bit integer declared with the `dq` directive.

The `first_number` variable contains the decimal value 125, which can also be represented in hexadecimal and binary.

| Number system | Value |
|---|---|
| Decimal | 125 |
| Hexadecimal | 0x7D |
| Binary | 01111101 |

The `dq` directive defines a quadword, which occupies 8 bytes or 64 bits.

The `resq` directive reserves memory for a quadword. In my program, it is used to reserve memory for the `stored_number` variable.

The remaining data representation questions will be covered during the next stages of the assignment.

## D. Implementation and Results

### Data Transfer

The MOV instruction is used to copy data between registers and memory locations.

The first MOV instruction loads the value of `first_number` into the RAX register.

The second MOV instruction copies the value from RAX into `stored_number`.

The XOR instruction sets the return value to zero, and RET returns control to the calling function.

The PUSH and POP instructions are used to preserve and restore the RBP register.

### Expected and Actual Results

| Operation | Expected result | Actual result |
|---|---:|---|
| Load first_number into RAX | 125 | 125 |
| Store RAX in stored_number | 125 | 125 |
| Program execution | Successful | Successful |

The initial program was successfully assembled and executed in SASM without errors.

### Screenshots

![Environment Setup](docs/screenshots/01-environment-setup.png)

## E. Instructions to Assemble and Run

1. Open Ubuntu through WSL2.
2. Launch SASM.
3. Select NASM as the assembler.
4. Configure the x64 execution mode.
5. Open the `src/numeric_inspector.asm` file.
6. Press F9 to assemble and execute the program.
7. Press F5 to start debugging.
8. Use Step Into to execute instructions individually.
9. Inspect the register and memory values.

## F. Reflection

During the initial stage of this assignment, I learned how to configure an assembly programming environment and understand the basic structure of a NASM program.

Unlike high-level languages such as C++ and Java, assembly requires more direct interaction with CPU registers and memory. I also learned how to use the SASM debugger and inspect the execution of individual instructions.

The remaining parts of the assignment will help me develop a better understanding of data representation and arithmetic operations at the processor level.
