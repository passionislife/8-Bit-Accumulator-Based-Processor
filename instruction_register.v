`timescale 1ns/1ps

// It stores the current instruction
module instruction_register(
    input wire clk,
    input wire reset,
    input wire ir_enable,                                                      // If enable then update instruction
    input wire [7:0] new_instruction,                                          // Carries new instructions
    output reg [7:0] current_instruction                                       // Stores current instruction
);

    always @(posedge clk) begin
        if(reset) begin
            current_instruction <= 8'b00000000;                                // Reset the value to 00000000
        end
        else if(ir_enable) begin
            current_instruction <= new_instruction;                            // Set the current instruction to load value
        end
    end
endmodule