`timescale 1ns/1ps

// Perform mathematical operations
module alu(
    input wire [7:0] a,                                         // Input A
    input wire [7:0] b,                                         // Input B
    input wire [3:0] opcode,                                    // 4 Bit Opcode
    output reg [7:0] result,                                    // Stores result
    output reg carry,                                           // Stores carry after Addition
    output wire zero                                            // Acts as status indicator for control unit
);
    always @(*) begin
        result = 8'b00000000;
        carry = 1'b0;

        case (opcode)
            4'b0001: result = b;                                // Load value to the Accumulator
            4'b0010: {carry,result} = {1'b0,a} + {1'b0,b};      // Addition of numbers but make sure carry should be handled
            4'b0011: result = a - b;                            // Subtraction
            4'b1000: result = a & b;                            // Logical And
            4'b1001: result = a | b;                            // Logical OR
            4'b1010: result = a ^ b;                            // Logical XOR
            default: result = 8'b00000000;                      // Set Default value of result to 0
        endcase
    end
    assign zero = (result == 8'b00000000);                      // It acts as status indiactor for the control unit to make decisions
endmodule