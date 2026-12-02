PROJECT NAME -> 8-Bit Accumulator based multi cycle processor.

General idea of this project ->
Program counter provides a 4-bit ROM address.
Instruction ROM provides an 8-bit instruction.
RAM address is 4 bits.
RAM data is 8 bits.
ALU result is 8 bits.

INSTRUCTION -> Instruction is 8-Bit in length with 7-4 used as opcode and 3-0 used as address.

ADDRESS -> 4-Bit in length with maximum 16 address location is possible.

OPCODE -> Operational code defined for different Operations with 4-Bit in length with 16 different types of Operations are possible.
0000    NOP - No Operation
0001    LDA - Load Accumulator
0010    ADD - Addition
0011    SUB - Subtraction
0100    STA - Store Accumulator
0101    LDI - Load Immediate
0110    JMP - Jump from one instruction to other
0111    JZ  - Jump if Zero / Used as if else condition
1000    AND - Performs Logical AND
1001    OR  - Performs Logical OR
1010    XOR - Performs Logical XOR
1011
1100
1101
1110
1111    HLT - Halt the Operations

PROGRAM COUNTER -> It Stores the address of the next instruction that is going to be executed and we are using 4-Bit address.

INSTRUCTION REHISTER -> It stores the current instruction. It is 8-Bit in length.

ROM INSTRUCTION -> It stores all the instructions for the Operation. It has 16 address locations with each instruction having 8-bit in size.(16*8)

ACCUMULATOR REGISTER -> It keeps accumulating results of the successive Operations. It is 8-Bit in size.

ALU -> It performs mathematical Operations of two 8-Bit binary numbers.

RAM -> It stores data that the processor can read and write. It has 16 address location and each location stores 8-bit DATA.(16*8)

INTERNAL BUSES -> It is a group of wires used to transfer information between different modules of the processor.
Example -> If we connect the accumulator output to the ALU input A, we are transferring eight bits. So, an 8-bit bus contains eight wires.

CONTROL UNIT -> It controls every module of the processor or we simply say it is the brain of the processor. We use control signals to control the modules.

CONTROL SIGNALS -> It controls the different modules by initializing the different "ENABLE" variables and set them 0/1, if 1 then it works and otherwise no Operation.
Different types of control signals used in this processor -> IR_enable, PC_increment, PC_load, accumulator_enable, ram_write_enable, is_halt.


NOTE* --->
CONCEPT 1 - why is JZ is used?
The Problem: Counting Down to Zero
Imagine you want to loop 3 times. You start with a counter set to 3, and every time through the loop, you subtract 1. When the counter hits 0, you want to break out of the loop and move on.
Assembly code / Instruction Set - 
; --- Initialization ---
        LDA 3      ; Load the number 3 into the accumulator

LOOP_START:
        SUB 1      ; Subtract 1 from accumulator (3 -> 2 -> 1 -> 0)
        
        JZ EXIT     ; <--- THIS IS THE JZ INSTRUCTION (Opcode 4'h7)
                    ; If accumulator is 0, jump to EXIT. 
                    ; If not 0, ignore and keep going.

        ; [Insert code here that you want to repeat]
        
        JUMP LOOP_START ; Jump back to the top of the loop

EXIT:
        HLT         ; Stop the program (Opcode 4'hF)

CONCEPT 2 - Understanding the clock cycle count
Our controller uses three states per ordinary instruction: T(instruction) = T(fetch) + T(decode) + T(execute)
If the clock period is 10 ns: T(instruction) = 3*10 = 30ns
For an eight-instruction program, the processor takes: 8*3 = 24 clock cycles
