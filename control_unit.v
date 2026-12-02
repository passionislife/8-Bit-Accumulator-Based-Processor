`timescale 1ns/1ps

// It controls every module of the processor
module control_unit(
    input wire clk,
    input wire reset,
    input wire [3:0] opcode,                                    // Carries opcode
    input wire is_accumulator_zero,                             // Used for JZ operation
    output reg ir_enable,                                       // To enable Instruction Register to update instruction
    output reg pc_increment,                                    // To increment the program counter by 1
    output reg pc_load,                                         // To enable Program counter to jump to different Instructions
    output reg accumulator_enable,                              // To enable Accumulator to store or update values
    output reg ram_write_enable,                                // To enable to write the data into ram
    output reg is_halt                                          // To halt the operations
);

    // Defining the 4 states for different operations hence 2 flip flop are enough to define the states
    // Also we use "parameter" instead of "localparam"
    // the "localparam" cannot be overridden when the module is instantiated while "parameter" can be override from outside the module.
    localparam FETCH   = 2'b00;                                 // Fetching of Instrcutions
    localparam DECODE  = 2'b01;                                 // Decode the opcode and address from instruction
    localparam EXECUTE = 2'b10;                                 // Execute or performs the operation
    localparam HALTED  = 2'b11;                                 // To Halt or stops the operation

    reg [1:0] state;                                            // Defining state and next state variables
    reg [1:0] next_state;

    // Sequential part for updating the state after every positive edge of the clock
    always @(posedge clk) begin
        if(reset) begin
            state <= FETCH;                                     // If reset then set the state to FETCH
        end
        else begin
            state <= next_state;                                // After every posedge clock the next state gets stored into state
        end
    end

    // Combinational part for updating the next state also defines what the state is performing
    always @(*) begin
        ir_enable = 0;                                          // Initializing all the output variables to 0
        pc_increment = 0;
        pc_load = 0;
        accumulator_enable = 0;
        ram_write_enable = 0;
        is_halt = 0;

        next_state = state;                                     // Initialize next state so that every variable have some defined value

        case(state)
            FETCH: begin                                        // Fetches the instruction from ROM
                ir_enable = 1;                                  // It enables Instruction register to stores the current instruction
                pc_increment = 1;                               // It enables the Program counter to increment by 1 to point to the next instruction

                next_state = DECODE;                            // Sets next state to DECODE
            end

            DECODE: begin
                next_state = EXECUTE;                           // Sets next state to EXECUTE
            end

            EXECUTE: begin                                      // Executes operation as per the opcode defined after the end of module / Refer Readme.txt
                case (opcode)
                    4'h1, 4'h2, 4'h3, 4'h5, 4'h8, 4'h9, 4'hA: accumulator_enable = 1;
                    4'h4: ram_write_enable = 1;
                    4'h6: pc_load = 1;
                    4'h7: begin                                 // For JZ operation / Refer Readme.txt
                        if(is_accumulator_zero) begin
                            pc_load = 1;
                        end
                    end
                    default: begin
                    end
                endcase

                if(opcode == 4'hF) next_state = HALTED;         // This opcode is ouside case statement because after execution we need to go to FETCH and we have to use next line of code inside every case situation.
                else next_state = FETCH;
            end

            HALTED: begin
                is_halt = 1;                                    // It enables the halt operation
                next_state = HALTED;                            // Sets next state to HALTED hence no next state is updated until we reset
            end

            default: begin
                next_state = FETCH;                             // Sets next state to FETCH by default
            end
        endcase
    end
endmodule

// Opcodes used in this processor ->
// 0000/h0    NOP - No Operation
// 0001/h1    LDA - Load Accumulator
// 0010/h2    ADD - Addition
// 0011/h3    SUB - Subtraction
// 0100/h4    STA - Store Accumulator
// 0101/h5    LDI - Load Immediate
// 0110/h6    JMP - Jump from one instruction to other
// 0111/h7    JZ  - Used as if else condition
// 1000/h8    AND - Performs Logical AND
// 1001/h9    OR  - Performs Logical OR
// 1010/hA    XOR - Performs Logical XOR
// 1011/hB
// 1100/hC
// 1101/hD
// 1110/hE
// 1111/hF    HLT - Halt the Operations