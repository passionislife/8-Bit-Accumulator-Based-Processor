`timescale 1ns/1ps

// It stores the address of the next instruction whenever a clock edge occurs
module program_counter(
    input wire clk,
    input wire reset,
    input wire pc_increment,                                                // Check to increment or not
    input wire pc_load,                                                     // check to load value or not
    input wire [3:0] pc_load_value,                                         // Load value if load is true
    output reg [3:0] pc_current_value                                       // Holds the current value of program counter
);

    always @(posedge clk) begin
        if(reset) begin
            pc_current_value <= 4'b0000;                                    // Resets the value to 0000
        end
        else if(pc_load) begin
            pc_current_value <= pc_load_value;                              // Set the current value to load value
        end
        else if(pc_increment) begin
            pc_current_value <= pc_current_value + 1'b1;                    // Increment the current value by 1
        end
    end
endmodule