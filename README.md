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

![Environment Setup](docs/screenshots/01-environment-setup.png)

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

**Example from Part A:**

```nasm
qword_value dq 0x1122334455667788
```

Original hexadecimal value:

`0x1122334455667788`

Byte order in memory (from the lowest to the highest address):

`88 77 66 55 44 33 22 11`

| Memory offset | Stored byte |
|---|---|
| +0 | 0x88 |
| +1 | 0x77 |
| +2 | 0x66 |
| +3 | 0x55 |
| +4 | 0x44 |
| +5 | 0x33 |
| +6 | 0x22 |
| +7 | 0x11 |

The least significant byte (0x88) is stored at the lowest
memory address, while the most significant byte (0x11)
is stored at the highest memory address.### Little-Endian Byte Ordering

The x86-64 architecture uses little-endian byte ordering. This means that the least significant byte is stored at the lowest memory address.

The original value of `qword_value` is:

`0x1122334455667788`

The expected order of its bytes in memory, from the lowest to the highest address, is:

`88 77 66 55 44 33 22 11`

### Data Representation Analysis

#### Q1 
    Binary, decimal, and hexadecimal number systems have different bases. Binary uses base 2 and contains only two digits: 0 and 1. Decimal uses base 10 with digits from 0 to 9. Hexadecimal uses base 16 with digits from 0 to 9 and letters from A to F. All three systems can represent the same numerical value.

#### Q2 
    The decimal number 42 is represented as 00101010 in 8-bit binary and 0x2A in hexadecimal.

#### Q3
    In x86-64 architecture, a byte contains 8 bits, a word contains 16 bits, a doubleword contains 32 bits, and a quadword contains 64 bits 

#### Q4
    Unsigned integers represent zero and positive numbers, while signed integers can represent negative numbers, zero, and positive numbers. In signed integer representation using two's complement, the most significant bit indicates whether the number is negative.

#### Q5
    A negative integer is represented using two's complement. To obtain the negative representation of a positive number, all bits are inverted and then 1 is added to the result. This method allows the processor to use the same addition instruction for signed and unsigned integers.

#### Q6
    The x86-64 architecture uses little-endian byte ordering because it follows the design of earlier x86 processors and maintains backward compatibility. In little-endian representation, the least significant byte is stored at the lowest memory address. This also allows the lower bytes of a larger integer to be accessed from its starting address.

**Example from Part A:**

```nasm
qword_value dq 0x1122334455667788
```

Original hexadecimal value:

`0x1122334455667788`

Byte order in memory (from the lowest to the highest address):

`88 77 66 55 44 33 22 11`

| Memory offset | Stored byte |
|---|---|
| +0 | 0x88 |
| +1 | 0x77 |
| +2 | 0x66 |
| +3 | 0x55 |
| +4 | 0x44 |
| +5 | 0x33 |
| +6 | 0x22 |
| +7 | 0x11 |

The least significant byte (0x88) is stored at the lowest
memory address, while the most significant byte (0x11)
is stored at the highest memory address.

#### Q7
    A CPU register is a small and fast storage location inside the processor. Registers are used to hold data, addresses, and intermediate results during instruction execution. A memory location is an addressable storage area in memory where program data can be stored. Registers are generally faster than memory, but their number and capacity are limited.

#### Q8
    When MOVZX loads a smaller value into a 64-bit register, it copies the original bits into the lower part of the register and fills the remaining upper bits with zeros. This process is called zero extension. The original unsigned numerical value is preserved.

#### Q9
    MOV copies data from a source operand to a destination operand. MOVZX copies a smaller value into a larger register and fills the remaining upper bits with zeros. MOV generally uses operands of matching sizes, while MOVZX is specifically designed for zero extension.

#### Q10
    The instruction pointer, called RIP in x86-64, tracks the address of the next instruction to be executed. It is updated as the processor executes instructions. General-purpose registers store data, memory addresses, operands, and intermediate results. They are used by the processor to perform arithmetic, logical, and data transfer operations.

## D. Implementation and Results

### Data Transfer and Register Operations

The program uses MOV and MOVZX to transfer data between memory and CPU registers.

MOV copies data from a source operand to a destination operand. MOVZX loads a smaller unsigned value into a larger register and fills the upper bits with zeros.

