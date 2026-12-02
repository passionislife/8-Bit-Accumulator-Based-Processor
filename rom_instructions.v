`timescale 1ns/1ps

// It stores the set of instructions which are going to be excuted
module rom_instructions(
    input wire [3:0] address,                                           // Address provided by the Program Counter
    output reg [7:0] instruction                                        // Output the 8-bit instruction corresponding to the address
);
    localparam NOP = 4'b0000;                                           // Defining these parameters so that a user can directly use them without definig in terms of binary numbers
    localparam LDA = 4'b0001;
    localparam ADD = 4'b0010;
    localparam SUB = 4'b0011;
    localparam STA = 4'b0100;
    localparam LDI = 4'b0101;
    localparam JMP = 4'b0110;
    localparam JZ  = 4'b0111;
    localparam AND = 4'b1000;
    localparam OR  = 4'b1001;
    localparam XOR = 4'b1010;
    // localparam NOP = 4'b1011;                                        // Can be updated later
    // localparam NOP = 4'b1100;
    // localparam NOP = 4'b1101;
    // localparam NOP = 4'b1110;
    localparam HLT = 4'b1111;
    always @(*) begin
        case (address)                                                  // All instructions should be written inside this case from address 0000-1111
            4'h0: instruction = {LDI,4'd7}; // LDI 7
            4'h1: instruction = {STA,4'd0}; // STA 0
            4'h2: instruction = {LDI,4'd5}; // LDI 5
            4'h3: instruction = {STA,4'd1}; // STA 1
            4'h4: instruction = {LDA,4'd0}; // LDA 0
            4'h5: instruction = {ADD,4'd1}; // ADD 1
            4'h6: instruction = {STA,4'd2}; // STA 2 (expected result = 12)
            4'h7: instruction = {HLT,4'd15}; // HLT
            default: instruction = {HLT,4'd15}; // Unused ROM locations halt
        endcase
    end
endmodule