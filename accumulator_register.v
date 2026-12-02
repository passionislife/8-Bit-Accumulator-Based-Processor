`timescale 1ns/1ps

// It keeps accumulating the results of successive operations
module accumulator_register(
    input wire clk,
    input wire reset,
    input wire accumulator_enable,                                  // If enable then update accumulator
    input wire [7:0] accumulator_new_value,                         // Stores the new value of accumulator
    output reg [7:0] accumulator_current_value                      // Stores the current value of accumulator
);

    always @(posedge clk) begin
        if(reset) begin 
            accumulator_current_value <= 8'b00000000;               // Reset the accumulator to 00000000
        end
        else if(accumulator_enable) begin
            accumulator_current_value <= accumulator_new_value;     // Set the current value to new value
        end
    end
endmodule