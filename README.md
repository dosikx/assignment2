# assignment2
ASSEMBLER
A. Project OverviewThis project is part of Assignment 2 in x86-64 assembly using NASM and SASM. The goal of the Register and Memory Operations Analyzer (register_analyzer.asm) is to show how x86-64 registers work, how memory addressing modes find data, how processor flags react to arithmetic operations, and how bitwise instructions change individual bits.   In this program, I implemented:General-purpose register loading and size experiments (RAX, EAX, AX, AH, AL, and similar register groups)Register, immediate, direct, register indirect, based-indexed, and displacement/indexed memory addressing on a 64-bit arrayFlag experiments for Zero Flag (ZF), Carry Flag (CF), Sign Flag (SF), and Overflow Flag (OF)Bitwise operations (AND, OR, XOR, NOT) on 8-bit values stored in memory   
B. Register Organization
General-Purpose Registers and Register Sizes
In x86-64, general-purpose registers such as RAX, RBX, RCX, and RDX are 64 bits wide. Each of them has smaller parts that share the same lower bits:
RAX (64 bits) -> EAX (lower 32 bits) -> AX (lower 16 bits) -> AH (bits 8–15) and AL (bits 0–7)
RBX, RCX, and RDX follow the same structure with EBX/BX/BH/BL, ECX/CX/CH/CL, and EDX/DX/DH/DL.General-Purpose vs. Special-Purpose Registers
General-purpose registers (RAX, RBX, RCX, RDX, etc.) are used for data movement, calculations, counters, and addresses.
Special-purpose registers have specific roles in program execution and control:
RIP (Instruction Pointer): holds the address of the next instruction to run. It moves forward instruction by instruction (or jumps during branches/calls).
RFLAGS (Processor Flags): stores status and control flags (such as ZF, CF, SF, OF) after operations.
RSP (Stack Pointer): points to the current top of the stack.
RBP (Base Pointer): often used as a stable reference point inside a stack frame.
CS, DS, SS, ES (Segment Registers): historical/conceptual segment selectors (CS for code, DS for data, SS for stack, ES for extra data). In standard 64-bit user code, we do not modify them manually
C. Addressing Modes
Register and Immediate Addressing
mov rax, rbx — Register addressing: copies data from source register RBX to destination register RAX.
mov rcx, 100 — Immediate addressing: loads the constant 100 (source) into destination register RCX.
mov rdx, 0x1234 — Immediate addressing: loads the hex constant 0x1234 (source) into destination register RDX
Processor Flags
Zero Flag (ZF): set to 1 when the result of an operation is 0; otherwise 0.
Carry Flag (CF): set to 1 when an unsigned operation produces a carry out or a borrow; otherwise 0.
Sign Flag (SF): copies the most significant bit (sign bit) of the result (1 if negative in two's complement, 0 if non-negative).
Overflow Flag (OF): set to 1 when signed arithmetic overflows the signed range of the destination size; otherwise
Bitwise Operations
Using bit_a = 0x3C (00111100b) and bit_b = 0x0F (00001111b) in 8-bit AL:
AND: sets a bit to 1 only if the bit is 1 in both operands (useful for masking bits).
OR: sets a bit to 1 if the bit is 1 in either operand (useful for setting bits).
XOR: sets a bit to 1 if the corresponding bits are different (useful for toggling bits or clearing a register with itself).
L
NOT: flips every bit (0 -> 1, 1 -> 0) in AL and does not modify processor flags.
Working on this assignment helped me see how data and instructions actually behave inside an x86-64 CPU. I learned how smaller registers fit inside 64-bit registers, why writing to a 32-bit register like EAX clears the upper half of RAX, and how RIP, RSP, and RFLAGS track execution and results. Using scale *8 with 64-bit array elements also made memory address calculation much clearer, and testing flags showed why CF and OF have different meanings depending on whether numbers are treated as unsigned or signed.