The byte and word values are loaded using MOVZX. The doubleword value is loaded into EDX, which automatically clears the upper 32 bits of RDX. Quadword values are loaded directly into 64-bit registers using MOV.

### Memory Storage

Six separate memory locations are declared in the `.bss` section using the `resq` directive. Each location reserves eight bytes.

Registers are used as intermediate storage because the standard MOV instruction does not support direct memory-to-memory transfers.

### Expected Results

| Variable      | Register | Expected stored value |
| ------------- | -------- | --------------------- |
| byte_value    | RAX      | 0x2A                  |
| word_value    | RCX      | 0x1234                |
| dword_value   | RDX      | 0x12345678            |
| qword_value   | R8       | 0x1122334455667788    |
| first_number  | R9       | 125                   |
| second_number | R10      | 8                     |

The SASM debugger is used to inspect the registers and verify the values stored in memory.

### Screenshots

**Register loading:**

![Register-loading](docs/screenshots/03-register-loading.png)


**Memory storage:**

![Memory-storage](docs/screenshots/04-memory-storage.png)

The first MOV instruction loads the value of `first_number` into the RAX register.

The second MOV instruction copies the value from RAX into `stored_number`.

The XOR instruction sets the return value to zero, and RET returns control to the calling function.

The PUSH and POP instructions are used to preserve and restore the RBP register.

### Basic Arithmetic Operations

The program performs basic arithmetic operations using CPU registers. The original values are loaded from memory before each calculation to prevent previous operations from affecting the next result.

The ADD instruction adds two values, while SUB subtracts the source operand from the destination operand. The IMUL instruction performs signed integer multiplication.

For unsigned division, the DIV instruction uses RDX and RAX together as the dividend. RDX is cleared before the division. After execution, RAX contains the quotient and RDX contains the remainder.

The program also performs signed addition using the negative value stored in `signed_number`. The ADD instruction works with negative integers because x86-64 uses two's complement representation.

### Arithmetic Results

| Operation          | Calculation | Expected result | Actual result |
| ------------------ | ----------- | --------------: | ------------- |
| Addition           | 125 + 8     |             133 |   133         |
| Subtraction        | 125 - 8     |             117 |   117         |
| Multiplication     | 125 × 8     |            1000 |   1000        |
| Division quotient  | 125 / 8     |              15 |   15          |
| Division remainder | 125 mod 8   |               5 |   5           |
| Signed addition    | -37 + 8     |             -29 |   -29         |

All arithmetic results are stored in separate memory locations declared in the `.bss` section.

![Arithmetic-results](docs/screenshots/05-arithmetic-results.png)

### Program Verification

The program was verified using the SASM debugger and GDB memory inspection commands.

I inspected the general-purpose registers to confirm that the original values were loaded correctly from memory. I also checked the memory locations declared in the `.bss` section to verify that the register values and arithmetic results were stored correctly.

The arithmetic results were compared with the expected values. Special attention was given to unsigned division because the DIV instruction stores the quotient in RAX and the remainder in RDX.

The little-endian representation was inspected by displaying the eight individual bytes of `qword_value` in memory.

The signed arithmetic result was examined using both decimal and hexadecimal representations to demonstrate how negative integers are stored using two's complement.

### Memory Verification

The following GDB commands were used during verification:

- `x/6xg &stored_byte` — inspect the stored register values.
- `x/6dg &addition_result` — inspect the arithmetic results.
- `x/8xb &qword_value` — inspect little-endian byte ordering.
- `x/1dg &signed_result` — inspect the signed decimal result.
- `x/1xg &signed_result` — inspect the hexadecimal representation of the signed result.

### Verification Screenshots

**Little-endian byte ordering:**

![Little-endian verification](docs/screenshots/06-little-endian-verification.png)

**Signed number representation:**

![Signed number verification](docs/screenshots/07-signed-number-verification.png)


## F. Reflection

During the initial stage of this assignment, I learned how to configure an assembly programming environment and understand the basic structure of a NASM program.

Unlike high-level languages such as C++ and Java, assembly requires more direct interaction with CPU registers and memory. I also learned how to use the SASM debugger and inspect the execution of individual instructions.

The remaining parts of the assignment will help me develop a better understanding of data representation and arithmetic operations at the processor level.
